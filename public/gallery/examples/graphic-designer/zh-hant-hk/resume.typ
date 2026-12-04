#set document(
  title: "陳樂怡 - 資深平面設計師｜品牌視覺與數位體驗",
  author: "陳樂怡",
  keywords: "品牌與視覺識別, 平面與排版設計, 數位產品與介面, 創意工具與動態",
  description: "Résumé of 陳樂怡",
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
#text(size: 2.488em, weight: "bold")[#smallcaps[陳樂怡]] #v(-0.2em)

#text(size: 1.44em)[資深平面設計師｜品牌視覺與數位體驗]

#box(baseline: 0.2em, image(bytes("<svg xmlns=\"http://www.w3.org/2000/svg\" viewBox=\"0 0 512 512\"><path fill=\"#000000\" d=\"M160.2 25C152.3 6.1 131.7-3.9 112.1 1.4l-5.5 1.5c-64.6 17.6-119.8 80.2-103.7 156.4 37.1 175 174.8 312.7 349.8 349.8 76.3 16.2 138.8-39.1 156.4-103.7l1.5-5.5c5.4-19.7-4.7-40.3-23.5-48.1l-97.3-40.5c-16.5-6.9-35.6-2.1-47 11.8l-38.6 47.2C233.9 335.4 177.3 277 144.8 205.3L189 169.3c13.9-11.3 18.6-30.4 11.8-47L160.2 25z\"/></svg>"), format: "svg", height: 0.9em))~#link("tel:+852 9123 4567")[\+852 9123 4567] | #box(baseline: 0.2em, image(bytes("<svg xmlns=\"http://www.w3.org/2000/svg\" viewBox=\"0 0 512 512\"><path fill=\"#000000\" d=\"M61.4 64C27.5 64 0 91.5 0 125.4 0 126.3 0 127.1 .1 128L0 128 0 384c0 35.3 28.7 64 64 64l384 0c35.3 0 64-28.7 64-64l0-256-.1 0c0-.9 .1-1.7 .1-2.6 0-33.9-27.5-61.4-61.4-61.4L61.4 64zM464 192.3L464 384c0 8.8-7.2 16-16 16L64 400c-8.8 0-16-7.2-16-16l0-191.7 154.8 117.4c31.4 23.9 74.9 23.9 106.4 0L464 192.3zM48 125.4C48 118 54 112 61.4 112l389.2 0c7.4 0 13.4 6 13.4 13.4 0 4.2-2 8.2-5.3 10.7L280.2 271.5c-14.3 10.8-34.1 10.8-48.4 0L53.3 136.1c-3.3-2.5-5.3-6.5-5.3-10.7z\"/></svg>"), format: "svg", height: 0.9em))~#link("mailto:leeyee.chan@example.com")[leeyee\.chan\@example\.com] | #box(baseline: 0.2em, image(bytes("<svg xmlns=\"http://www.w3.org/2000/svg\" viewBox=\"0 0 512 512\"><path fill=\"#000000\" d=\"M351.9 280l-190.9 0c2.9 64.5 17.2 123.9 37.5 167.4 11.4 24.5 23.7 41.8 35.1 52.4 11.2 10.5 18.9 12.2 22.9 12.2s11.7-1.7 22.9-12.2c11.4-10.6 23.7-28 35.1-52.4 20.3-43.5 34.6-102.9 37.5-167.4zM160.9 232l190.9 0C349 167.5 334.7 108.1 314.4 64.6 303 40.2 290.7 22.8 279.3 12.2 268.1 1.7 260.4 0 256.4 0s-11.7 1.7-22.9 12.2c-11.4 10.6-23.7 28-35.1 52.4-20.3 43.5-34.6 102.9-37.5 167.4zm-48 0C116.4 146.4 138.5 66.9 170.8 14.7 78.7 47.3 10.9 131.2 1.5 232l111.4 0zM1.5 280c9.4 100.8 77.2 184.7 169.3 217.3-32.3-52.2-54.4-131.7-57.9-217.3L1.5 280zm398.4 0c-3.5 85.6-25.6 165.1-57.9 217.3 92.1-32.7 159.9-116.5 169.3-217.3l-111.4 0zm111.4-48C501.9 131.2 434.1 47.3 342 14.7 374.3 66.9 396.4 146.4 399.9 232l111.4 0z\"/></svg>"), format: "svg", height: 0.9em))~#link("https://www.leeyee.design")[https\:\/\/www\.leeyee\.design]

中國香港，香港島，香港，香港中環皇后大道中99號

#box(baseline: 0.2em, image(bytes("<svg xmlns=\"http://www.w3.org/2000/svg\" viewBox=\"0 0 448 512\"><path fill=\"#000000\" d=\"M416 32L31.9 32C14.3 32 0 46.5 0 64.3L0 447.7C0 465.5 14.3 480 31.9 480L416 480c17.6 0 32-14.5 32-32.3l0-383.4C448 46.5 433.6 32 416 32zM135.4 416l-66.4 0 0-213.8 66.5 0 0 213.8-.1 0zM102.2 96a38.5 38.5 0 1 1 0 77 38.5 38.5 0 1 1 0-77zM384.3 416l-66.4 0 0-104c0-24.8-.5-56.7-34.5-56.7-34.6 0-39.9 27-39.9 54.9l0 105.8-66.4 0 0-213.8 63.7 0 0 29.2 .9 0c8.9-16.8 30.6-34.5 62.9-34.5 67.2 0 79.7 44.3 79.7 101.9l0 117.2z\"/></svg>"), format: "svg", height: 0.9em)) #link("https://www.linkedin.com/in/leeyeechan")[leeyeechan] | #box(baseline: 0.2em, image(bytes("<svg xmlns=\"http://www.w3.org/2000/svg\" viewBox=\"0 0 576 512\"><path fill=\"#000000\" d=\"M232 237.2c31.8-15.2 48.4-38.2 48.4-74 0-70.6-52.6-87.8-113.3-87.8l-167.1 0 0 354.4 171.8 0c64.4 0 124.9-30.9 124.9-102.9 0-44.5-21.1-77.4-64.7-89.7zM77.9 135.9l73.1 0c28.1 0 53.4 7.9 53.4 40.5 0 30.1-19.7 42.2-47.5 42.2l-79 0 0-82.7zm83.3 233.7l-83.3 0 0-97.6 84.9 0c34.3 0 56 14.3 56 50.6 0 35.8-25.9 47-57.6 47zM519.7 128.9l-143.7 0 0-34.9 143.7 0 0 34.9zM576 305.2c0-75.9-44.4-139.2-124.9-139.2-78.2 0-131.3 58.8-131.3 135.8 0 79.9 50.3 134.7 131.3 134.7 61.3 0 101-27.6 120.1-86.3l-62.2 0c-6.7 21.9-34.3 33.5-55.7 33.5-41.3 0-63-24.2-63-65.3l185.1 0c.3-4.2 .6-8.7 .6-13.2zM390.4 274c2.3-33.7 24.7-54.8 58.5-54.8 35.4 0 53.2 20.8 56.2 54.8l-114.7 0z\"/></svg>"), format: "svg", height: 0.9em)) #link("https://www.behance.net/leeyeechan")[leeyeechan] | #box(baseline: 0.2em, image(bytes("<svg xmlns=\"http://www.w3.org/2000/svg\" viewBox=\"0 0 512 512\"><path fill=\"#000000\" d=\"M256 8a248 248 0 1 0 0 496 248 248 0 1 0 0-496zM420 122.4c29.5 36 47.4 82 47.8 132-7-1.5-77-15.7-147.5-6.8-5.8-14-11.2-26.4-18.6-41.6 78.3-32 113.8-77.5 118.3-83.5zM396.4 97.9c-3.8 5.4-35.7 48.3-111 76.5-34.7-63.8-73.2-116.2-79-124 67.2-16.2 138 1.3 190.1 47.5zM165.9 64.6c5.6 7.7 43.4 60.1 78.5 122.5-99.1 26.3-186.4 25.9-195.8 25.8 13.7-65.7 58-120.4 117.3-148.3zM44.2 256.3c0-2.2 0-4.3 .1-6.5 9.3 .2 111.9 1.5 217.7-30.1 6.1 11.9 11.9 23.9 17.2 35.9-76.6 21.6-146.2 83.5-180.5 142.3-33.8-37.6-54.5-87.2-54.5-141.6zM126 423.4c22.1-45.2 82.2-103.6 167.6-132.8 29.7 77.3 42 142.1 45.2 160.6-68.1 29-150 21.1-212.8-27.9zm248.4 8.5c-2.2-12.9-13.4-74.9-41.2-151 66.4-10.6 124.7 6.8 131.9 9.1-9.4 58.9-43.3 109.8-90.8 142z\"/></svg>"), format: "svg", height: 0.9em)) #link("https://dribbble.com/leeyeechan")[leeyeechan]
]

= 簡介

#resume-pad[
具備 7 年品牌與平面設計經驗，專注於品牌識別、包裝設計及數位體驗。

- 擅長將市場洞察轉化為清晰的視覺系統，提升品牌辨識度與商業成效
- 熟悉印刷製作、色彩管理及跨媒體設計流程，能獨立管理專案由概念至交付
- 與市場、產品及工程團隊緊密協作，確保設計方案兼具美感、可用性與落地性
- 重視細節與設計治理，擅長建立可擴展的設計規範與資產庫
]

= 教育背景
#resume-pad[
#resume-subheading[香港理工大學][#link("https://www.polyu.edu.hk/")[https\:\/\/www\.polyu\.edu\.hk\/]][學士，視覺傳意設計，成績：3\.6\/4\.0][2014年9月–2018年6月]
- 主修視覺傳意設計，畢業作品以社區品牌再造為題，獲學院年度優秀作品提名
- 曾赴倫敦藝術大學完成暑期交流，研習當代字體與編輯設計
- 擔任設計系學生會視覺統籌，負責活動海報、刊物及社交媒體視覺
#strong[課程]：品牌識別與視覺系統、字體學與編排設計、包裝設計與印刷工藝、使用者介面與互動設計、設計研究方法、攝影與影像敘事
]

= 工作經歷
#resume-pad[
#resume-subheading[資深平面設計師][#link("https://www.moxiang-brand.com")[https\:\/\/www\.moxiang\-brand\.com]][墨象品牌顧問有限公司][2021年3月至今]
- 帶領 3 人視覺小組，為餐飲、零售及科技客戶建立品牌識別與跨媒體視覺系統
- 主導超過 20 個品牌重塑及包裝專案，協助客戶提升貨架辨識度與線上轉換率
- 建立品牌設計規範、資產庫及審核流程，將跨部門交付效率提升約 30%
- 與策略、文案及開發團隊協作，將品牌語言延伸至網站、應用程式與門店體驗
#strong[關鍵字]：品牌識別、視覺系統、包裝設計、設計規範、跨媒體設計

#resume-subheading[平面設計師][#link("https://www.hkdigitalcreative.com")[https\:\/\/www\.hkdigitalcreative\.com]][香港數碼創意有限公司][2018年7月–2021年2月]
- 負責客戶品牌宣傳品、社交媒體視覺及展覽物料設計，服務金融、教育及生活風格品牌
- 與客戶經理共同梳理需求，製作設計提案、視覺樣板及印刷完稿
- 管理印刷供應商及色彩校對，確保輸出品質與專案時程
- 參與比稿專案，協助團隊贏得 3 個年度品牌合作合約
#strong[關鍵字]：宣傳設計、社交媒體視覺、印刷製作、展覽物料

#resume-subheading[初級設計師][#link("https://www.onepage-studio.com")[https\:\/\/www\.onepage\-studio\.com]][壹頁設計工作室][2017年7月–2018年6月]
- 協助資深設計師完成品牌手冊、菜單、海報及包裝標籤設計
- 負責圖片修飾、版面延伸及設計檔案整理，確保品牌視覺一致
- 支援現場活動佈置與印刷品驗收，累積完整製作流程經驗
#strong[關鍵字]：版面設計、圖片修飾、品牌手冊、製作流程
]

= 語言
#resume-pad[
#grid(columns: (auto, 1fr), column-gutter: 1em, align: (left, right), [#strong[粵語]：母語或雙語水平], [#strong[關鍵字]：母語、粵語書面語])

#grid(columns: (auto, 1fr), column-gutter: 1em, align: (left, right), [#strong[英語]：完全專業水平], [#strong[關鍵字]：IELTS 7\.5、商業提案與簡報])

#grid(columns: (auto, 1fr), column-gutter: 1em, align: (left, right), [#strong[普通話]：完全專業水平], [#strong[關鍵字]：商務溝通、跨地區協作])
]

= 專業技能
#resume-pad[
#grid(columns: (auto, 1fr), column-gutter: 1em, align: (left, right), [#strong[品牌與視覺識別]：專家], [#strong[關鍵字]：品牌策略視覺化、標誌設計、視覺識別系統、品牌規範])

#grid(columns: (auto, 1fr), column-gutter: 1em, align: (left, right), [#strong[平面與排版設計]：高級], [#strong[關鍵字]：海報設計、編輯設計、字體排印、包裝結構、印刷工藝])

#grid(columns: (auto, 1fr), column-gutter: 1em, align: (left, right), [#strong[數位產品與介面]：高級], [#strong[關鍵字]：Figma、使用者介面設計、設計系統、原型製作、響應式版面])

#grid(columns: (auto, 1fr), column-gutter: 1em, align: (left, right), [#strong[創意工具與動態]：中級], [#strong[關鍵字]：Adobe Illustrator、Adobe Photoshop、Adobe InDesign、After Effects、Blender])
]

= 榮譽
#resume-pad[
#resume-subheading[香港設計師協會環球設計大獎 — 品牌識別金獎][][香港設計師協會][2022年11月]
- 以「茶語」本地茶飲品牌重塑專案獲品牌識別組金獎
- 評審肯定其將傳統茶文化轉化為現代視覺語言，並兼具零售落地性

#resume-subheading[D&AD 木鉛筆獎 — 包裝設計][][D&AD][2020年5月]
- 與團隊共同為可持續生活品牌設計減量包裝，獲包裝設計類木鉛筆獎
- 專案採用單一材質結構，減少約 35% 包裝材料用量
]

= 證書
#resume-pad[
#resume-subheading[Adobe 認證專家 — 平面設計與插畫][#link("https://www.adobe.com/certification.html")[https\:\/\/www\.adobe\.com\/certification\.html]][Adobe][2021年3月]

#resume-subheading[Google UX 設計專業證書][#link("https://grow.google/certificates/ux-design/")[https\:\/\/grow\.google\/certificates\/ux\-design\/]][Google][2022年8月]
]

= 出版刊物
#resume-pad[
#resume-subheading[可持續包裝的視覺減法：從材質到品牌敘事][#link("https://design360.cn/article/sustainable-packaging-visual-language")[https\:\/\/design360\.cn\/article\/sustainable\-packaging\-visual\-language]][Design360° 設計雜誌][2023年8月]
- 探討本地品牌如何以減量設計、單一材質及清楚資訊層級回應環保需求
- 以三個香港零售案例說明包裝視覺如何兼顧辨識度、成本與回收便利性
]

= 項目
#resume-pad[
#resume-subheading[茶語品牌重塑與包裝系統][#link("https://www.behance.net/gallery/teayu-rebrand")[https\:\/\/www\.behance\.net\/gallery\/teayu\-rebrand]][為本地茶飲品牌建立現代化的品牌識別、包裝與門店視覺系統][2022年2月–2022年6月]
- 重新定義品牌定位，將傳統茶文化轉譯為簡潔、溫潤且具當代感的視覺語言
- 設計標誌、字體組合、色彩系統及 12 款零售包裝，統一線上與門店應用
- 專案上線後首季社交媒體互動率提升 45%，包裝相關客訴下降 20%
#strong[關鍵字]：品牌重塑、包裝系統、視覺識別、零售設計

#resume-subheading[香港非遺節視覺形象][#link("https://www.behance.net/gallery/hk-ich-festival")[https\:\/\/www\.behance\.net\/gallery\/hk\-ich\-festival]][為香港非物質文化遺產節設計主視覺、導視及社交媒體模板][2021年8月–2021年11月]
- 以紙藝與節慶色彩為靈感，建立兼具文化厚度與年輕感的主視覺
- 延伸至海報、場刊、戶外橫幅、展場導視及 30 多個社交媒體版式
- 與策展及製作團隊協作，確保大型輸出與現場導視的品質一致
#strong[關鍵字]：主視覺、導視系統、文化活動、社交媒體模板
]

= 興趣愛好
#resume-pad[
#strong[攝影]：街頭攝影、底片相機、城市觀察

#strong[字體與印刷]：活字印刷、字體設計、獨立刊物

#strong[戶外活動]：行山、露營、單車
]

= 志願服務
#resume-pad[
#resume-subheading[視覺統籌（義工）][#link("https://www.hkyda.org")[https\:\/\/www\.hkyda\.org]][香港設計青年協會][2020年1月–2023年12月]
- 為協會年度展覽及講座設計海報、場刊與社交媒體視覺
- 協助籌辦設計師分享會，連結本地年輕設計師與業界導師
- 建立可重用的活動視覺模板，降低義工團隊的製作時間
]