#set document(
  title: "佐藤 健一 - 企業法務・クロスボーダーM&A専門の弁護士",
  author: "佐藤 健一",
  keywords: "企業法務, 国際取引, 紛争解決",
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

#text(size: 1.44em)[企業法務・クロスボーダーM&A専門の弁護士]

#box(baseline: 0.2em, image(bytes("<svg xmlns=\"http://www.w3.org/2000/svg\" viewBox=\"0 0 512 512\"><path fill=\"#000000\" d=\"M160.2 25C152.3 6.1 131.7-3.9 112.1 1.4l-5.5 1.5c-64.6 17.6-119.8 80.2-103.7 156.4 37.1 175 174.8 312.7 349.8 349.8 76.3 16.2 138.8-39.1 156.4-103.7l1.5-5.5c5.4-19.7-4.7-40.3-23.5-48.1l-97.3-40.5c-16.5-6.9-35.6-2.1-47 11.8l-38.6 47.2C233.9 335.4 177.3 277 144.8 205.3L189 169.3c13.9-11.3 18.6-30.4 11.8-47L160.2 25z\"/></svg>"), format: "svg", height: 0.9em))~#link("tel:+81 3-4567-8901")[\+81 3\-4567\-8901] | #box(baseline: 0.2em, image(bytes("<svg xmlns=\"http://www.w3.org/2000/svg\" viewBox=\"0 0 512 512\"><path fill=\"#000000\" d=\"M61.4 64C27.5 64 0 91.5 0 125.4 0 126.3 0 127.1 .1 128L0 128 0 384c0 35.3 28.7 64 64 64l384 0c35.3 0 64-28.7 64-64l0-256-.1 0c0-.9 .1-1.7 .1-2.6 0-33.9-27.5-61.4-61.4-61.4L61.4 64zM464 192.3L464 384c0 8.8-7.2 16-16 16L64 400c-8.8 0-16-7.2-16-16l0-191.7 154.8 117.4c31.4 23.9 74.9 23.9 106.4 0L464 192.3zM48 125.4C48 118 54 112 61.4 112l389.2 0c7.4 0 13.4 6 13.4 13.4 0 4.2-2 8.2-5.3 10.7L280.2 271.5c-14.3 10.8-34.1 10.8-48.4 0L53.3 136.1c-3.3-2.5-5.3-6.5-5.3-10.7z\"/></svg>"), format: "svg", height: 0.9em))~#link("mailto:kenichi.sato@marunouchi-law.jp")[kenichi\.sato\@marunouchi\-law\.jp] | #box(baseline: 0.2em, image(bytes("<svg xmlns=\"http://www.w3.org/2000/svg\" viewBox=\"0 0 512 512\"><path fill=\"#000000\" d=\"M351.9 280l-190.9 0c2.9 64.5 17.2 123.9 37.5 167.4 11.4 24.5 23.7 41.8 35.1 52.4 11.2 10.5 18.9 12.2 22.9 12.2s11.7-1.7 22.9-12.2c11.4-10.6 23.7-28 35.1-52.4 20.3-43.5 34.6-102.9 37.5-167.4zM160.9 232l190.9 0C349 167.5 334.7 108.1 314.4 64.6 303 40.2 290.7 22.8 279.3 12.2 268.1 1.7 260.4 0 256.4 0s-11.7 1.7-22.9 12.2c-11.4 10.6-23.7 28-35.1 52.4-20.3 43.5-34.6 102.9-37.5 167.4zm-48 0C116.4 146.4 138.5 66.9 170.8 14.7 78.7 47.3 10.9 131.2 1.5 232l111.4 0zM1.5 280c9.4 100.8 77.2 184.7 169.3 217.3-32.3-52.2-54.4-131.7-57.9-217.3L1.5 280zm398.4 0c-3.5 85.6-25.6 165.1-57.9 217.3 92.1-32.7 159.9-116.5 169.3-217.3l-111.4 0zm111.4-48C501.9 131.2 434.1 47.3 342 14.7 374.3 66.9 396.4 146.4 399.9 232l111.4 0z\"/></svg>"), format: "svg", height: 0.9em))~#link("https://www.marunouchi-law.jp/team/kenichi-sato")[https\:\/\/www\.marunouchi\-law\.jp\/team\/kenichi\-sato]

日本、東京都、千代田区、東京都千代田区丸の内1\-2\-3 丸の内ビル10階、100\-0005

#box(baseline: 0.2em, image(bytes("<svg xmlns=\"http://www.w3.org/2000/svg\" viewBox=\"0 0 448 512\"><path fill=\"#000000\" d=\"M416 32L31.9 32C14.3 32 0 46.5 0 64.3L0 447.7C0 465.5 14.3 480 31.9 480L416 480c17.6 0 32-14.5 32-32.3l0-383.4C448 46.5 433.6 32 416 32zM135.4 416l-66.4 0 0-213.8 66.5 0 0 213.8-.1 0zM102.2 96a38.5 38.5 0 1 1 0 77 38.5 38.5 0 1 1 0-77zM384.3 416l-66.4 0 0-104c0-24.8-.5-56.7-34.5-56.7-34.6 0-39.9 27-39.9 54.9l0 105.8-66.4 0 0-213.8 63.7 0 0 29.2 .9 0c8.9-16.8 30.6-34.5 62.9-34.5 67.2 0 79.7 44.3 79.7 101.9l0 117.2z\"/></svg>"), format: "svg", height: 0.9em)) #link("https://www.linkedin.com/in/kenichi-sato-law")[kenichi\-sato\-law] | #box(baseline: 0.2em, image(bytes("<svg xmlns=\"http://www.w3.org/2000/svg\" viewBox=\"0 0 512 512\"><path fill=\"#000000\" d=\"M459.4 151.7c.3 4.5 .3 9.1 .3 13.6 0 138.7-105.6 298.6-298.6 298.6-59.5 0-114.7-17.2-161.1-47.1 8.4 1 16.6 1.3 25.3 1.3 49.1 0 94.2-16.6 130.3-44.8-46.1-1-84.8-31.2-98.1-72.8 6.5 1 13 1.6 19.8 1.6 9.4 0 18.8-1.3 27.6-3.6-48.1-9.7-84.1-52-84.1-103l0-1.3c14 7.8 30.2 12.7 47.4 13.3-28.3-18.8-46.8-51-46.8-87.4 0-19.5 5.2-37.4 14.3-53 51.7 63.7 129.3 105.3 216.4 109.8-1.6-7.8-2.6-15.9-2.6-24 0-57.8 46.8-104.9 104.9-104.9 30.2 0 57.5 12.7 76.7 33.1 23.7-4.5 46.5-13.3 66.6-25.3-7.8 24.4-24.4 44.8-46.1 57.8 21.1-2.3 41.6-8.1 60.4-16.2-14.3 20.8-32.2 39.3-52.6 54.3z\"/></svg>"), format: "svg", height: 0.9em)) #link("https://twitter.com/kenichi_sato_law")[kenichi\_sato\_law]
]

= 基本情報

#resume-pad[
- 企業法務を中心に、M&A、コーポレートガバナンス、国際取引、紛争解決に10年以上従事
- 国内外のクライアントに対し、戦略立案から契約交渉、PMIまで一貫した法務支援を提供
- クロスボーダー案件でのリード経験が豊富で、英語・日本語での実務対応が可能
- チームマネジメントと後進育成に注力し、事務所全体の専門性向上に貢献
]

= 学歴
#resume-pad[
#resume-subheading[東京大学大学院法学政治学研究科][#link("https://www.j.u-tokyo.ac.jp/")[https\:\/\/www\.j\.u\-tokyo\.ac\.jp\/]][修士、法曹養成専攻、成績：成績優秀][2012年4月～2015年3月]
- 法曹養成専攻にて企業法務・国際取引法を重点的に履修
- 模擬裁判や法律相談クリニックを通じて実務基礎を習得
- 修士論文ではクロスボーダーM&Aにおけるデューデリジェンスを研究
#strong[コース]：会社法、民事訴訟法、国際取引法、知的財産法、法曹倫理

#resume-subheading[京都大学法学部][#link("https://www.law.kyoto-u.ac.jp/")[https\:\/\/www\.law\.kyoto\-u\.ac\.jp\/]][学士、法学科、成績：GPA 3\.8\/4\.0][2008年4月～2012年3月]
- 法学全般の基礎を体系的に修得
- ゼミナールで企業統治と株主権に関する判例研究を実施
- 成績優秀者として学部長表彰を受賞
#strong[コース]：民法、刑法、憲法、商法、国際法
]

= 職歴
#resume-pad[
#resume-subheading[パートナー弁護士][#link("https://www.marunouchi-law.jp")[https\:\/\/www\.marunouchi\-law\.jp]][丸の内総合法律事務所][2021年1月～現在]
- 企業法務チームをリードし、M&A・組織再編案件を年間20件以上担当
- 国内外のクライアントに対し、買収戦略、法務DD、契約交渉、PMI支援を提供
- コーポレートガバナンス体制の構築・見直しに関するアドバイスを実施
- 若手弁護士の育成、事務所内ナレッジマネジメントの推進を担当
#strong[キーワード]：M&A、企業法務、ガバナンス、クロスボーダー

#resume-subheading[アソシエイト弁護士][#link("https://www.tokyo-international-law.jp")[https\:\/\/www\.tokyo\-international\-law\.jp]][東京国際法律事務所][2016年4月～2020年12月]
- クロスボーダーM&A、国際ライセンス契約、国際仲裁案件に従事
- 英文契約書のドラフト・レビュー、海外弁護士との共同作業を担当
- コンプライアンス調査や内部通報制度の整備を支援
- クライアント向けセミナー・ニュースレターの執筆・講演を実施
#strong[キーワード]：国際取引、英文契約、国際仲裁、コンプライアンス

#resume-subheading[司法修習生][#link("https://www.courts.go.jp/")[https\:\/\/www\.courts\.go\.jp\/]][最高裁判所司法研修所][2015年4月～2016年3月]
- 民事・刑事・行政事件の修習を通じて裁判実務を理解
- 裁判官・検察官・弁護士の各立場から事件処理を経験
- 修習成績優秀者として表彰
#strong[キーワード]：司法修習、民事訴訟、刑事訴訟
]

= 言語
#resume-pad[
#strong[日本語]：ネイティブ・母国語レベル

#grid(columns: (auto, 1fr), column-gutter: 1em, align: (left, right), [#strong[英語]：完全な実務レベル], [#strong[キーワード]：TOEIC 950、英検1級])
]

= スキル
#resume-pad[
#grid(columns: (auto, 1fr), column-gutter: 1em, align: (left, right), [#strong[企業法務]：エキスパート], [#strong[キーワード]：M&A、会社法、コーポレートガバナンス、契約交渉])

#grid(columns: (auto, 1fr), column-gutter: 1em, align: (left, right), [#strong[国際取引]：上級], [#strong[キーワード]：クロスボーダーM&A、英文契約、国際仲裁、コンプライアンス])

#grid(columns: (auto, 1fr), column-gutter: 1em, align: (left, right), [#strong[紛争解決]：上級], [#strong[キーワード]：訴訟、仲裁、調停、危機管理])
]

= 受賞・表彰
#resume-pad[
#resume-subheading[東京弁護士会 優秀活動賞][][東京弁護士会][2022年3月]
- 国際交流委員会における活動が評価され受賞
- 海外弁護士との連携促進、国際会議の企画・運営に貢献

#resume-subheading[法学研究科長賞][][東京大学大学院法学政治学研究科][2015年3月]
- 修士課程における卓越した学業成績と研究活動が評価され受賞
]

= 資格・免状
#resume-pad[
#resume-subheading[弁護士登録][#link("https://www.toben.or.jp/")[https\:\/\/www\.toben\.or\.jp\/]][東京弁護士会][2016年12月]

#resume-subheading[ニューヨーク州弁護士資格][#link("https://www.nysba.org/")[https\:\/\/www\.nysba\.org\/]][New York State Bar Association][2019年1月]

#resume-subheading[TOEIC 950][#link("https://www.iibc-global.org/")[https\:\/\/www\.iibc\-global\.org\/]][国際ビジネスコミュニケーション協会][2020年11月]
]

= 出版・著作
#resume-pad[
#resume-subheading[クロスボーダーM&Aにおけるデューデリジェンスの実務][#link("https://www.shojihomu.co.jp/")[https\:\/\/www\.shojihomu\.co\.jp\/]][商事法務][2023年6月]
- 海外買収案件における法務DDの進め方と留意点を解説
- 実務事例を交え、契約交渉・PMIへの橋渡しを整理

#resume-subheading[企業のコンプライアンス体制構築の最新動向][#link("https://www.example-publisher.jp/")[https\:\/\/www\.example\-publisher\.jp\/]][日本商事法務研究会][2021年9月]
- 内部通報制度と第三者委員会の実務を概説
- グローバル企業における統合型コンプライアンスの設計を提言
]

= プロジェクト
#resume-pad[
#resume-subheading[海外スタートアップ法務支援プログラム][#link("https://www.marunouchi-law.jp/pro-bono")[https\:\/\/www\.marunouchi\-law\.jp\/pro\-bono]][海外展開を目指すスタートアップへの無償法務相談][2021年4月～現在]
- 海外進出を検討する国内スタートアップに対し、法人設立・契約・知的財産に関する法務支援を提供
- 月次相談会の企画・運営を担当し、延べ50社以上を支援
- 海外弁護士ネットワークと連携し、現地法規制の調査を実施
#strong[キーワード]：スタートアップ、海外展開、プロボノ

#resume-subheading[企業法務DX推進プロジェクト][#link("https://www.marunouchi-law.jp/dx")[https\:\/\/www\.marunouchi\-law\.jp\/dx]][法務部門のDXを支援するコンサルティングプロジェクト][2022年9月～現在]
- 契約書レビューの自動化・ナレッジ管理システムの導入を支援
- クライアント企業の法務部門と連携し、業務フローを再設計
- 法務人材のデジタルリテラシー向上研修を実施
#strong[キーワード]：法務DX、契約書レビュー、ナレッジ管理
]

= 興味・関心
#resume-pad[
#strong[読書]：企業法務、歴史、海外文学

#strong[スポーツ]：テニス、ジョギング、スキー

#strong[旅行]：海外旅行、温泉
]

= ボランティア活動
#resume-pad[
#resume-subheading[委員][#link("https://www.nichibenren.or.jp/")[https\:\/\/www\.nichibenren\.or\.jp\/]][日本弁護士連合会 国際交流委員会][2018年4月～現在]
- 海外弁護士団体との交流事業に参画し、国際会議の企画・運営を担当
- 発展途上国への法整備支援に関する勉強会を企画
- 若手弁護士向けの国際法務研修プログラムを立案

#resume-subheading[法律相談員][#link("https://www.toben.or.jp/")[https\:\/\/www\.toben\.or\.jp\/]][東京弁護士会 法律相談センター][2017年4月～2020年3月]
- 市民向け無料法律相談を担当し、年間100件以上の相談に対応
- 労働・家族・消費者問題に関する助言を実施
- 相談事例を整理し、事務所内のナレッジとして共有
]