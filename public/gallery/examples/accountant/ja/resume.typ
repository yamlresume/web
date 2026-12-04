#set document(
  title: "佐藤 美咲 - 財務会計・管理会計を専門とする公認会計士",
  author: "佐藤 美咲",
  keywords: "財務会計, 管理会計, 税務, 会計システム",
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

#text(size: 1.44em)[財務会計・管理会計を専門とする公認会計士]

#box(baseline: 0.2em, image(bytes("<svg xmlns=\"http://www.w3.org/2000/svg\" viewBox=\"0 0 512 512\"><path fill=\"#000000\" d=\"M160.2 25C152.3 6.1 131.7-3.9 112.1 1.4l-5.5 1.5c-64.6 17.6-119.8 80.2-103.7 156.4 37.1 175 174.8 312.7 349.8 349.8 76.3 16.2 138.8-39.1 156.4-103.7l1.5-5.5c5.4-19.7-4.7-40.3-23.5-48.1l-97.3-40.5c-16.5-6.9-35.6-2.1-47 11.8l-38.6 47.2C233.9 335.4 177.3 277 144.8 205.3L189 169.3c13.9-11.3 18.6-30.4 11.8-47L160.2 25z\"/></svg>"), format: "svg", height: 0.9em))~#link("tel:+81 3-4567-8901")[\+81 3\-4567\-8901] | #box(baseline: 0.2em, image(bytes("<svg xmlns=\"http://www.w3.org/2000/svg\" viewBox=\"0 0 512 512\"><path fill=\"#000000\" d=\"M61.4 64C27.5 64 0 91.5 0 125.4 0 126.3 0 127.1 .1 128L0 128 0 384c0 35.3 28.7 64 64 64l384 0c35.3 0 64-28.7 64-64l0-256-.1 0c0-.9 .1-1.7 .1-2.6 0-33.9-27.5-61.4-61.4-61.4L61.4 64zM464 192.3L464 384c0 8.8-7.2 16-16 16L64 400c-8.8 0-16-7.2-16-16l0-191.7 154.8 117.4c31.4 23.9 74.9 23.9 106.4 0L464 192.3zM48 125.4C48 118 54 112 61.4 112l389.2 0c7.4 0 13.4 6 13.4 13.4 0 4.2-2 8.2-5.3 10.7L280.2 271.5c-14.3 10.8-34.1 10.8-48.4 0L53.3 136.1c-3.3-2.5-5.3-6.5-5.3-10.7z\"/></svg>"), format: "svg", height: 0.9em))~#link("mailto:misaki.sato@example.com")[misaki\.sato\@example\.com] | #box(baseline: 0.2em, image(bytes("<svg xmlns=\"http://www.w3.org/2000/svg\" viewBox=\"0 0 512 512\"><path fill=\"#000000\" d=\"M351.9 280l-190.9 0c2.9 64.5 17.2 123.9 37.5 167.4 11.4 24.5 23.7 41.8 35.1 52.4 11.2 10.5 18.9 12.2 22.9 12.2s11.7-1.7 22.9-12.2c11.4-10.6 23.7-28 35.1-52.4 20.3-43.5 34.6-102.9 37.5-167.4zM160.9 232l190.9 0C349 167.5 334.7 108.1 314.4 64.6 303 40.2 290.7 22.8 279.3 12.2 268.1 1.7 260.4 0 256.4 0s-11.7 1.7-22.9 12.2c-11.4 10.6-23.7 28-35.1 52.4-20.3 43.5-34.6 102.9-37.5 167.4zm-48 0C116.4 146.4 138.5 66.9 170.8 14.7 78.7 47.3 10.9 131.2 1.5 232l111.4 0zM1.5 280c9.4 100.8 77.2 184.7 169.3 217.3-32.3-52.2-54.4-131.7-57.9-217.3L1.5 280zm398.4 0c-3.5 85.6-25.6 165.1-57.9 217.3 92.1-32.7 159.9-116.5 169.3-217.3l-111.4 0zm111.4-48C501.9 131.2 434.1 47.3 342 14.7 374.3 66.9 396.4 146.4 399.9 232l111.4 0z\"/></svg>"), format: "svg", height: 0.9em))~#link("https://www.misaki-sato-accounting.jp")[https\:\/\/www\.misaki\-sato\-accounting\.jp]

日本、東京都、千代田区、東京都千代田区丸の内1\-2\-3、100\-0005

#box(baseline: 0.2em, image(bytes("<svg xmlns=\"http://www.w3.org/2000/svg\" viewBox=\"0 0 448 512\"><path fill=\"#000000\" d=\"M416 32L31.9 32C14.3 32 0 46.5 0 64.3L0 447.7C0 465.5 14.3 480 31.9 480L416 480c17.6 0 32-14.5 32-32.3l0-383.4C448 46.5 433.6 32 416 32zM135.4 416l-66.4 0 0-213.8 66.5 0 0 213.8-.1 0zM102.2 96a38.5 38.5 0 1 1 0 77 38.5 38.5 0 1 1 0-77zM384.3 416l-66.4 0 0-104c0-24.8-.5-56.7-34.5-56.7-34.6 0-39.9 27-39.9 54.9l0 105.8-66.4 0 0-213.8 63.7 0 0 29.2 .9 0c8.9-16.8 30.6-34.5 62.9-34.5 67.2 0 79.7 44.3 79.7 101.9l0 117.2z\"/></svg>"), format: "svg", height: 0.9em)) #link("https://www.linkedin.com/in/misaki-sato-cpa")[misaki\-sato\-cpa]
]

= 基本情報

#resume-pad[
- 公認会計士として10年以上の実務経験を持ち、財務会計・管理会計・税務対応に幅広く従事
- 上場企業の監査、月次・年次決算、連結決算、予算管理、内部統制整備を一貫して担当
- IFRS導入支援や会計システム刷新のプロジェクトマネジメント経験が豊富
- 関係部門と円滑に連携しながら、正確性と効率性を両立した会計業務を推進
]

= 学歴
#resume-pad[
#resume-subheading[早稲田大学][#link("https://www.waseda.jp")[https\:\/\/www\.waseda\.jp]][学士、商学部 会計学科、成績：3\.8\/4\.0][2008年4月～2012年3月]
- 会計基準や監査制度の基礎を体系的に学習
- ゼミナールで企業財務分析とケーススタディに取り組む
- 簿記・会計資格の取得に向けた学習を継続
#strong[コース]：財務会計論、管理会計論、監査論、企業法、租税法、経済学

#resume-subheading[明治大学大学院][#link("https://www.meiji.ac.jp")[https\:\/\/www\.meiji\.ac\.jp]][修士、会計専門職研究科、成績：3\.9\/4\.0][2012年4月～2014年3月]
- 公認会計士試験合格に向けた専門知識を深化
- 国際会計基準と監査実務に関する研究に従事
- 実務家教員の指導のもと、事例研究を中心に学習
#strong[コース]：上級財務会計、監査実務、国際会計、税務会計、企業評価
]

= 職歴
#resume-pad[
#resume-subheading[シニアマネージャー][#link("https://www.aoba-audit.co.jp")[https\:\/\/www\.aoba\-audit\.co\.jp]][青葉監査法人][2018年4月～現在]
- 上場企業および国内外子会社を対象とした財務諸表監査を統括
- IFRS導入支援、内部統制整備、連結決算早期化に関する助言を提供
- 監査チームの工程管理、品質管理、若手会計士の育成を担当
- 経営層および監査役会とのコミュニケーションを通じて課題解決を推進
#strong[キーワード]：監査、IFRS、内部統制、連結決算

#resume-subheading[経理部 主任][#link("https://www.minato-trading.co.jp")[https\:\/\/www\.minato\-trading\.co\.jp]][みなと商事株式会社][2014年4月～2018年3月]
- 月次・年次決算業務を担当し、財務諸表の作成から開示資料の確認まで実施
- 予算策定と予実管理を推進し、部門別の差異分析レポートを作成
- 法人税・消費税の申告業務および税務調査対応を経験
- 会計システム導入プロジェクトに参画し、業務フローの標準化を支援
#strong[キーワード]：月次決算、予算管理、税務申告、ERP導入
]

= 言語
#resume-pad[
#grid(columns: (auto, 1fr), column-gutter: 1em, align: (left, right), [#strong[日本語]：ネイティブ・母国語レベル], [#strong[キーワード]：日本語母語])

#grid(columns: (auto, 1fr), column-gutter: 1em, align: (left, right), [#strong[英語]：完全な実務レベル], [#strong[キーワード]：TOEIC 920、英文会計])

#grid(columns: (auto, 1fr), column-gutter: 1em, align: (left, right), [#strong[標準中国語]：限定的な実務レベル], [#strong[キーワード]：HSK 4])
]

= スキル
#resume-pad[
#grid(columns: (auto, 1fr), column-gutter: 1em, align: (left, right), [#strong[財務会計]：エキスパート], [#strong[キーワード]：財務諸表作成、月次決算、年次決算、連結決算、IFRS])

#grid(columns: (auto, 1fr), column-gutter: 1em, align: (left, right), [#strong[管理会計]：上級], [#strong[キーワード]：予算策定、予実管理、原価計算、KPI分析])

#grid(columns: (auto, 1fr), column-gutter: 1em, align: (left, right), [#strong[税務]：中級], [#strong[キーワード]：法人税申告、消費税申告、税務調査対応])

#grid(columns: (auto, 1fr), column-gutter: 1em, align: (left, right), [#strong[会計システム]：上級], [#strong[キーワード]：SAP、Oracle、Excel、Power BI])
]

= 受賞・表彰
#resume-pad[
#resume-subheading[公認会計士試験合格][][公認会計士・監査審査会][2013年12月]
- 短答式試験および論文式試験に合格
- 在学中に会計専門職大学院と並行して学習

#resume-subheading[税理士試験 簿記論・財務諸表論合格][][国税庁][2012年8月]
- 会計実務に必要な基礎科目に合格
- 財務諸表分析と簿記実務の理解を深める
]

= 資格・免状
#resume-pad[
#resume-subheading[公認会計士登録][#link("https://jicpa.or.jp")[https\:\/\/jicpa\.or\.jp]][日本公認会計士協会][2015年4月]

#resume-subheading[税理士登録][#link("https://www.nichizeiren.or.jp")[https\:\/\/www\.nichizeiren\.or\.jp]][日本税理士会連合会][2017年10月]
]

= 出版・著作
#resume-pad[
#resume-subheading[IFRS導入における実務課題と対応策][#link("https://www.chuokeizai.co.jp")[https\:\/\/www\.chuokeizai\.co\.jp]][中央経済社][2020年6月]
- 上場企業におけるIFRS導入の実務課題を整理
- 連結決算早期化と内部統制整備の対応策を解説
- 経理部門と監査部門の連携事例を紹介
]

= プロジェクト
#resume-pad[
#resume-subheading[月次決算早期化プロジェクト][][月次決算の締め日を5営業日短縮する改善プロジェクト][2021年1月～2021年12月]
- 経理部内の業務棚卸しを実施し、ボトルネックを特定
- RPA導入と勘定明細の自動消込により作業時間を削減
- 部門間の締めスケジュールを再設計し、決算早期化を実現
#strong[キーワード]：業務改善、決算早期化、RPA

#resume-subheading[グループ連結決算システム刷新][][国内外子会社の連結決算を効率化するシステム刷新][2019年4月～2020年3月]
- 連結パッケージの要件定義から本番稼働までを推進
- 子会社間の勘定科目統一とデータ品質向上を支援
- 内部統制に配慮した承認フローを設計
#strong[キーワード]：連結決算、SAP、内部統制
]

= 興味・関心
#resume-pad[
#strong[読書]：会計書、経済小説

#strong[ランニング]：フルマラソン、ハーフマラソン
]

= ボランティア活動
#resume-pad[
#resume-subheading[会計教育ボランティア][#link("https://www.accounting-education.example.jp")[https\:\/\/www\.accounting\-education\.example\.jp]][日本会計教育支援協会][2019年9月～現在]
- 高校生向けの会計・簿記入門講座を企画・運営
- 教材作成と講師補助を通じて会計リテラシー向上に貢献
- 若手社会人向けのキャリア相談にも対応
]