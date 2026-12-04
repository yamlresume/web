#set document(
  title: "佐藤 健一 - 土木構造物設計・施工管理の専門家",
  author: "佐藤 健一",
  keywords: "構造設計, 施工管理, デジタルツール, プロジェクトマネジメント",
  description: "Résumé of 佐藤 健一",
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
#text(size: 2.488em, weight: "bold")[#smallcaps[佐藤 健一]] #v(-0.2em)

#text(size: 1.44em)[土木構造物設計・施工管理の専門家]

#box(baseline: 0.2em, image(bytes("<svg xmlns=\"http://www.w3.org/2000/svg\" viewBox=\"0 0 512 512\"><path fill=\"#000000\" d=\"M160.2 25C152.3 6.1 131.7-3.9 112.1 1.4l-5.5 1.5c-64.6 17.6-119.8 80.2-103.7 156.4 37.1 175 174.8 312.7 349.8 349.8 76.3 16.2 138.8-39.1 156.4-103.7l1.5-5.5c5.4-19.7-4.7-40.3-23.5-48.1l-97.3-40.5c-16.5-6.9-35.6-2.1-47 11.8l-38.6 47.2C233.9 335.4 177.3 277 144.8 205.3L189 169.3c13.9-11.3 18.6-30.4 11.8-47L160.2 25z\"/></svg>"), format: "svg", height: 0.9em))~#link("tel:+81 3 1234 5678")[\+81 3 1234 5678] | #box(baseline: 0.2em, image(bytes("<svg xmlns=\"http://www.w3.org/2000/svg\" viewBox=\"0 0 512 512\"><path fill=\"#000000\" d=\"M61.4 64C27.5 64 0 91.5 0 125.4 0 126.3 0 127.1 .1 128L0 128 0 384c0 35.3 28.7 64 64 64l384 0c35.3 0 64-28.7 64-64l0-256-.1 0c0-.9 .1-1.7 .1-2.6 0-33.9-27.5-61.4-61.4-61.4L61.4 64zM464 192.3L464 384c0 8.8-7.2 16-16 16L64 400c-8.8 0-16-7.2-16-16l0-191.7 154.8 117.4c31.4 23.9 74.9 23.9 106.4 0L464 192.3zM48 125.4C48 118 54 112 61.4 112l389.2 0c7.4 0 13.4 6 13.4 13.4 0 4.2-2 8.2-5.3 10.7L280.2 271.5c-14.3 10.8-34.1 10.8-48.4 0L53.3 136.1c-3.3-2.5-5.3-6.5-5.3-10.7z\"/></svg>"), format: "svg", height: 0.9em))~#link("mailto:kenichi.sato@example.jp")[kenichi\.sato\@example\.jp] | #box(baseline: 0.2em, image(bytes("<svg xmlns=\"http://www.w3.org/2000/svg\" viewBox=\"0 0 512 512\"><path fill=\"#000000\" d=\"M351.9 280l-190.9 0c2.9 64.5 17.2 123.9 37.5 167.4 11.4 24.5 23.7 41.8 35.1 52.4 11.2 10.5 18.9 12.2 22.9 12.2s11.7-1.7 22.9-12.2c11.4-10.6 23.7-28 35.1-52.4 20.3-43.5 34.6-102.9 37.5-167.4zM160.9 232l190.9 0C349 167.5 334.7 108.1 314.4 64.6 303 40.2 290.7 22.8 279.3 12.2 268.1 1.7 260.4 0 256.4 0s-11.7 1.7-22.9 12.2c-11.4 10.6-23.7 28-35.1 52.4-20.3 43.5-34.6 102.9-37.5 167.4zm-48 0C116.4 146.4 138.5 66.9 170.8 14.7 78.7 47.3 10.9 131.2 1.5 232l111.4 0zM1.5 280c9.4 100.8 77.2 184.7 169.3 217.3-32.3-52.2-54.4-131.7-57.9-217.3L1.5 280zm398.4 0c-3.5 85.6-25.6 165.1-57.9 217.3 92.1-32.7 159.9-116.5 169.3-217.3l-111.4 0zm111.4-48C501.9 131.2 434.1 47.3 342 14.7 374.3 66.9 396.4 146.4 399.9 232l111.4 0z\"/></svg>"), format: "svg", height: 0.9em))~#link("https://www.kenichi-sato.jp")[https\:\/\/www\.kenichi\-sato\.jp]

日本、東京都、新宿区、東京都新宿区西新宿1\-2\-3、160\-0022

#box(baseline: 0.2em, image(bytes("<svg xmlns=\"http://www.w3.org/2000/svg\" viewBox=\"0 0 448 512\"><path fill=\"#000000\" d=\"M416 32L31.9 32C14.3 32 0 46.5 0 64.3L0 447.7C0 465.5 14.3 480 31.9 480L416 480c17.6 0 32-14.5 32-32.3l0-383.4C448 46.5 433.6 32 416 32zM135.4 416l-66.4 0 0-213.8 66.5 0 0 213.8-.1 0zM102.2 96a38.5 38.5 0 1 1 0 77 38.5 38.5 0 1 1 0-77zM384.3 416l-66.4 0 0-104c0-24.8-.5-56.7-34.5-56.7-34.6 0-39.9 27-39.9 54.9l0 105.8-66.4 0 0-213.8 63.7 0 0 29.2 .9 0c8.9-16.8 30.6-34.5 62.9-34.5 67.2 0 79.7 44.3 79.7 101.9l0 117.2z\"/></svg>"), format: "svg", height: 0.9em)) #link("https://www.linkedin.com/in/kenichi-sato-civil")[kenichi\-sato\-civil] | #box(baseline: 0.2em, image(bytes("<svg xmlns=\"http://www.w3.org/2000/svg\" viewBox=\"0 0 512 512\"><path fill=\"#000000\" d=\"M459.4 151.7c.3 4.5 .3 9.1 .3 13.6 0 138.7-105.6 298.6-298.6 298.6-59.5 0-114.7-17.2-161.1-47.1 8.4 1 16.6 1.3 25.3 1.3 49.1 0 94.2-16.6 130.3-44.8-46.1-1-84.8-31.2-98.1-72.8 6.5 1 13 1.6 19.8 1.6 9.4 0 18.8-1.3 27.6-3.6-48.1-9.7-84.1-52-84.1-103l0-1.3c14 7.8 30.2 12.7 47.4 13.3-28.3-18.8-46.8-51-46.8-87.4 0-19.5 5.2-37.4 14.3-53 51.7 63.7 129.3 105.3 216.4 109.8-1.6-7.8-2.6-15.9-2.6-24 0-57.8 46.8-104.9 104.9-104.9 30.2 0 57.5 12.7 76.7 33.1 23.7-4.5 46.5-13.3 66.6-25.3-7.8 24.4-24.4 44.8-46.1 57.8 21.1-2.3 41.6-8.1 60.4-16.2-14.3 20.8-32.2 39.3-52.6 54.3z\"/></svg>"), format: "svg", height: 0.9em)) #link("https://twitter.com/kenichi_civil")[kenichi\_civil]
]

= 基本情報

#resume-pad[
- 土木工学修士として、橋梁・道路・上下水道施設の計画、設計、施工管理を一貫して担当
- 耐震設計および限界状態設計法に精通し、既設構造物の補強設計を多数実施
- 官公庁、ゼネコン、地域住民との調整を主導し、予算・工程・品質の目標を達成
- BIM\/CIM、GIS、3次元CADを活用した設計生産性向上と情報共有を推進
]

= 学歴
#resume-pad[
#resume-subheading[東京工業大学][#link("https://www.titech.ac.jp/")[https\:\/\/www\.titech\.ac\.jp\/]][修士、土木工学、成績：3\.8\/4\.0][2008\-04\-01～2010\-03\-31]
- 構造力学、コンクリート工学、地盤工学を中心に土木工学の専門知識を習得
- 修士研究では鋼橋の耐震補強設計法をテーマに数値解析を実施
- 設計製図、実験、現地調査を通じて実務に直結する基礎を形成
#strong[コース]：構造力学、コンクリート工学、地盤工学、水理学、交通計画、耐震設計、施工管理、環境工学

#resume-subheading[東京工業大学][#link("https://www.titech.ac.jp/")[https\:\/\/www\.titech\.ac\.jp\/]][学士、土木工学、成績：3\.7\/4\.0][2004\-04\-01～2008\-03\-31]
- 土木工学の基礎科目を幅広く履修し、設計・施工に必要な理論を習得
- 学生実験および測量実習を通じて計測・解析の実践力を養成
- 卒業研究では道路構造物の疲労耐久性評価に取り組む
#strong[コース]：応用数学、材料力学、構造解析、土質力学、下水道工学、都市計画、測量学
]

= 職歴
#resume-pad[
#resume-subheading[主任土木構造設計者][#link("https://www.yamato-consult.jp")[https\:\/\/www\.yamato\-consult\.jp]][大和建設コンサルタント株式会社][2018\-04\-01～現在]
- 橋梁・高架橋の予備設計から詳細設計までを担当し、耐震照査および補強設計を実施
- BIM\/CIMモデルによる干渉チェックと施工性改善を推進し、設計変更を約20%削減
- 発注者・施工者との技術調整を主導し、複数案件を工期どおりに完了
- 若手技術者の指導および設計標準・ナレッジ整備を担当
#strong[キーワード]：橋梁設計、耐震設計、BIM\/CIM、施工計画

#resume-subheading[土木施工管理技士][#link("https://www.toto-civil.jp")[https\:\/\/www\.toto\-civil\.jp]][東都土木株式会社][2012\-04\-01～2018\-03\-31]
- 道路・造成・下水道工事の現場管理を担当し、安全・品質・工程を統括
- 測量、出来形管理、写真管理、品質証明資料の作成を実施
- 協力会社との調整および安全教育により、無事故・無災害を達成
- 設計変更協議や出来高管理を通じて原価低減に貢献
#strong[キーワード]：施工管理、安全管理、品質管理、測量

#resume-subheading[土木技術者][#link("https://www.metro-expressway.jp")[https\:\/\/www\.metro\-expressway\.jp]][首都圏都市高速株式会社][2010\-04\-01～2012\-03\-31]
- 高速道路の維持管理業務に従事し、構造物点検・診断を担当
- 点検データのデータベース化と修繕計画の立案を支援
- 夜間点検や交通規制下での安全管理を経験
#strong[キーワード]：維持管理、点検、診断、安全管理
]

= 言語
#resume-pad[
#grid(columns: (auto, 1fr), column-gutter: 1em, align: (left, right), [#strong[日本語]：ネイティブ・母国語レベル], [#strong[キーワード]：技術文書作成、プレゼンテーション])

#grid(columns: (auto, 1fr), column-gutter: 1em, align: (left, right), [#strong[英語]：完全な実務レベル], [#strong[キーワード]：TOEIC 920、技術英語、国際会議発表])
]

= スキル
#resume-pad[
#grid(columns: (auto, 1fr), column-gutter: 1em, align: (left, right), [#strong[構造設計]：エキスパート], [#strong[キーワード]：橋梁設計、耐震設計、鋼構造、コンクリート構造、限界状態設計])

#grid(columns: (auto, 1fr), column-gutter: 1em, align: (left, right), [#strong[施工管理]：上級], [#strong[キーワード]：工程管理、品質管理、安全管理、出来形管理、原価管理])

#grid(columns: (auto, 1fr), column-gutter: 1em, align: (left, right), [#strong[デジタルツール]：上級], [#strong[キーワード]：BIM\/CIM、AutoCAD Civil 3D、Revit、GIS、Python])

#grid(columns: (auto, 1fr), column-gutter: 1em, align: (left, right), [#strong[プロジェクトマネジメント]：上級], [#strong[キーワード]：官公庁調整、契約管理、リスク管理、ステークホルダー調整])
]

= 受賞・表彰
#resume-pad[
#resume-subheading[土木学会若手技術者奨励賞][][土木学会][2021\-05]
- 橋梁の耐震補強設計および施工性改善に関する研究成果が評価された
- 社会基盤施設の安全性向上に寄与する実務的取り組みが認められた

#resume-subheading[社内優秀技術者賞][][大和建設コンサルタント株式会社][2020\-12]
- 複数の橋梁設計案件で品質・工程・コスト目標を達成
- 後進指導および設計標準整備への貢献が評価された
]

= 資格・免状
#resume-pad[
#resume-subheading[1級土木施工管理技士][#link("https://www.mlit.go.jp/")[https\:\/\/www\.mlit\.go\.jp\/]][国土交通省][2016\-08]

#resume-subheading[技術士（建設部門）][#link("https://www.mext.go.jp/")[https\:\/\/www\.mext\.go\.jp\/]][文部科学省][2019\-03]

#resume-subheading[測量士][#link("https://www.mlit.go.jp/")[https\:\/\/www\.mlit\.go\.jp\/]][国土交通省][2012\-04]
]

= 出版・著作
#resume-pad[
#resume-subheading[鋼橋の耐震補強における限界状態設計法の適用][#link("https://www.jsce.or.jp/")[https\:\/\/www\.jsce\.or\.jp\/]][土木学会論文集][2022\-11]
- 既設鋼橋の耐震補強設計に限界状態設計法を適用する手法を提案
- 動的解析と実験結果を比較し、補強効果と施工性を検証
- 実務設計への適用に向けた課題と展望を整理
]

= プロジェクト
#resume-pad[
#resume-subheading[都市高速道路の橋梁耐震補強計画][#link("https://www.yamato-consult.jp/projects/seismic-retrofit")[https\:\/\/www\.yamato\-consult\.jp\/projects\/seismic\-retrofit]][都市高速道路の既設橋梁を対象とした耐震補強設計][2020\-04\-01～2022\-03\-31]
- 既設橋梁の耐震診断を実施し、補強優先度を評価
- 鋼板巻立ておよび支承交換を含む補強設計を担当
- 交通規制下での施工計画を立案し、施工者と調整
#strong[キーワード]：耐震補強、橋梁設計、動的解析、施工計画

#resume-subheading[下水道管渠更新工事のCIM活用][#link("https://www.yamato-consult.jp/projects/cim-sewer")[https\:\/\/www\.yamato\-consult\.jp\/projects\/cim\-sewer]][老朽化した下水道管渠の更新工事におけるCIM活用][2018\-09\-01～2020\-03\-31]
- 3次元モデルを用いた管渠と既設構造物の干渉チェックを実施
- 施工ステップを可視化し、関係者間の合意形成を支援
- 出来形管理および品質記録のデジタル化を推進
#strong[キーワード]：CIM、下水道、施工管理、3次元モデル
]

= 興味・関心
#resume-pad[
#strong[都市計画]：街歩き、都市史、交通計画

#strong[アウトドア]：登山、サイクリング、写真撮影
]

= ボランティア活動
#resume-pad[
#resume-subheading[技術メンター][#link("https://www.jsce.or.jp/")[https\:\/\/www\.jsce\.or\.jp\/]][土木技術者育成ネットワーク][2019\-04\-01～現在]
- 学生および若手技術者向けの設計演習を支援
- 技術発表会やキャリア相談の企画・運営に参加
- 実務経験を活かした指導により、参加者の技術力向上に貢献

#resume-subheading[防災技術アドバイザー][#link("https://www.bousai-net.jp/")[https\:\/\/www\.bousai\-net\.jp\/]][地域防災ボランティア「まちの防災ネット」][2016\-06\-01～2023\-03\-31]
- 地域の浸水想定および避難計画の検討を支援
- 防災訓練や住民向け説明会で技術的助言を提供
- 自治体と連携した防災マップ作成に参画
]