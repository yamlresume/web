#set document(
  title: "佐藤 美咲 - フルサイクルリクルーター / 人材採用スペシャリスト",
  author: "佐藤 美咲",
  keywords: "採用・人材獲得, 面接・評価, 採用ツール・データ",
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

#text(size: 1.44em)[フルサイクルリクルーター \/ 人材採用スペシャリスト]

#box(baseline: 0.2em, image(bytes("<svg xmlns=\"http://www.w3.org/2000/svg\" viewBox=\"0 0 512 512\"><path fill=\"#000000\" d=\"M160.2 25C152.3 6.1 131.7-3.9 112.1 1.4l-5.5 1.5c-64.6 17.6-119.8 80.2-103.7 156.4 37.1 175 174.8 312.7 349.8 349.8 76.3 16.2 138.8-39.1 156.4-103.7l1.5-5.5c5.4-19.7-4.7-40.3-23.5-48.1l-97.3-40.5c-16.5-6.9-35.6-2.1-47 11.8l-38.6 47.2C233.9 335.4 177.3 277 144.8 205.3L189 169.3c13.9-11.3 18.6-30.4 11.8-47L160.2 25z\"/></svg>"), format: "svg", height: 0.9em))~#link("tel:+81 90 1234 5678")[\+81 90 1234 5678] | #box(baseline: 0.2em, image(bytes("<svg xmlns=\"http://www.w3.org/2000/svg\" viewBox=\"0 0 512 512\"><path fill=\"#000000\" d=\"M61.4 64C27.5 64 0 91.5 0 125.4 0 126.3 0 127.1 .1 128L0 128 0 384c0 35.3 28.7 64 64 64l384 0c35.3 0 64-28.7 64-64l0-256-.1 0c0-.9 .1-1.7 .1-2.6 0-33.9-27.5-61.4-61.4-61.4L61.4 64zM464 192.3L464 384c0 8.8-7.2 16-16 16L64 400c-8.8 0-16-7.2-16-16l0-191.7 154.8 117.4c31.4 23.9 74.9 23.9 106.4 0L464 192.3zM48 125.4C48 118 54 112 61.4 112l389.2 0c7.4 0 13.4 6 13.4 13.4 0 4.2-2 8.2-5.3 10.7L280.2 271.5c-14.3 10.8-34.1 10.8-48.4 0L53.3 136.1c-3.3-2.5-5.3-6.5-5.3-10.7z\"/></svg>"), format: "svg", height: 0.9em))~#link("mailto:misaki.sato@example.jp")[misaki\.sato\@example\.jp] | #box(baseline: 0.2em, image(bytes("<svg xmlns=\"http://www.w3.org/2000/svg\" viewBox=\"0 0 512 512\"><path fill=\"#000000\" d=\"M351.9 280l-190.9 0c2.9 64.5 17.2 123.9 37.5 167.4 11.4 24.5 23.7 41.8 35.1 52.4 11.2 10.5 18.9 12.2 22.9 12.2s11.7-1.7 22.9-12.2c11.4-10.6 23.7-28 35.1-52.4 20.3-43.5 34.6-102.9 37.5-167.4zM160.9 232l190.9 0C349 167.5 334.7 108.1 314.4 64.6 303 40.2 290.7 22.8 279.3 12.2 268.1 1.7 260.4 0 256.4 0s-11.7 1.7-22.9 12.2c-11.4 10.6-23.7 28-35.1 52.4-20.3 43.5-34.6 102.9-37.5 167.4zm-48 0C116.4 146.4 138.5 66.9 170.8 14.7 78.7 47.3 10.9 131.2 1.5 232l111.4 0zM1.5 280c9.4 100.8 77.2 184.7 169.3 217.3-32.3-52.2-54.4-131.7-57.9-217.3L1.5 280zm398.4 0c-3.5 85.6-25.6 165.1-57.9 217.3 92.1-32.7 159.9-116.5 169.3-217.3l-111.4 0zm111.4-48C501.9 131.2 434.1 47.3 342 14.7 374.3 66.9 396.4 146.4 399.9 232l111.4 0z\"/></svg>"), format: "svg", height: 0.9em))~#link("https://example.com/misaki-sato")[https\:\/\/example\.com\/misaki\-sato]

日本、東京都、渋谷区、東京都渋谷区神南1\-2\-3、150\-0001

#box(baseline: 0.2em, image(bytes("<svg xmlns=\"http://www.w3.org/2000/svg\" viewBox=\"0 0 448 512\"><path fill=\"#000000\" d=\"M416 32L31.9 32C14.3 32 0 46.5 0 64.3L0 447.7C0 465.5 14.3 480 31.9 480L416 480c17.6 0 32-14.5 32-32.3l0-383.4C448 46.5 433.6 32 416 32zM135.4 416l-66.4 0 0-213.8 66.5 0 0 213.8-.1 0zM102.2 96a38.5 38.5 0 1 1 0 77 38.5 38.5 0 1 1 0-77zM384.3 416l-66.4 0 0-104c0-24.8-.5-56.7-34.5-56.7-34.6 0-39.9 27-39.9 54.9l0 105.8-66.4 0 0-213.8 63.7 0 0 29.2 .9 0c8.9-16.8 30.6-34.5 62.9-34.5 67.2 0 79.7 44.3 79.7 101.9l0 117.2z\"/></svg>"), format: "svg", height: 0.9em)) #link("https://www.linkedin.com/in/misaki-sato-recruiter")[misaki\-sato\-recruiter] | #box(baseline: 0.2em, image(bytes("<svg xmlns=\"http://www.w3.org/2000/svg\" viewBox=\"0 0 512 512\"><path fill=\"#000000\" d=\"M459.4 151.7c.3 4.5 .3 9.1 .3 13.6 0 138.7-105.6 298.6-298.6 298.6-59.5 0-114.7-17.2-161.1-47.1 8.4 1 16.6 1.3 25.3 1.3 49.1 0 94.2-16.6 130.3-44.8-46.1-1-84.8-31.2-98.1-72.8 6.5 1 13 1.6 19.8 1.6 9.4 0 18.8-1.3 27.6-3.6-48.1-9.7-84.1-52-84.1-103l0-1.3c14 7.8 30.2 12.7 47.4 13.3-28.3-18.8-46.8-51-46.8-87.4 0-19.5 5.2-37.4 14.3-53 51.7 63.7 129.3 105.3 216.4 109.8-1.6-7.8-2.6-15.9-2.6-24 0-57.8 46.8-104.9 104.9-104.9 30.2 0 57.5 12.7 76.7 33.1 23.7-4.5 46.5-13.3 66.6-25.3-7.8 24.4-24.4 44.8-46.1 57.8 21.1-2.3 41.6-8.1 60.4-16.2-14.3 20.8-32.2 39.3-52.6 54.3z\"/></svg>"), format: "svg", height: 0.9em)) #link("https://twitter.com/misaki_recruits")[misaki\_recruits]
]

= 基本情報

#resume-pad[
- IT・スタートアップ領域を中心に、エンジニア採用からコーポレート採用まで幅広く担当してきたフルサイクルリクルーター
- 採用戦略の立案、求人票の作成、ダイレクトソーシング、面接設計、候補者体験の改善まで一貫して対応
- 採用データの分析とATSの活用により、採用プロセスの効率化と採用品質の向上を実現
- 面接官トレーニングや採用チームの育成を通じて、組織全体の採用力を高めることに強み
]

= 学歴
#resume-pad[
#resume-subheading[青山学院大学][#link("https://www.aoyama.ac.jp/")[https\:\/\/www\.aoyama\.ac\.jp\/]][学士、経営学部 経営学科、成績：3\.8\/4\.0][2012\-04\-01～2016\-03\-31]
- 人的資源管理を専攻し、採用・育成・組織開発に関する理論と実務を学ぶ
- ゼミでは企業の採用課題に関する調査研究を実施
- 学生団体の運営を通じてチームマネジメントと合意形成を経験
#strong[コース]：組織行動論、人的資源管理、労働法、産業心理学、マーケティング論、統計学
]

= 職歴
#resume-pad[
#resume-subheading[シニアリクルーター][#link("https://example.com/techbridge")[https\:\/\/example\.com\/techbridge]][株式会社テックブリッジ][2021\-04\-01～現在]
- IT企業向けにソフトウェアエンジニア、プロダクトマネージャー、デザイナーの採用を担当
- 年間30名以上の採用を達成し、採用コストを20%削減
- 採用ブランディングと候補者体験の改善を主導
- 採用担当者の育成と面接官トレーニングを実施
- ATSと採用データ分析を活用した採用プロセスの最適化
#strong[キーワード]：フルサイクル採用、エンジニア採用、採用戦略、候補者体験、データ分析、面接設計

#resume-subheading[リクルーター][#link("https://example.com/peoplelink")[https\:\/\/example\.com\/peoplelink]][株式会社ピープルリンク][2018\-04\-01～2021\-03\-31]
- 事業成長に伴う採用強化のため、年間20名規模の採用を担当
- 求人票作成、媒体選定、ダイレクトソーシング、面接調整まで一貫して対応
- 採用広報としてオウンドメディアの記事企画・執筆
- 入社後のオンボーディング改善に採用側から貢献
#strong[キーワード]：ダイレクトソーシング、採用広報、オンボーディング、求人票作成、媒体運用

#resume-subheading[採用アシスタント][#link("https://example.com/careerstep")[https\:\/\/example\.com\/careerstep]][株式会社キャリアステップ][2016\-04\-01～2018\-03\-31]
- 新卒採用と中途採用の採用事務を担当
- 説明会運営、面接日程調整、候補者データベース管理
- 採用担当者のサポートとして求人票の更新や応募者対応
#strong[キーワード]：新卒採用、中途採用、採用事務、日程調整、データ管理
]

= 言語
#resume-pad[
#grid(columns: (auto, 1fr), column-gutter: 1em, align: (left, right), [#strong[日本語]：ネイティブ・母国語レベル], [#strong[キーワード]：日本語母語])

#grid(columns: (auto, 1fr), column-gutter: 1em, align: (left, right), [#strong[英語]：完全な実務レベル], [#strong[キーワード]：TOEIC 900、ビジネス英語])

#grid(columns: (auto, 1fr), column-gutter: 1em, align: (left, right), [#strong[中国語]：限定的な実務レベル], [#strong[キーワード]：HSK 4])
]

= スキル
#resume-pad[
#grid(columns: (auto, 1fr), column-gutter: 1em, align: (left, right), [#strong[採用・人材獲得]：エキスパート], [#strong[キーワード]：フルサイクル採用、ダイレクトソーシング、採用戦略、採用ブランディング、候補者体験])

#grid(columns: (auto, 1fr), column-gutter: 1em, align: (left, right), [#strong[面接・評価]：上級], [#strong[キーワード]：構造化面接、コンピテンシー面接、面接官トレーニング、採用評価設計])

#grid(columns: (auto, 1fr), column-gutter: 1em, align: (left, right), [#strong[採用ツール・データ]：上級], [#strong[キーワード]：ATS、LinkedIn Recruiter、採用データ分析、Excel、Google Workspace])
]

= 受賞・表彰
#resume-pad[
#resume-subheading[年間最優秀採用担当者][][株式会社テックブリッジ][2023\-12]
- 年間採用目標の達成と候補者体験の改善が評価され受賞
]

= 資格・免状
#resume-pad[
#resume-subheading[国家資格キャリアコンサルタント][#link("https://www.mhlw.go.jp/")[https\:\/\/www\.mhlw\.go\.jp\/]][厚生労働省][2020\-11]

#resume-subheading[LinkedIn Recruiter Certification][#link("https://www.linkedin.com/learning/")[https\:\/\/www\.linkedin\.com\/learning\/]][LinkedIn][2022\-06]
]

= 出版・著作
#resume-pad[
#resume-subheading[エンジニア採用における候補者体験の設計][#link("https://note.com/misaki_recruiter/n/abc123")[https\:\/\/note\.com\/misaki\_recruiter\/n\/abc123]][PeopleTech Media][2023\-08]
- 採用プロセスにおける候補者体験の重要性と改善手法を解説
]

= プロジェクト
#resume-pad[
#resume-subheading[採用ブランディングプロジェクト][#link("https://example.com/projects/employer-branding")[https\:\/\/example\.com\/projects\/employer\-branding]][エンジニア向け採用広報と候補者体験の改善プロジェクト][2022\-01～2023\-06]
- 採用広報の企画から運用までをリード
- 候補者アンケートをもとに選考体験を再設計
- 採用ページのリニューアルと技術ブログの強化を実施
#strong[キーワード]：採用ブランディング、コンテンツマーケティング、候補者体験
]

= 興味・関心
#resume-pad[
#strong[人事・採用コミュニティ]：採用勉強会、人事交流会

#strong[読書]：ビジネス書、組織論
]

= ボランティア活動
#resume-pad[
#resume-subheading[キャリア教育ボランティア][][一般社団法人キャリア教育支援協会][2019\-04～2023\-03]
- 大学生向けのキャリア形成ワークショップを企画・運営
- 履歴書添削や模擬面接を実施
]