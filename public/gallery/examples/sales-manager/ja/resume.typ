#set document(
  title: "高橋 圭介 - 法人営業マネージャー | B2B SaaS事業成長",
  author: "高橋 圭介",
  keywords: "法人営業, 営業マネジメント, データ分析・CRM, 語学・折衝",
  description: "Résumé of 高橋 圭介",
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
#text(size: 2.488em, weight: "bold")[#smallcaps[高橋 圭介]] #v(-0.2em)

#text(size: 1.44em)[法人営業マネージャー | B2B SaaS事業成長]

#box(baseline: 0.2em, image(bytes("<svg xmlns=\"http://www.w3.org/2000/svg\" viewBox=\"0 0 512 512\"><path fill=\"#000000\" d=\"M160.2 25C152.3 6.1 131.7-3.9 112.1 1.4l-5.5 1.5c-64.6 17.6-119.8 80.2-103.7 156.4 37.1 175 174.8 312.7 349.8 349.8 76.3 16.2 138.8-39.1 156.4-103.7l1.5-5.5c5.4-19.7-4.7-40.3-23.5-48.1l-97.3-40.5c-16.5-6.9-35.6-2.1-47 11.8l-38.6 47.2C233.9 335.4 177.3 277 144.8 205.3L189 169.3c13.9-11.3 18.6-30.4 11.8-47L160.2 25z\"/></svg>"), format: "svg", height: 0.9em))~#link("tel:+81 90-1234-5678")[\+81 90\-1234\-5678] | #box(baseline: 0.2em, image(bytes("<svg xmlns=\"http://www.w3.org/2000/svg\" viewBox=\"0 0 512 512\"><path fill=\"#000000\" d=\"M61.4 64C27.5 64 0 91.5 0 125.4 0 126.3 0 127.1 .1 128L0 128 0 384c0 35.3 28.7 64 64 64l384 0c35.3 0 64-28.7 64-64l0-256-.1 0c0-.9 .1-1.7 .1-2.6 0-33.9-27.5-61.4-61.4-61.4L61.4 64zM464 192.3L464 384c0 8.8-7.2 16-16 16L64 400c-8.8 0-16-7.2-16-16l0-191.7 154.8 117.4c31.4 23.9 74.9 23.9 106.4 0L464 192.3zM48 125.4C48 118 54 112 61.4 112l389.2 0c7.4 0 13.4 6 13.4 13.4 0 4.2-2 8.2-5.3 10.7L280.2 271.5c-14.3 10.8-34.1 10.8-48.4 0L53.3 136.1c-3.3-2.5-5.3-6.5-5.3-10.7z\"/></svg>"), format: "svg", height: 0.9em))~#link("mailto:keisuke.takahashi@example.jp")[keisuke\.takahashi\@example\.jp] | #box(baseline: 0.2em, image(bytes("<svg xmlns=\"http://www.w3.org/2000/svg\" viewBox=\"0 0 512 512\"><path fill=\"#000000\" d=\"M351.9 280l-190.9 0c2.9 64.5 17.2 123.9 37.5 167.4 11.4 24.5 23.7 41.8 35.1 52.4 11.2 10.5 18.9 12.2 22.9 12.2s11.7-1.7 22.9-12.2c11.4-10.6 23.7-28 35.1-52.4 20.3-43.5 34.6-102.9 37.5-167.4zM160.9 232l190.9 0C349 167.5 334.7 108.1 314.4 64.6 303 40.2 290.7 22.8 279.3 12.2 268.1 1.7 260.4 0 256.4 0s-11.7 1.7-22.9 12.2c-11.4 10.6-23.7 28-35.1 52.4-20.3 43.5-34.6 102.9-37.5 167.4zm-48 0C116.4 146.4 138.5 66.9 170.8 14.7 78.7 47.3 10.9 131.2 1.5 232l111.4 0zM1.5 280c9.4 100.8 77.2 184.7 169.3 217.3-32.3-52.2-54.4-131.7-57.9-217.3L1.5 280zm398.4 0c-3.5 85.6-25.6 165.1-57.9 217.3 92.1-32.7 159.9-116.5 169.3-217.3l-111.4 0zm111.4-48C501.9 131.2 434.1 47.3 342 14.7 374.3 66.9 396.4 146.4 399.9 232l111.4 0z\"/></svg>"), format: "svg", height: 0.9em))~#link("https://www.keisuke-takahashi.jp")[https\:\/\/www\.keisuke\-takahashi\.jp]

日本、東京都、千代田区、東京都千代田区丸の内1\-2\-3、100\-0005

#box(baseline: 0.2em, image(bytes("<svg xmlns=\"http://www.w3.org/2000/svg\" viewBox=\"0 0 448 512\"><path fill=\"#000000\" d=\"M416 32L31.9 32C14.3 32 0 46.5 0 64.3L0 447.7C0 465.5 14.3 480 31.9 480L416 480c17.6 0 32-14.5 32-32.3l0-383.4C448 46.5 433.6 32 416 32zM135.4 416l-66.4 0 0-213.8 66.5 0 0 213.8-.1 0zM102.2 96a38.5 38.5 0 1 1 0 77 38.5 38.5 0 1 1 0-77zM384.3 416l-66.4 0 0-104c0-24.8-.5-56.7-34.5-56.7-34.6 0-39.9 27-39.9 54.9l0 105.8-66.4 0 0-213.8 63.7 0 0 29.2 .9 0c8.9-16.8 30.6-34.5 62.9-34.5 67.2 0 79.7 44.3 79.7 101.9l0 117.2z\"/></svg>"), format: "svg", height: 0.9em)) #link("https://www.linkedin.com/in/keisuke-takahashi-sales")[keisuke\-takahashi\-sales] | #box(baseline: 0.2em, image(bytes("<svg xmlns=\"http://www.w3.org/2000/svg\" viewBox=\"0 0 512 512\"><path fill=\"#000000\" d=\"M459.4 151.7c.3 4.5 .3 9.1 .3 13.6 0 138.7-105.6 298.6-298.6 298.6-59.5 0-114.7-17.2-161.1-47.1 8.4 1 16.6 1.3 25.3 1.3 49.1 0 94.2-16.6 130.3-44.8-46.1-1-84.8-31.2-98.1-72.8 6.5 1 13 1.6 19.8 1.6 9.4 0 18.8-1.3 27.6-3.6-48.1-9.7-84.1-52-84.1-103l0-1.3c14 7.8 30.2 12.7 47.4 13.3-28.3-18.8-46.8-51-46.8-87.4 0-19.5 5.2-37.4 14.3-53 51.7 63.7 129.3 105.3 216.4 109.8-1.6-7.8-2.6-15.9-2.6-24 0-57.8 46.8-104.9 104.9-104.9 30.2 0 57.5 12.7 76.7 33.1 23.7-4.5 46.5-13.3 66.6-25.3-7.8 24.4-24.4 44.8-46.1 57.8 21.1-2.3 41.6-8.1 60.4-16.2-14.3 20.8-32.2 39.3-52.6 54.3z\"/></svg>"), format: "svg", height: 0.9em)) #link("https://twitter.com/keisuke_sales")[keisuke\_sales]
]

= 基本情報

#resume-pad[
- B2B SaaS領域で12年以上の法人営業経験を持ち、直近6年は営業マネージャーとして組織をリード
- 新規開拓から大型商談、既存顧客深耕まで一貫した営業プロセスを設計し、チーム売上を3年で2\.2倍に拡大
- データに基づくパイプライン管理とコーチングを重視し、若手営業の立ち上げと定着を支援
- 英語での商談・契約交渉が可能で、海外拠点やグローバル顧客との折衝経験も豊富
- 顧客課題の本質を捉えたソリューション提案と、現場を巻き込むリーダーシップに強み
]

= 学歴
#resume-pad[
#resume-subheading[慶應義塾大学][#link("https://www.keio.ac.jp/")[https\:\/\/www\.keio\.ac\.jp\/]][学士、商学部 商学科、成績：3\.7\/4\.0][2005年4月～2009年3月]
- マーケティングと企業戦略を中心に履修し、顧客価値の創造と競争優位性について学ぶ
- ゼミではB2B企業の営業戦略に関する事例研究に取り組み、チームで成果発表を実施
- 海外提携校との合同プログラムに参加し、異文化環境でのコミュニケーション力を養う
#strong[コース]：マーケティング論、消費者行動論、企業戦略論、財務会計、組織行動学、国際経営論
]

= 職歴
#resume-pad[
#resume-subheading[営業本部 営業マネージャー][#link("https://www.cloudbridge.co.jp")[https\:\/\/www\.cloudbridge\.co\.jp]][株式会社クラウドブリッジ][2019年4月～現在]
- エンタープライズ向けB2B SaaSの営業チームを統括し、年間売上目標120%達成を3期連続で実現
- 営業プロセスの標準化とCRM活用を推進し、商談化率を18%から27%へ改善
- 新規開拓担当・インサイドセールス・カスタマーサクセス間の連携体制を構築し、顧客ライフサイクル全体の収益を拡大
- メンバー12名の採用・育成・評価を担当し、若手営業の早期戦力化を支援
- 大型商談では自らエグゼクティブスポンサーとして顧客経営層と折衝し、複数年契約の獲得をリード
#strong[キーワード]：法人営業、チームマネジメント、収益成長、Salesforce、エンタープライズ

#resume-subheading[シニアアカウントエグゼクティブ][#link("https://www.nbs-solutions.co.jp")[https\:\/\/www\.nbs\-solutions\.co\.jp]][株式会社日本ビジネスソリューションズ][2014年4月～2019年3月]
- 製造業・流通業向けに業務改善ソリューションを提案し、年間売上目標を5期連続で達成
- 新規顧客開拓と既存顧客のアップセルを両立し、担当ポートフォリオの売上を2\.4倍に拡大
- 顧客の経営課題をヒアリングし、ROI試算を含む提案書を作成して意思決定層へのプレゼンテーションを実施
- 海外拠点との共同提案プロジェクトに参画し、英語での商談・契約交渉を担当
#strong[キーワード]：ソリューション営業、新規開拓、アップセル、英語商談、ROI提案

#resume-subheading[法人営業担当][#link("https://www.toto-shoji.co.jp")[https\:\/\/www\.toto\-shoji\.co\.jp]][株式会社東都商事][2009年4月～2014年3月]
- 中小企業向けに事務機器・IT関連商材の法人営業を担当し、新規顧客を年間45社開拓
- テレアポから訪問、提案、クロージングまでの営業活動を一貫して実施
- 顧客データベースを整備し、定期的なフォローアップによるリピート受注率の向上に貢献
#strong[キーワード]：新規開拓、テレアポ、法人営業、顧客管理
]

= 言語
#resume-pad[
#grid(columns: (auto, 1fr), column-gutter: 1em, align: (left, right), [#strong[日本語]：ネイティブ・母国語レベル], [#strong[キーワード]：日本語、ビジネス文書])

#grid(columns: (auto, 1fr), column-gutter: 1em, align: (left, right), [#strong[英語]：完全な実務レベル], [#strong[キーワード]：TOEIC 935、英語商談])

#grid(columns: (auto, 1fr), column-gutter: 1em, align: (left, right), [#strong[中国語]：限定的な実務レベル], [#strong[キーワード]：日常会話])
]

= スキル
#resume-pad[
#grid(columns: (auto, 1fr), column-gutter: 1em, align: (left, right), [#strong[法人営業]：エキスパート], [#strong[キーワード]：新規開拓、既存顧客深耕、ソリューション営業、大型商談、パイプライン管理])

#grid(columns: (auto, 1fr), column-gutter: 1em, align: (left, right), [#strong[営業マネジメント]：上級], [#strong[キーワード]：採用・育成、目標管理、コーチング、組織設計、予実管理])

#grid(columns: (auto, 1fr), column-gutter: 1em, align: (left, right), [#strong[データ分析・CRM]：上級], [#strong[キーワード]：Salesforce、Tableau、HubSpot、Excel、売上予測])

#grid(columns: (auto, 1fr), column-gutter: 1em, align: (left, right), [#strong[語学・折衝]：上級], [#strong[キーワード]：英語商談、海外顧客、契約交渉、プレゼンテーション])
]

= 受賞・表彰
#resume-pad[
#resume-subheading[年間最優秀営業マネージャー][][株式会社クラウドブリッジ][2023年2月]
- チーム売上目標の達成率とメンバー育成への貢献が評価され、全社表彰を受賞
- 前年比135%の売上成長を実現し、顧客満足度調査でも部門トップの評価を獲得

#resume-subheading[プレジデントクラブ 2021][][株式会社クラウドブリッジ][2022年1月]
- 年間を通じて卓越した営業成果を上げた上位5%のメンバーとして選出
- 大型エンタープライズ案件の獲得と、新規開拓プロセスの改善への貢献が評価される
]

= 資格・免状
#resume-pad[
#resume-subheading[Salesforce Certified Sales Cloud Consultant][#link("https://trailhead.salesforce.com/credentials/salescloudconsultant")[https\:\/\/trailhead\.salesforce\.com\/credentials\/salescloudconsultant]][Salesforce][2021年8月]

#resume-subheading[日商簿記2級][#link("https://www.kentei.ne.jp/bookkeeping")[https\:\/\/www\.kentei\.ne\.jp\/bookkeeping]][日本商工会議所][2010年11月]
]

= 出版・著作
#resume-pad[
#resume-subheading[B2B営業におけるデータドリブンなパイプライン管理][#link("https://www.hanbai-kaigi.jp/example-article")[https\:\/\/www\.hanbai\-kaigi\.jp\/example\-article]][販促会議][2023年6月]
- 営業組織の生産性向上に向けたCRMデータの活用方法を解説
- 商談ステージの定義と売上予測精度の改善事例を紹介
- 営業マネージャー向けの実践的な指標設計を提言
]

= プロジェクト
#resume-pad[
#resume-subheading[エンタープライズ営業プロセス改革][#link("https://www.cloudbridge.co.jp/case-study/enterprise-sales-transformation")[https\:\/\/www\.cloudbridge\.co\.jp\/case\-study\/enterprise\-sales\-transformation]][大手製造業向けに商談プロセスを標準化した社内改革プロジェクト][2022年1月～2022年12月]
- 営業・マーケティング・カスタマーサクセスの役割を再定義し、商談ステージごとの責任とKPIを明確化
- CRMデータの入力品質を改善し、売上予測の精度を従来比20ポイント向上
- 営業担当向けの商談ガイドとテンプレートを整備し、チーム全体の提案品質を底上げ
#strong[キーワード]：営業プロセス、CRM、売上予測、組織改革

#resume-subheading[新規開拓プレイブック策定][#link("https://www.cloudbridge.co.jp/case-study/sales-playbook")[https\:\/\/www\.cloudbridge\.co\.jp\/case\-study\/sales\-playbook]][中小企業向けB2B SaaSの新規開拓手法を標準化したプロジェクト][2020年4月～2021年3月]
- ターゲットセグメントの定義からアプローチ方法、商談トークまでをプレイブック化
- インサイドセールスとフィールドセールスの分業体制を設計し、商談化率を16%向上
- 新人営業の立ち上がり期間を平均3か月短縮
#strong[キーワード]：新規開拓、プレイブック、インサイドセールス、営業育成
]

= 興味・関心
#resume-pad[
#strong[ランニング]：フルマラソン、週末練習、大会出場

#strong[読書]：経営書、行動経済学、歴史小説
]

= ボランティア活動
#resume-pad[
#resume-subheading[メンター][#link("https://www.sales-education.or.jp/")[https\:\/\/www\.sales\-education\.or\.jp\/]][一般社団法人 次世代営業人材育成協会][2021年4月～現在]
- 営業職を目指す学生や若手社会人に対して、商談ロールプレイとキャリア相談を実施
- 年4回の営業基礎講座に講師として参加し、実践的な提案スキルの指導を担当
- 若手営業コミュニティの運営を支援し、業界を越えた学び合いの場を創出
]