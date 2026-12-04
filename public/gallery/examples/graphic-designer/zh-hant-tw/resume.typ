#set document(
  title: "陳映蓉 - 資深平面設計師｜品牌識別與數位視覺",
  author: "陳映蓉",
  keywords: "品牌識別, 數位產品設計, 平面與印刷設計, 插畫與影像",
  description: "Résumé of 陳映蓉",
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
#text(size: 2.488em, weight: "bold")[#smallcaps[陳映蓉]] #v(-0.2em)

#text(size: 1.44em)[資深平面設計師｜品牌識別與數位視覺]

#box(baseline: 0.2em, image(bytes("<svg xmlns=\"http://www.w3.org/2000/svg\" viewBox=\"0 0 512 512\"><path fill=\"#000000\" d=\"M160.2 25C152.3 6.1 131.7-3.9 112.1 1.4l-5.5 1.5c-64.6 17.6-119.8 80.2-103.7 156.4 37.1 175 174.8 312.7 349.8 349.8 76.3 16.2 138.8-39.1 156.4-103.7l1.5-5.5c5.4-19.7-4.7-40.3-23.5-48.1l-97.3-40.5c-16.5-6.9-35.6-2.1-47 11.8l-38.6 47.2C233.9 335.4 177.3 277 144.8 205.3L189 169.3c13.9-11.3 18.6-30.4 11.8-47L160.2 25z\"/></svg>"), format: "svg", height: 0.9em))~#link("tel:+886 912 345 678")[\+886 912 345 678] | #box(baseline: 0.2em, image(bytes("<svg xmlns=\"http://www.w3.org/2000/svg\" viewBox=\"0 0 512 512\"><path fill=\"#000000\" d=\"M61.4 64C27.5 64 0 91.5 0 125.4 0 126.3 0 127.1 .1 128L0 128 0 384c0 35.3 28.7 64 64 64l384 0c35.3 0 64-28.7 64-64l0-256-.1 0c0-.9 .1-1.7 .1-2.6 0-33.9-27.5-61.4-61.4-61.4L61.4 64zM464 192.3L464 384c0 8.8-7.2 16-16 16L64 400c-8.8 0-16-7.2-16-16l0-191.7 154.8 117.4c31.4 23.9 74.9 23.9 106.4 0L464 192.3zM48 125.4C48 118 54 112 61.4 112l389.2 0c7.4 0 13.4 6 13.4 13.4 0 4.2-2 8.2-5.3 10.7L280.2 271.5c-14.3 10.8-34.1 10.8-48.4 0L53.3 136.1c-3.3-2.5-5.3-6.5-5.3-10.7z\"/></svg>"), format: "svg", height: 0.9em))~#link("mailto:yingrong.chen@example.com")[yingrong\.chen\@example\.com] | #box(baseline: 0.2em, image(bytes("<svg xmlns=\"http://www.w3.org/2000/svg\" viewBox=\"0 0 512 512\"><path fill=\"#000000\" d=\"M351.9 280l-190.9 0c2.9 64.5 17.2 123.9 37.5 167.4 11.4 24.5 23.7 41.8 35.1 52.4 11.2 10.5 18.9 12.2 22.9 12.2s11.7-1.7 22.9-12.2c11.4-10.6 23.7-28 35.1-52.4 20.3-43.5 34.6-102.9 37.5-167.4zM160.9 232l190.9 0C349 167.5 334.7 108.1 314.4 64.6 303 40.2 290.7 22.8 279.3 12.2 268.1 1.7 260.4 0 256.4 0s-11.7 1.7-22.9 12.2c-11.4 10.6-23.7 28-35.1 52.4-20.3 43.5-34.6 102.9-37.5 167.4zm-48 0C116.4 146.4 138.5 66.9 170.8 14.7 78.7 47.3 10.9 131.2 1.5 232l111.4 0zM1.5 280c9.4 100.8 77.2 184.7 169.3 217.3-32.3-52.2-54.4-131.7-57.9-217.3L1.5 280zm398.4 0c-3.5 85.6-25.6 165.1-57.9 217.3 92.1-32.7 159.9-116.5 169.3-217.3l-111.4 0zm111.4-48C501.9 131.2 434.1 47.3 342 14.7 374.3 66.9 396.4 146.4 399.9 232l111.4 0z\"/></svg>"), format: "svg", height: 0.9em))~#link("https://www.yingrongchen.design")[https\:\/\/www\.yingrongchen\.design]

中國臺灣，台北市，台北市，台北市大安區復興南路一段 88 號 5 樓，106

#box(baseline: 0.2em, image(bytes("<svg xmlns=\"http://www.w3.org/2000/svg\" viewBox=\"0 0 576 512\"><path fill=\"#000000\" d=\"M232 237.2c31.8-15.2 48.4-38.2 48.4-74 0-70.6-52.6-87.8-113.3-87.8l-167.1 0 0 354.4 171.8 0c64.4 0 124.9-30.9 124.9-102.9 0-44.5-21.1-77.4-64.7-89.7zM77.9 135.9l73.1 0c28.1 0 53.4 7.9 53.4 40.5 0 30.1-19.7 42.2-47.5 42.2l-79 0 0-82.7zm83.3 233.7l-83.3 0 0-97.6 84.9 0c34.3 0 56 14.3 56 50.6 0 35.8-25.9 47-57.6 47zM519.7 128.9l-143.7 0 0-34.9 143.7 0 0 34.9zM576 305.2c0-75.9-44.4-139.2-124.9-139.2-78.2 0-131.3 58.8-131.3 135.8 0 79.9 50.3 134.7 131.3 134.7 61.3 0 101-27.6 120.1-86.3l-62.2 0c-6.7 21.9-34.3 33.5-55.7 33.5-41.3 0-63-24.2-63-65.3l185.1 0c.3-4.2 .6-8.7 .6-13.2zM390.4 274c2.3-33.7 24.7-54.8 58.5-54.8 35.4 0 53.2 20.8 56.2 54.8l-114.7 0z\"/></svg>"), format: "svg", height: 0.9em)) #link("https://www.behance.net/yingrongchen")[yingrongchen] | #box(baseline: 0.2em, image(bytes("<svg xmlns=\"http://www.w3.org/2000/svg\" viewBox=\"0 0 512 512\"><path fill=\"#000000\" d=\"M256 8a248 248 0 1 0 0 496 248 248 0 1 0 0-496zM420 122.4c29.5 36 47.4 82 47.8 132-7-1.5-77-15.7-147.5-6.8-5.8-14-11.2-26.4-18.6-41.6 78.3-32 113.8-77.5 118.3-83.5zM396.4 97.9c-3.8 5.4-35.7 48.3-111 76.5-34.7-63.8-73.2-116.2-79-124 67.2-16.2 138 1.3 190.1 47.5zM165.9 64.6c5.6 7.7 43.4 60.1 78.5 122.5-99.1 26.3-186.4 25.9-195.8 25.8 13.7-65.7 58-120.4 117.3-148.3zM44.2 256.3c0-2.2 0-4.3 .1-6.5 9.3 .2 111.9 1.5 217.7-30.1 6.1 11.9 11.9 23.9 17.2 35.9-76.6 21.6-146.2 83.5-180.5 142.3-33.8-37.6-54.5-87.2-54.5-141.6zM126 423.4c22.1-45.2 82.2-103.6 167.6-132.8 29.7 77.3 42 142.1 45.2 160.6-68.1 29-150 21.1-212.8-27.9zm248.4 8.5c-2.2-12.9-13.4-74.9-41.2-151 66.4-10.6 124.7 6.8 131.9 9.1-9.4 58.9-43.3 109.8-90.8 142z\"/></svg>"), format: "svg", height: 0.9em)) #link("https://dribbble.com/yingrongchen")[yingrongchen] | #box(baseline: 0.2em, image(bytes("<svg xmlns=\"http://www.w3.org/2000/svg\" viewBox=\"0 0 448 512\"><path fill=\"#000000\" d=\"M416 32L31.9 32C14.3 32 0 46.5 0 64.3L0 447.7C0 465.5 14.3 480 31.9 480L416 480c17.6 0 32-14.5 32-32.3l0-383.4C448 46.5 433.6 32 416 32zM135.4 416l-66.4 0 0-213.8 66.5 0 0 213.8-.1 0zM102.2 96a38.5 38.5 0 1 1 0 77 38.5 38.5 0 1 1 0-77zM384.3 416l-66.4 0 0-104c0-24.8-.5-56.7-34.5-56.7-34.6 0-39.9 27-39.9 54.9l0 105.8-66.4 0 0-213.8 63.7 0 0 29.2 .9 0c8.9-16.8 30.6-34.5 62.9-34.5 67.2 0 79.7 44.3 79.7 101.9l0 117.2z\"/></svg>"), format: "svg", height: 0.9em)) #link("https://www.linkedin.com/in/yingrongchen")[yingrongchen]
]

= 簡介

#resume-pad[
- 具 8 年以上品牌識別、平面設計與數位視覺經驗，擅長將品牌策略轉化為一致且可延伸的視覺系統。
- 熟悉從提案、藝術指導、設計執行到印刷發包的完整流程，能獨立負責專案並帶領小型設計團隊。
- 精通 Adobe Creative Suite 與 Figma，具備包裝、編輯、展場、社群與網站視覺整合能力。
- 重視細節與跨部門溝通，能在時程與品質之間取得平衡，並持續優化設計流程。
]

= 教育背景
#resume-pad[
#resume-subheading[國立臺灣藝術大學][#link("https://www.ntua.edu.tw")[https\:\/\/www\.ntua\.edu\.tw]][學士，視覺傳達設計學系，成績：3\.8\/4\.0][2012年9月–2016年6月]
- 以品牌識別與字體排印為主要修課方向，畢業製作獲系上推薦展出。
- 透過包裝、編輯與數位媒體課程建立跨媒材整合能力。
- 多次參與產學合作專案，累積提案簡報與團隊協作經驗。
#strong[課程]：品牌識別設計、字體排印學、包裝設計、編輯設計、數位媒體設計、插畫創作、色彩學、設計史
]

= 工作經歷
#resume-pad[
#resume-subheading[資深平面設計師][#link("https://www.gooddaybrand.com.tw")[https\:\/\/www\.gooddaybrand\.com\.tw]][好日子品牌顧問有限公司][2021年3月至今]
- 主導 12 個以上品牌識別專案，從策略訪談、視覺定位到品牌規範制定，協助客戶建立一致且可延伸的視覺系統。
- 帶領 3 人設計小組，負責藝術指導、設計審稿與跨部門溝通，確保專案如期交付並維持品質。
- 規劃包裝、網站、社群與展場視覺，將品牌語言延伸到線上與線下接觸點。
- 建立內部設計流程與範本，縮短約 20% 重複作業時間，提升團隊協作效率。
#strong[關鍵字]：品牌識別、藝術指導、包裝設計、視覺系統

#resume-subheading[平面設計師][#link("https://www.photosynthcreative.com.tw")[https\:\/\/www\.photosynthcreative\.com\.tw]][光合數位創意股份有限公司][2017年7月–2021年2月]
- 負責數位 campaign、社群素材與 landing page 視覺設計，服務科技、餐飲與生活風格品牌。
- 與文案、前端工程師協作，交付符合品牌調性且適用於多螢幕的設計稿。
- 優化社群模板與素材產出流程，將單檔製作時間降低約 30%。
- 參與提案與客戶簡報，協助爭取年度整合行銷專案。
#strong[關鍵字]：數位設計、社群視覺、提案簡報、跨部門協作

#resume-subheading[設計助理][#link("https://www.islandstudio.tw")[https\:\/\/www\.islandstudio\.tw]][小島工作室][2016年7月–2017年6月]
- 協助書籍封面、活動海報與名片等平面物料設計。
- 負責印前檢查、打樣與輸出發包，熟悉印刷流程與紙材應用。
- 整理設計檔案與素材資料庫，提升專案交接效率。
#strong[關鍵字]：平面設計、印前作業、排版、設計支援
]

= 語言
#resume-pad[
#grid(columns: (auto, 1fr), column-gutter: 1em, align: (left, right), [#strong[中文]：母語或雙語水平], [#strong[關鍵字]：繁體中文、台灣華語])

#grid(columns: (auto, 1fr), column-gutter: 1em, align: (left, right), [#strong[英語]：完全專業水平], [#strong[關鍵字]：TOEIC 900、商務溝通])

#grid(columns: (auto, 1fr), column-gutter: 1em, align: (left, right), [#strong[日語]：有限工作水平], [#strong[關鍵字]：JLPT N3、基礎會話])
]

= 專業技能
#resume-pad[
#grid(columns: (auto, 1fr), column-gutter: 1em, align: (left, right), [#strong[品牌識別]：專家], [#strong[關鍵字]：標誌設計、品牌規範、視覺系統、字體排印])

#grid(columns: (auto, 1fr), column-gutter: 1em, align: (left, right), [#strong[數位產品設計]：高級], [#strong[關鍵字]：Figma、Adobe XD、UI 設計、響應式版面])

#grid(columns: (auto, 1fr), column-gutter: 1em, align: (left, right), [#strong[平面與印刷設計]：高級], [#strong[關鍵字]：InDesign、Illustrator、Photoshop、印刷製程])

#grid(columns: (auto, 1fr), column-gutter: 1em, align: (left, right), [#strong[插畫與影像]：中級], [#strong[關鍵字]：Procreate、手繪插畫、影像合成、色彩校正])
]

= 榮譽
#resume-pad[
#resume-subheading[金點設計獎品牌識別類入圍][][經濟部工業局][2022年11月]
- 以地方茶品牌重塑專案入圍品牌識別類，評審肯定其視覺系統的完整性與文化轉譯能力。
- 專案後續延伸至包裝、網站與展場應用，成功提升品牌辨識度。

#resume-subheading[亞洲青年設計獎優選][][亞洲設計聯盟][2019年9月]
- 以城市光影展覽視覺獲得優選，展現主視覺與展場指標的整合能力。
- 作品收錄於當年度亞洲青年設計獎年鑑。
]

= 證書
#resume-pad[
#resume-subheading[Adobe Certified Professional：平面設計與插畫][#link("https://www.adobe.com/certification.html")[https\:\/\/www\.adobe\.com\/certification\.html]][Adobe][2020年5月]

#resume-subheading[Google UX Design 專業證書][#link("https://grow.google/certificates/ux-design/")[https\:\/\/grow\.google\/certificates\/ux\-design\/]][Google][2021年8月]
]

= 出版刊物
#resume-pad[
#resume-subheading[品牌識別中的字體策略：從規範到落地][#link("https://www.designmagazine.tw/articles/typography-branding")[https\:\/\/www\.designmagazine\.tw\/articles\/typography\-branding]][設計誌][2023年3月]
- 探討品牌字體如何從識別規範延伸到包裝、網站與社群應用。
- 以實際專案說明字體層級、授權與跨語系排版的管理方法。

#resume-subheading[地方品牌的包裝敘事][#link("https://www.islanddesignyearbook.tw")[https\:\/\/www\.islanddesignyearbook\.tw]][島嶼設計年鑑][2022年10月]
- 分析地方品牌如何透過材質、色彩與插畫建立差異化。
- 提出從產地故事到貨架視覺的包裝設計流程。
]

= 項目
#resume-pad[
#resume-subheading[島嶼茶事品牌重塑][#link("https://www.behance.net/yingrongchen")[https\:\/\/www\.behance\.net\/yingrongchen]][台灣茶品牌識別與包裝系統設計][2022年1月–2022年5月]
- 重新梳理品牌定位，建立以「島嶼風土」為核心的視覺語言。
- 設計標誌、標準字、色彩與輔助圖形，並延伸至茶罐、提袋與禮盒包裝。
- 制定品牌規範手冊，協助客戶內部團隊與外部供應商一致應用。
#strong[關鍵字]：品牌重塑、包裝設計、茶文化、視覺系統

#resume-subheading[城市光影展覽視覺][#link("https://www.behance.net/yingrongchen")[https\:\/\/www\.behance\.net\/yingrongchen]][當代攝影展主視覺與展場指標設計][2021年8月–2021年10月]
- 以光影切片與網格系統發展主視覺，呼應攝影展的都市觀察主題。
- 規劃展場指標、輸出物與社群宣傳素材，維持跨媒材視覺一致性。
- 與策展人及空間設計團隊協作，確保動線與視覺資訊清楚易讀。
#strong[關鍵字]：展覽視覺、主視覺、展場指標、攝影
]

= 興趣愛好
#resume-pad[
#strong[攝影]：街頭攝影、底片相機、光影觀察

#strong[旅行]：美術館、建築、地方文化

#strong[閱讀]：設計理論、品牌策略、藝術史
]

= 志願服務
#resume-pad[
#resume-subheading[展場視覺志工][#link("https://www.designersweek.tw")[https\:\/\/www\.designersweek\.tw]][台灣設計師週][2019年8月–2019年10月]
- 協助展場視覺佈置、指標張貼與輸出物檢查。
- 支援參展單位報到與現場動線引導，累積大型展覽協作經驗。
- 參與志工培訓與展後檢討，協助整理視覺物料與檔案。
]