#set document(
  title: "陳嘉欣 - 註冊藥劑師 | 臨床藥學與社區藥事服務",
  author: "陳嘉欣",
  keywords: "臨床藥學, 藥房營運, 患者服務, 法規與合規",
  description: "Résumé of 陳嘉欣",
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
#text(size: 2.488em, weight: "bold")[#smallcaps[陳嘉欣]] #v(-0.2em)

#text(size: 1.44em)[註冊藥劑師 | 臨床藥學與社區藥事服務]

#box(baseline: 0.2em, image(bytes("<svg xmlns=\"http://www.w3.org/2000/svg\" viewBox=\"0 0 512 512\"><path fill=\"#000000\" d=\"M160.2 25C152.3 6.1 131.7-3.9 112.1 1.4l-5.5 1.5c-64.6 17.6-119.8 80.2-103.7 156.4 37.1 175 174.8 312.7 349.8 349.8 76.3 16.2 138.8-39.1 156.4-103.7l1.5-5.5c5.4-19.7-4.7-40.3-23.5-48.1l-97.3-40.5c-16.5-6.9-35.6-2.1-47 11.8l-38.6 47.2C233.9 335.4 177.3 277 144.8 205.3L189 169.3c13.9-11.3 18.6-30.4 11.8-47L160.2 25z\"/></svg>"), format: "svg", height: 0.9em))~#link("tel:+852 9123 4567")[\+852 9123 4567] | #box(baseline: 0.2em, image(bytes("<svg xmlns=\"http://www.w3.org/2000/svg\" viewBox=\"0 0 512 512\"><path fill=\"#000000\" d=\"M61.4 64C27.5 64 0 91.5 0 125.4 0 126.3 0 127.1 .1 128L0 128 0 384c0 35.3 28.7 64 64 64l384 0c35.3 0 64-28.7 64-64l0-256-.1 0c0-.9 .1-1.7 .1-2.6 0-33.9-27.5-61.4-61.4-61.4L61.4 64zM464 192.3L464 384c0 8.8-7.2 16-16 16L64 400c-8.8 0-16-7.2-16-16l0-191.7 154.8 117.4c31.4 23.9 74.9 23.9 106.4 0L464 192.3zM48 125.4C48 118 54 112 61.4 112l389.2 0c7.4 0 13.4 6 13.4 13.4 0 4.2-2 8.2-5.3 10.7L280.2 271.5c-14.3 10.8-34.1 10.8-48.4 0L53.3 136.1c-3.3-2.5-5.3-6.5-5.3-10.7z\"/></svg>"), format: "svg", height: 0.9em))~#link("mailto:ka.yan.chan@example.com")[ka\.yan\.chan\@example\.com] | #box(baseline: 0.2em, image(bytes("<svg xmlns=\"http://www.w3.org/2000/svg\" viewBox=\"0 0 512 512\"><path fill=\"#000000\" d=\"M351.9 280l-190.9 0c2.9 64.5 17.2 123.9 37.5 167.4 11.4 24.5 23.7 41.8 35.1 52.4 11.2 10.5 18.9 12.2 22.9 12.2s11.7-1.7 22.9-12.2c11.4-10.6 23.7-28 35.1-52.4 20.3-43.5 34.6-102.9 37.5-167.4zM160.9 232l190.9 0C349 167.5 334.7 108.1 314.4 64.6 303 40.2 290.7 22.8 279.3 12.2 268.1 1.7 260.4 0 256.4 0s-11.7 1.7-22.9 12.2c-11.4 10.6-23.7 28-35.1 52.4-20.3 43.5-34.6 102.9-37.5 167.4zm-48 0C116.4 146.4 138.5 66.9 170.8 14.7 78.7 47.3 10.9 131.2 1.5 232l111.4 0zM1.5 280c9.4 100.8 77.2 184.7 169.3 217.3-32.3-52.2-54.4-131.7-57.9-217.3L1.5 280zm398.4 0c-3.5 85.6-25.6 165.1-57.9 217.3 92.1-32.7 159.9-116.5 169.3-217.3l-111.4 0zm111.4-48C501.9 131.2 434.1 47.3 342 14.7 374.3 66.9 396.4 146.4 399.9 232l111.4 0z\"/></svg>"), format: "svg", height: 0.9em))~#link("https://www.chanpharmhk.com")[https\:\/\/www\.chanpharmhk\.com]

中國香港，香港島，香港，香港島中西區皇后大道中99號

#box(baseline: 0.2em, image(bytes("<svg xmlns=\"http://www.w3.org/2000/svg\" viewBox=\"0 0 448 512\"><path fill=\"#000000\" d=\"M416 32L31.9 32C14.3 32 0 46.5 0 64.3L0 447.7C0 465.5 14.3 480 31.9 480L416 480c17.6 0 32-14.5 32-32.3l0-383.4C448 46.5 433.6 32 416 32zM135.4 416l-66.4 0 0-213.8 66.5 0 0 213.8-.1 0zM102.2 96a38.5 38.5 0 1 1 0 77 38.5 38.5 0 1 1 0-77zM384.3 416l-66.4 0 0-104c0-24.8-.5-56.7-34.5-56.7-34.6 0-39.9 27-39.9 54.9l0 105.8-66.4 0 0-213.8 63.7 0 0 29.2 .9 0c8.9-16.8 30.6-34.5 62.9-34.5 67.2 0 79.7 44.3 79.7 101.9l0 117.2z\"/></svg>"), format: "svg", height: 0.9em)) #link("https://www.linkedin.com/in/chan-ka-yan-pharm")[chan\-ka\-yan\-pharm]
]

= 簡介

#resume-pad[
香港註冊藥劑師，具備超過八年醫院及社區藥房經驗，專注提供安全、有效及以病人為本的藥事服務。

- 專長於臨床藥學服務、藥物治療管理、用藥諮詢及藥物安全監測
- 熟悉香港藥劑業及毒藥條例、GMP及藥物採購與庫存管理
- 具備良好中英文溝通能力，能與跨專業團隊協作並推動用藥安全文化
]

= 教育背景
#resume-pad[
#resume-subheading[香港大學][#link("https://www.hku.hk")[https\:\/\/www\.hku\.hk]][學士，藥劑學，成績：一級榮譽][2012年9月–2016年6月]
- 完成香港大學藥劑學學士課程，取得一級榮譽成績
- 於瑪麗醫院及社區藥房完成臨床實習，累積處方審核及用藥諮詢經驗
- 參與藥物安全研究，並於學術研討會發表海報
#strong[課程]：藥理學、藥物化學、臨床藥劑學、藥物治療學、藥劑法規與倫理、生物藥劑學、藥物分析、醫院藥劑實務
]

= 工作經歷
#resume-pad[
#resume-subheading[高級藥劑師][#link("https://www.ha.org.hk")[https\:\/\/www\.ha\.org\.hk]][瑪麗醫院][2020年7月至今]
- 負責內科及感染科病房的臨床藥學服務，包括藥物治療評估、處方審核及用藥建議
- 監測藥物交互作用、不良反應及肝腎功能調整，降低用藥風險
- 推動抗生素管理計劃，與感染科及微生物化驗團隊協作優化治療方案
- 指導初級藥劑師及藥劑系實習生，策劃在職培訓及案例討論
- 參與醫院藥事委員會，協助制定藥物使用指引及品質改善措施
#strong[關鍵字]：臨床藥學、抗生素管理、用藥安全、跨專業協作

#resume-subheading[註冊藥劑師][#link("https://www.hkcommunitypharmacy.com")[https\:\/\/www\.hkcommunitypharmacy\.com]][香港社區藥房][2016年7月–2020年6月]
- 提供處方配藥、藥物諮詢及非處方藥物建議，服務超過每日一百名顧客
- 管理藥品採購、庫存及有效期，確保供應穩定並減少浪費
- 執行藥物不良反應記錄及跟進，適時轉介個案至家庭醫生或醫院
- 舉辦社區健康講座及疫苗接種計劃，提升市民健康意識
#strong[關鍵字]：社區藥學、用藥諮詢、庫存管理、疫苗接種
]

= 語言
#resume-pad[
#grid(columns: (auto, 1fr), column-gutter: 1em, align: (left, right), [#strong[中文]：母語或雙語水平], [#strong[關鍵字]：粵語、繁體中文])

#grid(columns: (auto, 1fr), column-gutter: 1em, align: (left, right), [#strong[英語]：完全專業水平], [#strong[關鍵字]：IELTS 7\.5、專業書寫])

#grid(columns: (auto, 1fr), column-gutter: 1em, align: (left, right), [#strong[普通話]：完全專業水平], [#strong[關鍵字]：普通話會話])
]

= 專業技能
#resume-pad[
#grid(columns: (auto, 1fr), column-gutter: 1em, align: (left, right), [#strong[臨床藥學]：專家], [#strong[關鍵字]：藥物治療管理、藥物交互作用、抗生素管理、藥物安全監測])

#grid(columns: (auto, 1fr), column-gutter: 1em, align: (left, right), [#strong[藥房營運]：高級], [#strong[關鍵字]：藥品採購、庫存管理、GMP、冷鏈管理])

#grid(columns: (auto, 1fr), column-gutter: 1em, align: (left, right), [#strong[患者服務]：高級], [#strong[關鍵字]：用藥諮詢、健康講座、疫苗接種、醫護溝通])

#grid(columns: (auto, 1fr), column-gutter: 1em, align: (left, right), [#strong[法規與合規]：中級], [#strong[關鍵字]：藥劑業及毒藥條例、藥物註冊、品質保證])
]

= 榮譽
#resume-pad[
#resume-subheading[卓越臨床藥學獎][][香港醫院藥劑師學會][2022年11月]
表彰在感染科臨床藥學服務及抗生素管理方面的傑出貢獻，並肯定其在跨專業協作中的領導表現。

#resume-subheading[社區藥事服務優異獎][][香港社區藥房協會][2019年12月]
肯定在社區用藥教育、慢性病藥物管理及疫苗接種推廣方面的持續投入。
]

= 證書
#resume-pad[
#resume-subheading[香港註冊藥劑師執業證書][#link("https://www.ppb.org.hk")[https\:\/\/www\.ppb\.org\.hk]][香港藥劑業及毒藥管理局][2017年1月]

#resume-subheading[基本生命支援術證書][#link("https://www.redcross.org.hk")[https\:\/\/www\.redcross\.org\.hk]][香港紅十字會][2023年3月]
]

= 出版刊物
#resume-pad[
#resume-subheading[社區藥房抗生素管理與用藥諮詢成效分析][#link("https://www.hkpharmj.org")[https\:\/\/www\.hkpharmj\.org]][香港藥劑學雜誌][2021年8月]
- 分析社區藥房抗生素管理計劃的實施成效
- 結果顯示結構化用藥諮詢可提升患者依從性並減少不當用藥
]

= 項目
#resume-pad[
#resume-subheading[智能藥物管理平台][#link("https://www.chanpharmhk.com/projects/medication-platform")[https\:\/\/www\.chanpharmhk\.com\/projects\/medication\-platform]][為長期病患者而設的藥物管理及提醒平台][2022年3月–2022年12月]
- 與資訊科技團隊合作設計藥物紀錄、用藥時間表及交互作用提示功能
- 整合覆診提醒及藥物剩餘數量追蹤，協助患者按時服藥
- 於社區藥房試行計劃，顯著提升參與者的用藥依從性
#strong[關鍵字]：藥物管理、數字健康、患者依從性
]

= 興趣愛好
#resume-pad[
#strong[戶外活動]：行山、游泳、單車

#strong[閱讀]：醫學文獻、歷史小說
]

= 志願服務
#resume-pad[
#resume-subheading[社區用藥教育義工][#link("https://www.hkpharmacistvolunteers.org")[https\:\/\/www\.hkpharmacistvolunteers\.org]][香港藥劑師義工隊][2018年1月至今]
- 為長者提供藥物整理及用藥安全講座，減少重複用藥及誤服風險
- 參與偏遠地區健康篩查，協助居民了解慢性病藥物管理
- 培訓新義工掌握基本用藥諮詢技巧及溝通方法
]