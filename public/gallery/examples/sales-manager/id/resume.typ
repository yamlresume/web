#set document(
  title: "Rahmat Hidayat - Manajer Penjualan Senior dengan 14 tahun pengalaman di penjualan B2B dan pengembangan pasar",
  author: "Rahmat Hidayat",
  keywords: "Manajemen Penjualan, Pengembangan Bisnis, Negosiasi, Kepemimpinan Tim, Analisis Pasar, Manajemen Hubungan Pelanggan",
  description: "Résumé of Rahmat Hidayat",
)

#set page(
  paper: "a4",
  margin: (top: 2.5cm, bottom: 2.5cm, left: 1.5cm, right: 1.5cm),
  // page numbers are hidden by default
)

#set text(
  font: ("Libertinus Serif", "Linux Libertine"),
  size: 10pt,
  lang: "id", number-type: "old-style",
)

// paragraph spacing equals the leading, so consecutive paragraphs are stacked
// exactly like lines within one paragraph — parity with the LaTeX template's
// default \parskip of 0pt
#set par(
  leading: 0.57em,
  spacing: 0.57em,
)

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
#text(size: 2.488em, weight: "bold")[#smallcaps[Rahmat Hidayat]] #v(-0.2em)

#text(size: 1.44em)[Manajer Penjualan Senior dengan 14 tahun pengalaman di penjualan B2B dan pengembangan pasar]

#box(baseline: 0.2em, image(bytes("<svg xmlns=\"http://www.w3.org/2000/svg\" viewBox=\"0 0 512 512\"><path fill=\"#000000\" d=\"M160.2 25C152.3 6.1 131.7-3.9 112.1 1.4l-5.5 1.5c-64.6 17.6-119.8 80.2-103.7 156.4 37.1 175 174.8 312.7 349.8 349.8 76.3 16.2 138.8-39.1 156.4-103.7l1.5-5.5c5.4-19.7-4.7-40.3-23.5-48.1l-97.3-40.5c-16.5-6.9-35.6-2.1-47 11.8l-38.6 47.2C233.9 335.4 177.3 277 144.8 205.3L189 169.3c13.9-11.3 18.6-30.4 11.8-47L160.2 25z\"/></svg>"), format: "svg", height: 0.9em))~#link("tel:+62 21 555 0198")[\+62 21 555 0198] | #box(baseline: 0.2em, image(bytes("<svg xmlns=\"http://www.w3.org/2000/svg\" viewBox=\"0 0 512 512\"><path fill=\"#000000\" d=\"M61.4 64C27.5 64 0 91.5 0 125.4 0 126.3 0 127.1 .1 128L0 128 0 384c0 35.3 28.7 64 64 64l384 0c35.3 0 64-28.7 64-64l0-256-.1 0c0-.9 .1-1.7 .1-2.6 0-33.9-27.5-61.4-61.4-61.4L61.4 64zM464 192.3L464 384c0 8.8-7.2 16-16 16L64 400c-8.8 0-16-7.2-16-16l0-191.7 154.8 117.4c31.4 23.9 74.9 23.9 106.4 0L464 192.3zM48 125.4C48 118 54 112 61.4 112l389.2 0c7.4 0 13.4 6 13.4 13.4 0 4.2-2 8.2-5.3 10.7L280.2 271.5c-14.3 10.8-34.1 10.8-48.4 0L53.3 136.1c-3.3-2.5-5.3-6.5-5.3-10.7z\"/></svg>"), format: "svg", height: 0.9em))~#link("mailto:rahmat.hidayat@contoh.co.id")[rahmat\.hidayat\@contoh\.co\.id] | #box(baseline: 0.2em, image(bytes("<svg xmlns=\"http://www.w3.org/2000/svg\" viewBox=\"0 0 512 512\"><path fill=\"#000000\" d=\"M351.9 280l-190.9 0c2.9 64.5 17.2 123.9 37.5 167.4 11.4 24.5 23.7 41.8 35.1 52.4 11.2 10.5 18.9 12.2 22.9 12.2s11.7-1.7 22.9-12.2c11.4-10.6 23.7-28 35.1-52.4 20.3-43.5 34.6-102.9 37.5-167.4zM160.9 232l190.9 0C349 167.5 334.7 108.1 314.4 64.6 303 40.2 290.7 22.8 279.3 12.2 268.1 1.7 260.4 0 256.4 0s-11.7 1.7-22.9 12.2c-11.4 10.6-23.7 28-35.1 52.4-20.3 43.5-34.6 102.9-37.5 167.4zm-48 0C116.4 146.4 138.5 66.9 170.8 14.7 78.7 47.3 10.9 131.2 1.5 232l111.4 0zM1.5 280c9.4 100.8 77.2 184.7 169.3 217.3-32.3-52.2-54.4-131.7-57.9-217.3L1.5 280zm398.4 0c-3.5 85.6-25.6 165.1-57.9 217.3 92.1-32.7 159.9-116.5 169.3-217.3l-111.4 0zm111.4-48C501.9 131.2 434.1 47.3 342 14.7 374.3 66.9 396.4 146.4 399.9 232l111.4 0z\"/></svg>"), format: "svg", height: 0.9em))~#link("https://rahmathidayat.id")[https\:\/\/rahmathidayat\.id]

Jl\. Letjen S\. Parman No\. 45, Jakarta Barat, DKI Jakarta, Indonesia, 11470

#box(baseline: 0.2em, image(bytes("<svg xmlns=\"http://www.w3.org/2000/svg\" viewBox=\"0 0 448 512\"><path fill=\"#000000\" d=\"M416 32L31.9 32C14.3 32 0 46.5 0 64.3L0 447.7C0 465.5 14.3 480 31.9 480L416 480c17.6 0 32-14.5 32-32.3l0-383.4C448 46.5 433.6 32 416 32zM135.4 416l-66.4 0 0-213.8 66.5 0 0 213.8-.1 0zM102.2 96a38.5 38.5 0 1 1 0 77 38.5 38.5 0 1 1 0-77zM384.3 416l-66.4 0 0-104c0-24.8-.5-56.7-34.5-56.7-34.6 0-39.9 27-39.9 54.9l0 105.8-66.4 0 0-213.8 63.7 0 0 29.2 .9 0c8.9-16.8 30.6-34.5 62.9-34.5 67.2 0 79.7 44.3 79.7 101.9l0 117.2z\"/></svg>"), format: "svg", height: 0.9em)) #link("https://www.linkedin.com/in/rahmat-hidayat-sales")[rahmat\-hidayat\-sales] | #box(baseline: 0.2em, image(bytes("<svg xmlns=\"http://www.w3.org/2000/svg\" viewBox=\"0 0 512 512\"><path fill=\"#000000\" d=\"M459.4 151.7c.3 4.5 .3 9.1 .3 13.6 0 138.7-105.6 298.6-298.6 298.6-59.5 0-114.7-17.2-161.1-47.1 8.4 1 16.6 1.3 25.3 1.3 49.1 0 94.2-16.6 130.3-44.8-46.1-1-84.8-31.2-98.1-72.8 6.5 1 13 1.6 19.8 1.6 9.4 0 18.8-1.3 27.6-3.6-48.1-9.7-84.1-52-84.1-103l0-1.3c14 7.8 30.2 12.7 47.4 13.3-28.3-18.8-46.8-51-46.8-87.4 0-19.5 5.2-37.4 14.3-53 51.7 63.7 129.3 105.3 216.4 109.8-1.6-7.8-2.6-15.9-2.6-24 0-57.8 46.8-104.9 104.9-104.9 30.2 0 57.5 12.7 76.7 33.1 23.7-4.5 46.5-13.3 66.6-25.3-7.8 24.4-24.4 44.8-46.1 57.8 21.1-2.3 41.6-8.1 60.4-16.2-14.3 20.8-32.2 39.3-52.6 54.3z\"/></svg>"), format: "svg", height: 0.9em)) #link("https://twitter.com/rahmat_sales")[rahmat\_sales]
]

= Informasi Dasar

#resume-pad[
Manajer Penjualan dengan pengalaman lebih dari 14 tahun dalam membangun tim berkinerja tinggi, merancang strategi penjualan B2B, dan memperluas pangsa pasar di Indonesia\. Terbiasa memimpin tim lintas wilayah, mengelola saluran prospek bernilai miliaran rupiah, serta membangun hubungan jangka panjang dengan pelanggan korporat\.

- Meningkatkan pendapatan regional sebesar 35% dalam dua tahun melalui perencanaan penjualan berbasis data
- Memimpin tim 18 orang dengan tingkat pencapaian target rata\-rata 112% selama tiga tahun berturut\-turut
- Mengembangkan program pelatihan negosiasi dan CRM yang meningkatkan konversi prospek sebesar 24%
- Berpengalaman dalam analisis pasar, penetapan harga, dan pengelolaan saluran distribusi di sektor ritel dan teknologi
]

= Pendidikan
#resume-pad[
#resume-subheading[Universitas Indonesia][#link("https://www.ui.ac.id")[https\:\/\/www\.ui\.ac\.id]][Sarjana, Manajemen, Nilai: 3\.72][Sep 2006–Jul 2010]
- Memperoleh pemahaman kuat dalam manajemen penjualan, riset pasar, dan perilaku konsumen
- Aktif sebagai koordinator acara karier di organisasi kemahasiswaan
- Menyelesaikan skripsi tentang strategi penetapan harga produk ritel
#strong[Mata Kuliah]: Manajemen Penjualan, Perilaku Konsumen, Riset Pemasaran, Strategi Bisnis, Negosiasi Bisnis, Analisis Keuangan
]

= Pengalaman Kerja
#resume-pad[
#resume-subheading[Manajer Penjualan Senior][#link("https://www.majusentosa.co.id")[https\:\/\/www\.majusentosa\.co\.id]][PT Maju Sentosa Nusantara][Jan 2024–Sekarang]
- Memimpin tim penjualan nasional yang terdiri dari 24 profesional di 6 wilayah
- Menyusun strategi masuk pasar dan rencana penjualan tahunan dengan target pertumbuhan 25%
- Membangun kemitraan dengan 40 pelanggan korporat dan distributor utama
- Meningkatkan akurasi prakiraan penjualan dari 78% menjadi 94% melalui optimalisasi CRM
- Mengelola anggaran promosi dan insentif penjualan secara disiplin
#strong[Kata Kunci]: Strategi Penjualan, Kepemimpinan Tim, Kemitraan Strategis, CRM

#resume-subheading[Manajer Penjualan Regional][#link("https://www.sentosaretail.co.id")[https\:\/\/www\.sentosaretail\.co\.id]][PT Sentosa Retail Indonesia][Feb 2019–Des 2023]
- Mengelola portofolio pelanggan ritel modern dan grosir di wilayah Jabodetabek
- Mencapai pertumbuhan pendapatan regional 35% dalam dua tahun melalui perencanaan berbasis data
- Memimpin negosiasi kontrak tahunan dengan 15 jaringan ritel utama
- Mengembangkan program pelatihan negosiasi yang meningkatkan konversi prospek sebesar 24%
- Menyusun laporan kinerja penjualan bulanan untuk manajemen senior
#strong[Kata Kunci]: Penjualan Regional, Negosiasi, Ritel Modern, Analisis Kinerja

#resume-subheading[Eksekutif Penjualan Senior][#link("https://www.karyadigital.co.id")[https\:\/\/www\.karyadigital\.co\.id]][PT Karya Digital Nusantara][Mar 2014–Jan 2019]
- Mengelola siklus penjualan solusi perangkat lunak B2B dari prospek hingga penutupan
- Mencapai 118% dari target penjualan tahunan selama tiga tahun berturut\-turut
- Membangun hubungan dengan pelanggan korporat di sektor keuangan dan manufaktur
- Berkolaborasi dengan tim produk untuk menyusun penawaran dan demonstrasi solusi
#strong[Kata Kunci]: Penjualan B2B, Solusi Perangkat Lunak, Manajemen Prospek, Presentasi Bisnis

#resume-subheading[Staf Penjualan][#link("https://www.sinarniaga.co.id")[https\:\/\/www\.sinarniaga\.co\.id]][PT Sinar Niaga Abadi][Jul 2010–Feb 2014]
- Menangani penjualan langsung dan pengembangan basis pelanggan baru
- Menyusun laporan kunjungan dan aktivitas penjualan harian
- Membantu proses penagihan dan penyelesaian keluhan pelanggan
- Meraih penghargaan staf penjualan terbaik pada tahun 2013
#strong[Kata Kunci]: Penjualan Langsung, Pelayanan Pelanggan, Administrasi Penjualan
]

= Bahasa
#resume-pad[
#grid(columns: (auto, 1fr), column-gutter: 1em, align: (left, right), [#strong[Indonesia]: Bahasa Ibu / Bilingual], [#strong[Kata Kunci]: Bahasa ibu])

#grid(columns: (auto, 1fr), column-gutter: 1em, align: (left, right), [#strong[Inggris]: Tingkat Profesional Penuh], [#strong[Kata Kunci]: TOEFL 610, Presentasi bisnis, Negosiasi])
]

= Keahlian
#resume-pad[
#grid(columns: (auto, 1fr), column-gutter: 1em, align: (left, right), [#strong[Manajemen Penjualan]: Ahli], [#strong[Kata Kunci]: Perencanaan Penjualan, Prakiraan Penjualan, Manajemen Saluran Penjualan, Penetapan Target])

#grid(columns: (auto, 1fr), column-gutter: 1em, align: (left, right), [#strong[Pengembangan Bisnis]: Mahir], [#strong[Kata Kunci]: Riset Pasar, Analisis Kompetitor, Strategi Masuk Pasar])

#grid(columns: (auto, 1fr), column-gutter: 1em, align: (left, right), [#strong[Negosiasi]: Mahir], [#strong[Kata Kunci]: Negosiasi Kontrak, Presentasi Bisnis, Hubungan Pelanggan])

#grid(columns: (auto, 1fr), column-gutter: 1em, align: (left, right), [#strong[Kepemimpinan Tim]: Mahir], [#strong[Kata Kunci]: Rekrutmen Tim, Pelatihan Penjualan, Manajemen Kinerja])

#grid(columns: (auto, 1fr), column-gutter: 1em, align: (left, right), [#strong[Analisis Pasar]: Menengah], [#strong[Kata Kunci]: Analisis Data Penjualan, Segmentasi Pelanggan])

#grid(columns: (auto, 1fr), column-gutter: 1em, align: (left, right), [#strong[Manajemen Hubungan Pelanggan]: Mahir], [#strong[Kata Kunci]: CRM, Retensi Pelanggan, Kepuasan Pelanggan])
]

= Penghargaan
#resume-pad[
#resume-subheading[Sales Manager Terbaik Regional Jabodetabek][][PT Sentosa Retail Indonesia][Nov 2023]
Diberikan kepada manajer penjualan dengan pencapaian target regional tertinggi, pertumbuhan pendapatan berkelanjutan, dan kepemimpinan tim yang konsisten\.
]

= Sertifikat
#resume-pad[
#resume-subheading[Sertifikasi Manajemen Penjualan Profesional][#link("https://www.amji.or.id/sertifikasi")[https\:\/\/www\.amji\.or\.id\/sertifikasi]][Asosiasi Manajemen Penjualan Indonesia][Mar 2022]
]

= Publikasi
#resume-pad[
#resume-subheading[Membangun Tim Penjualan Berkinerja Tinggi di Era Digital][#link("https://jurnal.ui.ac.id/index.php/jmpi")[https\:\/\/jurnal\.ui\.ac\.id\/index\.php\/jmpi]][Jurnal Manajemen dan Pemasaran Indonesia][Agu 2021]
- Membahas praktik terbaik dalam membangun tim penjualan yang adaptif terhadap kanal digital
- Menganalisis peran data pelanggan dan CRM dalam meningkatkan produktivitas penjualan
- Memberikan kerangka kerja untuk evaluasi kinerja dan pengembangan kompetensi tim
]

= Proyek
#resume-pad[
#resume-subheading[Program Akselerasi Penjualan Regional][#link("https://rahmathidayat.id/proyek/akselerasi-penjualan")[https\:\/\/rahmathidayat\.id\/proyek\/akselerasi\-penjualan]][Program peningkatan penjualan regional melalui pelatihan dan optimalisasi CRM\.][Jan 2022–Des 2023]
- Merancang kurikulum pelatihan negosiasi dan penjualan konsultatif untuk 45 tenaga penjualan
- Mengoptimalkan penggunaan CRM untuk pelacakan prospek dan prakiraan penjualan
- Meningkatkan konversi prospek sebesar 24% dan memperpendek siklus penjualan rata\-rata 18 hari
- Membangun dasbor kinerja mingguan untuk memantau pencapaian target per wilayah
#strong[Kata Kunci]: Akselerasi Penjualan, CRM, Pelatihan Tim
]

= Minat
#resume-pad[
#strong[Olahraga]: Futsal, Bersepeda, Renang

#strong[Musik]: Gitar, Musik Jazz
]

= Kegiatan Sukarela
#resume-pad[
#resume-subheading[Mentor Kewirausahaan][#link("https://ypkn.or.id")[https\:\/\/ypkn\.or\.id]][Yayasan Pendidikan Kewirausahaan Nusantara][Mar 2018–Des 2022]
- Mendampingi pelaku usaha muda dalam menyusun rencana penjualan dan strategi pemasaran
- Memberikan pelatihan dasar negosiasi dan pengelolaan hubungan pelanggan
- Membantu evaluasi model bisnis peserta program inkubasi
- Berkontribusi pada pengembangan modul pelatihan penjualan untuk komunitas lokal
]