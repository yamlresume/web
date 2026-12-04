#set document(
  title: "佐藤 美咲 - 病院薬剤師・臨床薬学専門家",
  author: "佐藤 美咲",
  keywords: "臨床薬学, 調剤・製剤, 在宅医療, 医薬品情報, 電子カルテ, 後進育成",
  description: "Résumé of 佐藤 美咲",
)

#set page(
  paper: "a4",
  margin: (top: 2.5cm, bottom: 2.5cm, left: 1.5cm, right: 1.5cm),
  // page numbers are hidden by default
)

#set text(
  font: ("Libertinus Serif", "Linux Libertine", "Noto Serif CJK JP", "Noto Sans CJK JP", "Hiragino Mincho ProN", "Yu Mincho", "MS Mincho", "Hiragino Sans", "Yu Gothic", "Meiryo"),
  size: 10pt,
  lang: "ja", number-type: "lining",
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
#text(size: 2.488em, weight: "bold")[#smallcaps[佐藤 美咲]] #v(-0.2em)

#text(size: 1.44em)[病院薬剤師・臨床薬学専門家]

#box(baseline: 0.2em, image(bytes("<svg xmlns=\"http://www.w3.org/2000/svg\" viewBox=\"0 0 512 512\"><path fill=\"#000000\" d=\"M160.2 25C152.3 6.1 131.7-3.9 112.1 1.4l-5.5 1.5c-64.6 17.6-119.8 80.2-103.7 156.4 37.1 175 174.8 312.7 349.8 349.8 76.3 16.2 138.8-39.1 156.4-103.7l1.5-5.5c5.4-19.7-4.7-40.3-23.5-48.1l-97.3-40.5c-16.5-6.9-35.6-2.1-47 11.8l-38.6 47.2C233.9 335.4 177.3 277 144.8 205.3L189 169.3c13.9-11.3 18.6-30.4 11.8-47L160.2 25z\"/></svg>"), format: "svg", height: 0.9em))~#link("tel:+81 3-1234-5678")[\+81 3\-1234\-5678] | #box(baseline: 0.2em, image(bytes("<svg xmlns=\"http://www.w3.org/2000/svg\" viewBox=\"0 0 512 512\"><path fill=\"#000000\" d=\"M61.4 64C27.5 64 0 91.5 0 125.4 0 126.3 0 127.1 .1 128L0 128 0 384c0 35.3 28.7 64 64 64l384 0c35.3 0 64-28.7 64-64l0-256-.1 0c0-.9 .1-1.7 .1-2.6 0-33.9-27.5-61.4-61.4-61.4L61.4 64zM464 192.3L464 384c0 8.8-7.2 16-16 16L64 400c-8.8 0-16-7.2-16-16l0-191.7 154.8 117.4c31.4 23.9 74.9 23.9 106.4 0L464 192.3zM48 125.4C48 118 54 112 61.4 112l389.2 0c7.4 0 13.4 6 13.4 13.4 0 4.2-2 8.2-5.3 10.7L280.2 271.5c-14.3 10.8-34.1 10.8-48.4 0L53.3 136.1c-3.3-2.5-5.3-6.5-5.3-10.7z\"/></svg>"), format: "svg", height: 0.9em))~#link("mailto:misaki.sato@example.jp")[misaki\.sato\@example\.jp] | #box(baseline: 0.2em, image(bytes("<svg xmlns=\"http://www.w3.org/2000/svg\" viewBox=\"0 0 512 512\"><path fill=\"#000000\" d=\"M351.9 280l-190.9 0c2.9 64.5 17.2 123.9 37.5 167.4 11.4 24.5 23.7 41.8 35.1 52.4 11.2 10.5 18.9 12.2 22.9 12.2s11.7-1.7 22.9-12.2c11.4-10.6 23.7-28 35.1-52.4 20.3-43.5 34.6-102.9 37.5-167.4zM160.9 232l190.9 0C349 167.5 334.7 108.1 314.4 64.6 303 40.2 290.7 22.8 279.3 12.2 268.1 1.7 260.4 0 256.4 0s-11.7 1.7-22.9 12.2c-11.4 10.6-23.7 28-35.1 52.4-20.3 43.5-34.6 102.9-37.5 167.4zm-48 0C116.4 146.4 138.5 66.9 170.8 14.7 78.7 47.3 10.9 131.2 1.5 232l111.4 0zM1.5 280c9.4 100.8 77.2 184.7 169.3 217.3-32.3-52.2-54.4-131.7-57.9-217.3L1.5 280zm398.4 0c-3.5 85.6-25.6 165.1-57.9 217.3 92.1-32.7 159.9-116.5 169.3-217.3l-111.4 0zm111.4-48C501.9 131.2 434.1 47.3 342 14.7 374.3 66.9 396.4 146.4 399.9 232l111.4 0z\"/></svg>"), format: "svg", height: 0.9em))~#link("https://misaki-sato-pharm.example.jp")[https\:\/\/misaki\-sato\-pharm\.example\.jp]

日本、東京都、渋谷区、東京都渋谷区神南1\-2\-3、150\-0041

#box(baseline: 0.2em, image(bytes("<svg xmlns=\"http://www.w3.org/2000/svg\" viewBox=\"0 0 448 512\"><path fill=\"#000000\" d=\"M416 32L31.9 32C14.3 32 0 46.5 0 64.3L0 447.7C0 465.5 14.3 480 31.9 480L416 480c17.6 0 32-14.5 32-32.3l0-383.4C448 46.5 433.6 32 416 32zM135.4 416l-66.4 0 0-213.8 66.5 0 0 213.8-.1 0zM102.2 96a38.5 38.5 0 1 1 0 77 38.5 38.5 0 1 1 0-77zM384.3 416l-66.4 0 0-104c0-24.8-.5-56.7-34.5-56.7-34.6 0-39.9 27-39.9 54.9l0 105.8-66.4 0 0-213.8 63.7 0 0 29.2 .9 0c8.9-16.8 30.6-34.5 62.9-34.5 67.2 0 79.7 44.3 79.7 101.9l0 117.2z\"/></svg>"), format: "svg", height: 0.9em)) #link("https://www.linkedin.com/in/misaki-sato-pharm")[misaki\-sato\-pharm] | #box(baseline: 0.2em, image(bytes("<svg xmlns=\"http://www.w3.org/2000/svg\" viewBox=\"0 0 512 512\"><path fill=\"#000000\" d=\"M459.4 151.7c.3 4.5 .3 9.1 .3 13.6 0 138.7-105.6 298.6-298.6 298.6-59.5 0-114.7-17.2-161.1-47.1 8.4 1 16.6 1.3 25.3 1.3 49.1 0 94.2-16.6 130.3-44.8-46.1-1-84.8-31.2-98.1-72.8 6.5 1 13 1.6 19.8 1.6 9.4 0 18.8-1.3 27.6-3.6-48.1-9.7-84.1-52-84.1-103l0-1.3c14 7.8 30.2 12.7 47.4 13.3-28.3-18.8-46.8-51-46.8-87.4 0-19.5 5.2-37.4 14.3-53 51.7 63.7 129.3 105.3 216.4 109.8-1.6-7.8-2.6-15.9-2.6-24 0-57.8 46.8-104.9 104.9-104.9 30.2 0 57.5 12.7 76.7 33.1 23.7-4.5 46.5-13.3 66.6-25.3-7.8 24.4-24.4 44.8-46.1 57.8 21.1-2.3 41.6-8.1 60.4-16.2-14.3 20.8-32.2 39.3-52.6 54.3z\"/></svg>"), format: "svg", height: 0.9em)) #link("https://twitter.com/misaki_pharm")[misaki\_pharm]
]

= 基本情報

#resume-pad[
- 6年制薬学課程を修了し、薬剤師免許を取得した臨床志向の病院薬剤師
- 入院・外来・在宅医療を通じて、服薬指導、薬物療法管理、多職種連携を実践
- 抗がん剤無菌調製や副作用モニタリング、医薬品情報評価に強み
- 後進指導と医療安全研修の企画・運営経験を有し、チーム医療に貢献
]

= 学歴
#resume-pad[
#resume-subheading[東京薬科大学][#link("https://www.toyaku.ac.jp")[https\:\/\/www\.toyaku\.ac\.jp]][学士、薬学、成績：3\.8\/4\.0][2008年4月～2014年3月]
- 薬物療法の基礎から臨床応用までを体系的に学習
- 学内実習および病院・薬局実務実習で調剤と服薬指導を経験
- 卒業研究では高齢者の多剤併用と服薬アドヒアランスを調査
#strong[コース]：薬理学、薬物動態学、臨床薬学、病態生理学、医薬品情報学、製剤学、医療倫理学、感染症治療学
]

= 職歴
#resume-pad[
#resume-subheading[病院薬剤師][#link("https://www.minato-chuo-hp.example.jp")[https\:\/\/www\.minato\-chuo\-hp\.example\.jp]][みなと中央総合病院][2014年4月～2019年3月]
- 入院・外来処方箋の調剤、監査、交付を担当し、調剤過誤の防止に貢献
- 入院患者への服薬指導や退院時指導を実施し、服薬アドヒアランスを支援
- 抗がん剤の無菌調製とレジメン監査に従事し、安全な薬物療法を推進
- 病棟薬剤業務で医師・看護師と連携し、副作用モニタリングと処方提案を実施
- 院内感染対策チームの抗菌薬適正使用ラウンドに参加
#strong[キーワード]：入院調剤、服薬指導、抗がん剤調製、病棟薬剤業務、抗菌薬適正使用

#resume-subheading[管理薬剤師][#link("https://www.sakura-zaitaku.example.jp")[https\:\/\/www\.sakura\-zaitaku\.example\.jp]][さくら在宅クリニック][2019年4月～現在]
- 在宅患者への訪問薬剤管理指導を実施し、服薬状況と副作用を継続的に評価
- 多職種カンファレンスで薬学的見解を提供し、処方変更や服薬支援策を提案
- 医療安全対策委員会を主導し、ヒヤリハット分析と再発防止研修を企画
- 後進薬剤師の実務指導および薬学生の実習指導を担当
- 地域薬剤師会との連携を通じて、災害時の医薬品供給体制整備に参画
#strong[キーワード]：在宅医療、訪問薬剤管理指導、多職種連携、医療安全、後進育成
]

= 言語
#resume-pad[
#grid(columns: (auto, 1fr), column-gutter: 1em, align: (left, right), [#strong[日本語]：ネイティブ・母国語レベル], [#strong[キーワード]：日本語母語、医療面接、文書作成])

#grid(columns: (auto, 1fr), column-gutter: 1em, align: (left, right), [#strong[英語]：完全な実務レベル], [#strong[キーワード]：TOEFL iBT 105、医学英語論文読解、プレゼンテーション])
]

= スキル
#resume-pad[
#grid(columns: (auto, 1fr), column-gutter: 1em, align: (left, right), [#strong[臨床薬学]：エキスパート], [#strong[キーワード]：服薬指導、薬物療法管理、副作用モニタリング、チーム医療])

#grid(columns: (auto, 1fr), column-gutter: 1em, align: (left, right), [#strong[調剤・製剤]：上級], [#strong[キーワード]：無菌調製、抗がん剤調製、一包化、監査])

#grid(columns: (auto, 1fr), column-gutter: 1em, align: (left, right), [#strong[在宅医療]：上級], [#strong[キーワード]：訪問薬剤管理指導、地域連携、医療安全、服薬支援])

#grid(columns: (auto, 1fr), column-gutter: 1em, align: (left, right), [#strong[医薬品情報]：上級], [#strong[キーワード]：文献検索、エビデンス評価、添付文書管理])

#grid(columns: (auto, 1fr), column-gutter: 1em, align: (left, right), [#strong[電子カルテ]：中級], [#strong[キーワード]：オーダー入力、薬歴管理、データ分析])

#grid(columns: (auto, 1fr), column-gutter: 1em, align: (left, right), [#strong[後進育成]：上級], [#strong[キーワード]：実習指導、研修企画、フィードバック])
]

= 受賞・表彰
#resume-pad[
#resume-subheading[日本病院薬剤師会 学術奨励賞][][日本病院薬剤師会][2021年11月]
在宅高齢者の服薬支援と多職種連携に関する研究発表が評価され受賞。
]

= 資格・免状
#resume-pad[
#resume-subheading[薬剤師免許][][厚生労働省][2014年6月]

#resume-subheading[日病薬病院薬学認定薬剤師][#link("https://www.jshp.or.jp/")[https\:\/\/www\.jshp\.or\.jp\/]][日本病院薬剤師会][2019年4月]

#resume-subheading[がん薬物療法専門薬剤師][#link("https://www.jshp.or.jp/")[https\:\/\/www\.jshp\.or\.jp\/]][日本病院薬剤師会][2022年10月]
]

= 出版・著作
#resume-pad[
#resume-subheading[在宅高齢者における多職種連携服薬支援の効果検証][#link("https://www.jshp.or.jp/publication/")[https\:\/\/www\.jshp\.or\.jp\/publication\/]][日本病院薬剤師会雑誌][2021年12月]
- 訪問薬剤管理指導を受ける高齢者の服薬アドヒアランスと有害事象を後方視的に調査
- 多職種連携による服薬支援が入院回避とQOL向上に寄与する可能性を示唆
- 地域包括ケアにおける薬剤師の役割と課題を考察
]

= プロジェクト
#resume-pad[
#resume-subheading[在宅服薬支援アプリ導入プロジェクト][#link("https://www.sakura-zaitaku.example.jp/project")[https\:\/\/www\.sakura\-zaitaku\.example\.jp\/project]][在宅患者の服薬アドヒアランス向上を目指したアプリ導入][2020年4月～2022年3月]
- 服薬提醒、症状記録、薬剤師への相談機能を備えたアプリを導入
- 患者・家族向けの操作研修と服薬指導資料を作成
- 導入前後で服薬忘れ件数と患者満足度を比較し、運用改善を実施
#strong[キーワード]：在宅医療、服薬支援、デジタルヘルス
]

= 興味・関心
#resume-pad[
#strong[登山]：低山ハイキング、テント泊、山岳写真

#strong[読書]：医療ノンフィクション、日本の近代文学、科学史

#strong[料理]：発酵食品、減塩レシピ、お弁当
]

= ボランティア活動
#resume-pad[
#resume-subheading[災害医療支援ボランティア][#link("https://www.shibuya-yaku.or.jp/")[https\:\/\/www\.shibuya\-yaku\.or\.jp\/]][渋谷区薬剤師会][2018年5月～現在]
- 地域防災訓練で医薬品供給および服薬支援の模擬訓練を担当
- 災害時用医薬品リストの見直しと備蓄品管理を支援
- 住民向けの薬に関する相談会に参加し、健康リテラシー向上に貢献
]