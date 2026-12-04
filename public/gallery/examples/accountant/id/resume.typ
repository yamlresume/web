#set document(
  title: "Ratna Puspitasari - Akuntan Senior | Pelaporan Keuangan & Perpajakan",
  author: "Ratna Puspitasari",
  keywords: "Akuntansi Keuangan, Perpajakan, Audit dan Pengendalian, Perangkat Lunak Akuntansi",
  description: "Résumé of Ratna Puspitasari",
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
#text(size: 2.488em, weight: "bold")[#smallcaps[Ratna Puspitasari]] #v(-0.2em)

#text(size: 1.44em)[Akuntan Senior | Pelaporan Keuangan & Perpajakan]

#box(baseline: 0.2em, image(bytes("<svg xmlns=\"http://www.w3.org/2000/svg\" viewBox=\"0 0 512 512\"><path fill=\"#000000\" d=\"M160.2 25C152.3 6.1 131.7-3.9 112.1 1.4l-5.5 1.5c-64.6 17.6-119.8 80.2-103.7 156.4 37.1 175 174.8 312.7 349.8 349.8 76.3 16.2 138.8-39.1 156.4-103.7l1.5-5.5c5.4-19.7-4.7-40.3-23.5-48.1l-97.3-40.5c-16.5-6.9-35.6-2.1-47 11.8l-38.6 47.2C233.9 335.4 177.3 277 144.8 205.3L189 169.3c13.9-11.3 18.6-30.4 11.8-47L160.2 25z\"/></svg>"), format: "svg", height: 0.9em))~#link("tel:+62 812 3456 7890")[\+62 812 3456 7890] | #box(baseline: 0.2em, image(bytes("<svg xmlns=\"http://www.w3.org/2000/svg\" viewBox=\"0 0 512 512\"><path fill=\"#000000\" d=\"M61.4 64C27.5 64 0 91.5 0 125.4 0 126.3 0 127.1 .1 128L0 128 0 384c0 35.3 28.7 64 64 64l384 0c35.3 0 64-28.7 64-64l0-256-.1 0c0-.9 .1-1.7 .1-2.6 0-33.9-27.5-61.4-61.4-61.4L61.4 64zM464 192.3L464 384c0 8.8-7.2 16-16 16L64 400c-8.8 0-16-7.2-16-16l0-191.7 154.8 117.4c31.4 23.9 74.9 23.9 106.4 0L464 192.3zM48 125.4C48 118 54 112 61.4 112l389.2 0c7.4 0 13.4 6 13.4 13.4 0 4.2-2 8.2-5.3 10.7L280.2 271.5c-14.3 10.8-34.1 10.8-48.4 0L53.3 136.1c-3.3-2.5-5.3-6.5-5.3-10.7z\"/></svg>"), format: "svg", height: 0.9em))~#link("mailto:ratna.puspitasari@example.co.id")[ratna\.puspitasari\@example\.co\.id] | #box(baseline: 0.2em, image(bytes("<svg xmlns=\"http://www.w3.org/2000/svg\" viewBox=\"0 0 512 512\"><path fill=\"#000000\" d=\"M351.9 280l-190.9 0c2.9 64.5 17.2 123.9 37.5 167.4 11.4 24.5 23.7 41.8 35.1 52.4 11.2 10.5 18.9 12.2 22.9 12.2s11.7-1.7 22.9-12.2c11.4-10.6 23.7-28 35.1-52.4 20.3-43.5 34.6-102.9 37.5-167.4zM160.9 232l190.9 0C349 167.5 334.7 108.1 314.4 64.6 303 40.2 290.7 22.8 279.3 12.2 268.1 1.7 260.4 0 256.4 0s-11.7 1.7-22.9 12.2c-11.4 10.6-23.7 28-35.1 52.4-20.3 43.5-34.6 102.9-37.5 167.4zm-48 0C116.4 146.4 138.5 66.9 170.8 14.7 78.7 47.3 10.9 131.2 1.5 232l111.4 0zM1.5 280c9.4 100.8 77.2 184.7 169.3 217.3-32.3-52.2-54.4-131.7-57.9-217.3L1.5 280zm398.4 0c-3.5 85.6-25.6 165.1-57.9 217.3 92.1-32.7 159.9-116.5 169.3-217.3l-111.4 0zm111.4-48C501.9 131.2 434.1 47.3 342 14.7 374.3 66.9 396.4 146.4 399.9 232l111.4 0z\"/></svg>"), format: "svg", height: 0.9em))~#link("https://ratnapuspitasari.id")[https\:\/\/ratnapuspitasari\.id]

Jl\. Jenderal Sudirman Kav\. 52\-53, Jakarta, DKI Jakarta, Indonesia, 12190

#box(baseline: 0.2em, image(bytes("<svg xmlns=\"http://www.w3.org/2000/svg\" viewBox=\"0 0 448 512\"><path fill=\"#000000\" d=\"M416 32L31.9 32C14.3 32 0 46.5 0 64.3L0 447.7C0 465.5 14.3 480 31.9 480L416 480c17.6 0 32-14.5 32-32.3l0-383.4C448 46.5 433.6 32 416 32zM135.4 416l-66.4 0 0-213.8 66.5 0 0 213.8-.1 0zM102.2 96a38.5 38.5 0 1 1 0 77 38.5 38.5 0 1 1 0-77zM384.3 416l-66.4 0 0-104c0-24.8-.5-56.7-34.5-56.7-34.6 0-39.9 27-39.9 54.9l0 105.8-66.4 0 0-213.8 63.7 0 0 29.2 .9 0c8.9-16.8 30.6-34.5 62.9-34.5 67.2 0 79.7 44.3 79.7 101.9l0 117.2z\"/></svg>"), format: "svg", height: 0.9em)) #link("https://www.linkedin.com/in/ratnapuspitasari")[ratnapuspitasari]
]

= Informasi Dasar

#resume-pad[
Akuntan profesional dengan pengalaman lebih dari 8 tahun dalam pelaporan keuangan, perpajakan, dan audit internal untuk perusahaan manufaktur dan ritel\. Terbiasa menyusun laporan keuangan konsolidasi sesuai PSAK, mengelola kepatuhan pajak, serta meningkatkan efisiensi proses tutup buku bulanan\.

- Menguasai penyusunan laporan keuangan, rekonsiliasi, dan analisis varians\.
- Berpengalaman memimpin tim kecil dan berkoordinasi dengan auditor eksternal\.
- Teliti, berorientasi pada tenggat waktu, dan komunikatif dalam menjelaskan data keuangan kepada manajemen\.
]

= Pendidikan
#resume-pad[
#resume-subheading[Universitas Indonesia][#link("https://www.ui.ac.id")[https\:\/\/www\.ui\.ac\.id]][Sarjana, Akuntansi, Nilai: 3\.72][Sep 2012–Jul 2016]
- Menyelesaikan studi dengan predikat cum laude dan fokus pada akuntansi keuangan serta perpajakan\.
- Aktif dalam organisasi kemahasiswaan bidang akuntansi dan kegiatan pelatihan penyusunan laporan keuangan\.
- Mengembangkan keterampilan analisis data keuangan melalui tugas akhir tentang pengendalian internal\.
#strong[Mata Kuliah]: Akuntansi Keuangan Menengah, Akuntansi Keuangan Lanjutan, Akuntansi Biaya, Perpajakan, Audit, Sistem Informasi Akuntansi, Manajemen Keuangan, Ekonomi Mikro dan Makro
]

= Pengalaman Kerja
#resume-pad[
#resume-subheading[Akuntan Senior][#link("https://www.sinarfin.co.id")[https\:\/\/www\.sinarfin\.co\.id]][PT Sinar Nusantara Finansial][Jan 2021–Sekarang]
- Menyusun dan meninjau laporan keuangan bulanan serta laporan konsolidasi sesuai PSAK\.
- Mengelola proses tutup buku, rekonsiliasi akun, dan analisis varians untuk manajemen\.
- Memimpin tim berisi tiga staf akuntansi dalam penyelesaian laporan dan kepatuhan pajak\.
- Berkoordinasi dengan auditor eksternal dan memastikan temuan audit ditindaklanjuti tepat waktu\.
- Meningkatkan efisiensi rekonsiliasi bank melalui otomasi template dan kontrol internal\.
#strong[Kata Kunci]: Pelaporan Keuangan, Konsolidasi, Audit Internal, Perpajakan

#resume-subheading[Akuntan][#link("https://www.cahayamandiri.co.id")[https\:\/\/www\.cahayamandiri\.co\.id]][PT Cahaya Mandiri Retail][Agu 2016–Des 2020]
- Menyiapkan jurnal, buku besar, dan laporan keuangan bulanan untuk lima cabang ritel\.
- Menangani rekonsiliasi piutang, utang, persediaan, dan kas serta memantau selisih transaksi\.
- Menyusun SPT PPh dan PPN, menerbitkan e\-Faktur, dan memastikan kepatuhan administrasi pajak\.
- Membantu proses audit tahunan dan penyusunan dokumentasi pendukung laporan keuangan\.
#strong[Kata Kunci]: Rekonsiliasi, PPh, PPN, e\-Faktur
]

= Bahasa
#resume-pad[
#grid(columns: (auto, 1fr), column-gutter: 1em, align: (left, right), [#strong[Indonesia]: Bahasa Ibu / Bilingual], [#strong[Kata Kunci]: Bahasa Ibu])

#grid(columns: (auto, 1fr), column-gutter: 1em, align: (left, right), [#strong[Inggris]: Tingkat Profesional Penuh], [#strong[Kata Kunci]: TOEFL 620, Komunikasi Bisnis])
]

= Keahlian
#resume-pad[
#grid(columns: (auto, 1fr), column-gutter: 1em, align: (left, right), [#strong[Akuntansi Keuangan]: Ahli], [#strong[Kata Kunci]: Standar Akuntansi Keuangan, PSAK, Konsolidasi, Laporan Keuangan])

#grid(columns: (auto, 1fr), column-gutter: 1em, align: (left, right), [#strong[Perpajakan]: Mahir], [#strong[Kata Kunci]: PPh, PPN, SPT, e\-Faktur])

#grid(columns: (auto, 1fr), column-gutter: 1em, align: (left, right), [#strong[Audit dan Pengendalian]: Mahir], [#strong[Kata Kunci]: Audit Internal, Pengendalian Internal, Manajemen Risiko])

#grid(columns: (auto, 1fr), column-gutter: 1em, align: (left, right), [#strong[Perangkat Lunak Akuntansi]: Mahir], [#strong[Kata Kunci]: SAP, Accurate, Microsoft Excel, Xero])
]

= Penghargaan
#resume-pad[
#resume-subheading[Penghargaan Kinerja Terbaik][][PT Sinar Nusantara Finansial][Des 2022]
Diberikan atas kontribusi dalam mempercepat proses tutup buku bulanan dan meningkatkan akurasi laporan keuangan konsolidasi\.
]

= Sertifikat
#resume-pad[
#resume-subheading[Brevet A & B][#link("https://www.iaiglobal.or.id")[https\:\/\/www\.iaiglobal\.or\.id]][Ikatan Akuntan Indonesia][Mar 2018]

#resume-subheading[Sertifikasi Pengadaan Barang dan Jasa][#link("https://www.lkpp.go.id")[https\:\/\/www\.lkpp\.go\.id]][LKPP][Agu 2019]
]

= Publikasi
#resume-pad[
#resume-subheading[Praktik Rekonsiliasi Pajak untuk Perusahaan Ritel][#link("https://www.jurnalakuntansiindonesia.id/artikel/rekonsiliasi-pajak-ritel")[https\:\/\/www\.jurnalakuntansiindonesia\.id\/artikel\/rekonsiliasi\-pajak\-ritel]][Jurnal Akuntansi Indonesia][Apr 2023]
- Membahas langkah praktis rekonsiliasi antara laporan keuangan komersial dan fiskal\.
- Memberikan contoh kontrol internal untuk mengurangi selisih pajak pada transaksi ritel\.
- Menjelaskan pentingnya dokumentasi pendukung dalam menghadapi pemeriksaan pajak\.
]

= Proyek
#resume-pad[
#resume-subheading[Otomasi Rekonsiliasi Bank][][Inisiatif internal untuk mengotomatisasi rekonsiliasi bank bulanan\.][Feb 2022–Nov 2023]
- Merancang template otomatis untuk mencocokkan mutasi bank dengan buku besar\.
- Mengurangi waktu rekonsiliasi bulanan hingga 40 persen\.
- Meningkatkan akurasi pencatatan kas dan mempermudah audit internal\.
#strong[Kata Kunci]: Otomasi, Rekonsiliasi, Efisiensi
]

= Minat
#resume-pad[
#strong[Keuangan Pribadi]: Perencanaan Investasi, Anggaran Rumah Tangga

#strong[Olahraga]: Lari, Bersepeda
]

= Kegiatan Sukarela
#resume-pad[
#resume-subheading[Relawan Pengajar Akuntansi][#link("https://www.iaiglobal.or.id")[https\:\/\/www\.iaiglobal\.or\.id]][Ikatan Akuntan Indonesia][Jan 2019–Des 2023]
- Mengajar dasar akuntansi dan penyusunan laporan keuangan bagi pelaku usaha kecil\.
- Menyusun modul pelatihan sederhana tentang pencatatan transaksi dan pengelolaan kas\.
- Membantu peserta memahami kewajiban perpajakan dasar secara praktis\.
]