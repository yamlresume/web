#set document(
  title: "佐藤 健一 - グローバルサプライチェーンマネージャー／調達・物流最適化",
  author: "佐藤 健一",
  keywords: "サプライチェーン戦略, 調達・購買, 物流・倉庫管理, データ分析・システム",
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

#text(size: 1.44em)[グローバルサプライチェーンマネージャー／調達・物流最適化]

#box(baseline: 0.2em, image(bytes("<svg xmlns=\"http://www.w3.org/2000/svg\" viewBox=\"0 0 512 512\"><path fill=\"#000000\" d=\"M160.2 25C152.3 6.1 131.7-3.9 112.1 1.4l-5.5 1.5c-64.6 17.6-119.8 80.2-103.7 156.4 37.1 175 174.8 312.7 349.8 349.8 76.3 16.2 138.8-39.1 156.4-103.7l1.5-5.5c5.4-19.7-4.7-40.3-23.5-48.1l-97.3-40.5c-16.5-6.9-35.6-2.1-47 11.8l-38.6 47.2C233.9 335.4 177.3 277 144.8 205.3L189 169.3c13.9-11.3 18.6-30.4 11.8-47L160.2 25z\"/></svg>"), format: "svg", height: 0.9em))~#link("tel:+81 3 1234 5678")[\+81 3 1234 5678] | #box(baseline: 0.2em, image(bytes("<svg xmlns=\"http://www.w3.org/2000/svg\" viewBox=\"0 0 512 512\"><path fill=\"#000000\" d=\"M61.4 64C27.5 64 0 91.5 0 125.4 0 126.3 0 127.1 .1 128L0 128 0 384c0 35.3 28.7 64 64 64l384 0c35.3 0 64-28.7 64-64l0-256-.1 0c0-.9 .1-1.7 .1-2.6 0-33.9-27.5-61.4-61.4-61.4L61.4 64zM464 192.3L464 384c0 8.8-7.2 16-16 16L64 400c-8.8 0-16-7.2-16-16l0-191.7 154.8 117.4c31.4 23.9 74.9 23.9 106.4 0L464 192.3zM48 125.4C48 118 54 112 61.4 112l389.2 0c7.4 0 13.4 6 13.4 13.4 0 4.2-2 8.2-5.3 10.7L280.2 271.5c-14.3 10.8-34.1 10.8-48.4 0L53.3 136.1c-3.3-2.5-5.3-6.5-5.3-10.7z\"/></svg>"), format: "svg", height: 0.9em))~#link("mailto:kenichi.sato@example.com")[kenichi\.sato\@example\.com] | #box(baseline: 0.2em, image(bytes("<svg xmlns=\"http://www.w3.org/2000/svg\" viewBox=\"0 0 512 512\"><path fill=\"#000000\" d=\"M351.9 280l-190.9 0c2.9 64.5 17.2 123.9 37.5 167.4 11.4 24.5 23.7 41.8 35.1 52.4 11.2 10.5 18.9 12.2 22.9 12.2s11.7-1.7 22.9-12.2c11.4-10.6 23.7-28 35.1-52.4 20.3-43.5 34.6-102.9 37.5-167.4zM160.9 232l190.9 0C349 167.5 334.7 108.1 314.4 64.6 303 40.2 290.7 22.8 279.3 12.2 268.1 1.7 260.4 0 256.4 0s-11.7 1.7-22.9 12.2c-11.4 10.6-23.7 28-35.1 52.4-20.3 43.5-34.6 102.9-37.5 167.4zm-48 0C116.4 146.4 138.5 66.9 170.8 14.7 78.7 47.3 10.9 131.2 1.5 232l111.4 0zM1.5 280c9.4 100.8 77.2 184.7 169.3 217.3-32.3-52.2-54.4-131.7-57.9-217.3L1.5 280zm398.4 0c-3.5 85.6-25.6 165.1-57.9 217.3 92.1-32.7 159.9-116.5 169.3-217.3l-111.4 0zm111.4-48C501.9 131.2 434.1 47.3 342 14.7 374.3 66.9 396.4 146.4 399.9 232l111.4 0z\"/></svg>"), format: "svg", height: 0.9em))~#link("https://www.kenichi-sato-scm.jp")[https\:\/\/www\.kenichi\-sato\-scm\.jp]

日本、東京都、千代田区、東京都千代田区丸の内2\-4\-1、100\-0005

#box(baseline: 0.2em, image(bytes("<svg xmlns=\"http://www.w3.org/2000/svg\" viewBox=\"0 0 448 512\"><path fill=\"#000000\" d=\"M416 32L31.9 32C14.3 32 0 46.5 0 64.3L0 447.7C0 465.5 14.3 480 31.9 480L416 480c17.6 0 32-14.5 32-32.3l0-383.4C448 46.5 433.6 32 416 32zM135.4 416l-66.4 0 0-213.8 66.5 0 0 213.8-.1 0zM102.2 96a38.5 38.5 0 1 1 0 77 38.5 38.5 0 1 1 0-77zM384.3 416l-66.4 0 0-104c0-24.8-.5-56.7-34.5-56.7-34.6 0-39.9 27-39.9 54.9l0 105.8-66.4 0 0-213.8 63.7 0 0 29.2 .9 0c8.9-16.8 30.6-34.5 62.9-34.5 67.2 0 79.7 44.3 79.7 101.9l0 117.2z\"/></svg>"), format: "svg", height: 0.9em)) #link("https://www.linkedin.com/in/kenichi-sato-scm")[kenichi\-sato\-scm]
]

= 基本情報

#resume-pad[
グローバル製造業と物流サービス業で12年以上の経験を持つサプライチェーン管理の専門家。調達、生産計画、在庫管理、輸送、倉庫運営までエンドツーエンドのSCMを統括し、コスト削減とサービス品質向上を両立させてきました。

- グローバル調達戦略の立案・実行により、年間調達コストを12%削減
- S&OPプロセスの導入と定着を通じて、在庫回転率を25%改善
- SAP S\/4HANAや需要予測AIを活用したSCMデジタル化をリード
- アジア・欧米のサプライヤーや物流事業者との交渉・関係構築に強み
]

= 学歴
#resume-pad[
#resume-subheading[早稲田大学][#link("https://www.waseda.jp")[https\:\/\/www\.waseda\.jp]][修士、経営システム工学、成績：3\.8\/4\.0][2009\-04\-01～2011\-03\-31]
- 生産・物流・調達を統合的に最適化する手法を研究
- 企業との共同研究で在庫配分モデルの実証分析を実施
- 修士論文ではグローバルSCMのリスク評価手法を提案
#strong[コース]：サプライチェーン管理論、オペレーションズリサーチ、生産管理システム、物流システム設計、データ分析と意思決定、グローバル調達戦略
]

= 職歴
#resume-pad[
#resume-subheading[サプライチェーンマネージャー][#link("https://www.gscp-solutions.co.jp")[https\:\/\/www\.gscp\-solutions\.co\.jp]][株式会社グローバル・サプライチェーン・ソリューションズ][2020\-01\-01～現在]
- 年間売上500億円規模の製造業クライアントに対し、調達から配送までのエンドツーエンドSCMを統括
- グローバルサプライヤー120社の評価・選定基準を再構築し、調達コストを12%削減
- S&OPプロセスを導入し、在庫回転率を25%改善、欠品率を3%以下に低減
- SAP S\/4HANAと需要予測AIの導入をリードし、リードタイムを平均18日短縮
- 物流子会社と連携し、海上・航空輸送の最適化で年間物流費を8%削減
#strong[キーワード]：グローバル調達、S&OP、在庫最適化、SAP S\/4HANA、物流費削減

#resume-subheading[シニア調達スペシャリスト][#link("https://www.toto-seimitsu.co.jp")[https\:\/\/www\.toto\-seimitsu\.co\.jp]][株式会社東都精密機器][2014\-04\-01～2019\-12\-31]
- 電子部品・精密部品のグローバル調達を担当し、年間80億円の購買予算を管理
- アジア新興国サプライヤーの開拓により、調達コストを9%削減
- サプライヤー監査と品質改善プログラムを主導し、納入不良率を40%低減
- 需要変動に応じた発注点・安全在庫の見直しを実施し、在庫金額を15%圧縮
#strong[キーワード]：電子部品調達、サプライヤー開拓、品質監査、安全在庫

#resume-subheading[物流企画担当][#link("https://www.sanei-logistics.co.jp")[https\:\/\/www\.sanei\-logistics\.co\.jp]][株式会社三栄物流][2011\-04\-01～2014\-03\-31]
- 国内3PLセンターの運営改善と輸配送ネットワークの再設計を担当
- 共同配送の導入により、年間輸送コストを7%削減
- WMS更新プロジェクトに参画し、入出庫作業の生産性を20%向上
- 荷主向けに物流KPIレポートを整備し、月次改善会議を運営
#strong[キーワード]：3PL、共同配送、WMS、物流KPI
]

= 言語
#resume-pad[
#grid(columns: (auto, 1fr), column-gutter: 1em, align: (left, right), [#strong[日本語]：ネイティブ・母国語レベル], [#strong[キーワード]：ビジネス文書、プレゼンテーション])

#grid(columns: (auto, 1fr), column-gutter: 1em, align: (left, right), [#strong[英語]：完全な実務レベル], [#strong[キーワード]：TOEIC 950、国際交渉])

#grid(columns: (auto, 1fr), column-gutter: 1em, align: (left, right), [#strong[中国語]：限定的な実務レベル], [#strong[キーワード]：日常会話、出張対応])
]

= スキル
#resume-pad[
#grid(columns: (auto, 1fr), column-gutter: 1em, align: (left, right), [#strong[サプライチェーン戦略]：エキスパート], [#strong[キーワード]：SCM設計、S&OP、需要予測、在庫最適化、リスク管理])

#grid(columns: (auto, 1fr), column-gutter: 1em, align: (left, right), [#strong[調達・購買]：エキスパート], [#strong[キーワード]：グローバル調達、サプライヤー評価、コスト交渉、契約管理])

#grid(columns: (auto, 1fr), column-gutter: 1em, align: (left, right), [#strong[物流・倉庫管理]：上級], [#strong[キーワード]：3PL管理、輸送最適化、倉庫運営、ラストマイル])

#grid(columns: (auto, 1fr), column-gutter: 1em, align: (left, right), [#strong[データ分析・システム]：上級], [#strong[キーワード]：SAP S\/4HANA、Power BI、SQL、需要予測AI、Excel])
]

= 受賞・表彰
#resume-pad[
#resume-subheading[全日本物流合理化推進賞 優秀賞][][日本物流団体連合会][2023\-03\-01]
- 製造業クライアントとの共同物流最適化プロジェクトが評価
- 海上輸送の混載率向上と在庫拠点集約により年間物流費を8%削減
]

= 資格・免状
#resume-pad[
#resume-subheading[CSCP（Certified Supply Chain Professional）][#link("https://www.ascm.org/certification/cscp/")[https\:\/\/www\.ascm\.org\/certification\/cscp\/]][ASCM][2022\-03\-15]

#resume-subheading[物流管理士][#link("https://www.jmf.or.jp/")[https\:\/\/www\.jmf\.or\.jp\/]][日本物流団体連合会][2018\-11\-10]
]

= 出版・著作
#resume-pad[
#resume-subheading[グローバルSCMにおけるレジリエンス強化の実践][#link("https://www.jlsa.jp/journal/")[https\:\/\/www\.jlsa\.jp\/journal\/]][日本ロジスティクスシステム学会][2021\-06\-01]
- サプライヤー分散と在庫バッファ設計による供給リスク低減策を考察
- アジア地域の物流ネットワーク再構築事例を交えて実務的示唆を提示
]

= プロジェクト
#resume-pad[
#resume-subheading[SCMデジタル化プロジェクト][#link("https://www.gscp-solutions.co.jp/projects/scm-digital")[https\:\/\/www\.gscp\-solutions\.co\.jp\/projects\/scm\-digital]][需要予測から在庫配分までを統合するクラウドSCM基盤の導入][2021\-02\-01～2022\-11\-30]
- 需要予測AIとSAP S\/4HANAを連携し、計画策定サイクルを月次から週次へ短縮
- 在庫可視化ダッシュボードを整備し、拠点間の在庫偏在を解消
- プロジェクトメンバー15名を統括し、予算内・予定通りに本番稼働を実現
#strong[キーワード]：SCMデジタル化、需要予測AI、SAP S\/4HANA、在庫可視化

#resume-subheading[アジア物流ネットワーク再構築][][東南アジア5カ国を対象とした物流拠点の統廃合と輸送ルート最適化][2019\-05\-01～2019\-12\-31]
- 拠点配置と輸送モードのシミュレーションを実施し、年間物流費を6%削減
- 現地3PLの再入札により、リードタイムを平均5日短縮
- 災害時の代替輸送ルートを策定し、サプライチェーンの強靭性を向上
#strong[キーワード]：アジア物流、拠点統廃合、輸送最適化、BCP
]

= 興味・関心
#resume-pad[
#strong[スポーツ]：マラソン、サイクリング、登山

#strong[読書]：経済史、サプライチェーン、経営戦略
]

= ボランティア活動
#resume-pad[
#resume-subheading[物流アドバイザー][#link("https://www.chiiki-logi.net")[https\:\/\/www\.chiiki\-logi\.net]][特定非営利活動法人 地域物流支援ネットワーク][2020\-04\-01～2023\-03\-31]
- 地域の中小事業者向けに物流コスト削減と共同配送の導入支援を実施
- 災害時の支援物資輸送計画の策定に参画
- 若手物流担当者向けの勉強会でSCM基礎講座を担当
]