#set document(
  title: "Budi Santoso - Insinyur Listrik Senior",
  author: "Budi Santoso",
  keywords: "Sistem Tenaga Listrik, Desain Elektrikal, Otomasi dan Kontrol, Manajemen Proyek",
  description: "Résumé of Budi Santoso",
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
#text(size: 2.488em, weight: "bold")[#smallcaps[Budi Santoso]] #v(-0.2em)

#text(size: 1.44em)[Insinyur Listrik Senior]

#box(baseline: 0.2em, image(bytes("<svg xmlns=\"http://www.w3.org/2000/svg\" viewBox=\"0 0 512 512\"><path fill=\"#000000\" d=\"M160.2 25C152.3 6.1 131.7-3.9 112.1 1.4l-5.5 1.5c-64.6 17.6-119.8 80.2-103.7 156.4 37.1 175 174.8 312.7 349.8 349.8 76.3 16.2 138.8-39.1 156.4-103.7l1.5-5.5c5.4-19.7-4.7-40.3-23.5-48.1l-97.3-40.5c-16.5-6.9-35.6-2.1-47 11.8l-38.6 47.2C233.9 335.4 177.3 277 144.8 205.3L189 169.3c13.9-11.3 18.6-30.4 11.8-47L160.2 25z\"/></svg>"), format: "svg", height: 0.9em))~#link("tel:+62 812 3456 7890")[\+62 812 3456 7890] | #box(baseline: 0.2em, image(bytes("<svg xmlns=\"http://www.w3.org/2000/svg\" viewBox=\"0 0 512 512\"><path fill=\"#000000\" d=\"M61.4 64C27.5 64 0 91.5 0 125.4 0 126.3 0 127.1 .1 128L0 128 0 384c0 35.3 28.7 64 64 64l384 0c35.3 0 64-28.7 64-64l0-256-.1 0c0-.9 .1-1.7 .1-2.6 0-33.9-27.5-61.4-61.4-61.4L61.4 64zM464 192.3L464 384c0 8.8-7.2 16-16 16L64 400c-8.8 0-16-7.2-16-16l0-191.7 154.8 117.4c31.4 23.9 74.9 23.9 106.4 0L464 192.3zM48 125.4C48 118 54 112 61.4 112l389.2 0c7.4 0 13.4 6 13.4 13.4 0 4.2-2 8.2-5.3 10.7L280.2 271.5c-14.3 10.8-34.1 10.8-48.4 0L53.3 136.1c-3.3-2.5-5.3-6.5-5.3-10.7z\"/></svg>"), format: "svg", height: 0.9em))~#link("mailto:budi.santoso@example.co.id")[budi\.santoso\@example\.co\.id] | #box(baseline: 0.2em, image(bytes("<svg xmlns=\"http://www.w3.org/2000/svg\" viewBox=\"0 0 512 512\"><path fill=\"#000000\" d=\"M351.9 280l-190.9 0c2.9 64.5 17.2 123.9 37.5 167.4 11.4 24.5 23.7 41.8 35.1 52.4 11.2 10.5 18.9 12.2 22.9 12.2s11.7-1.7 22.9-12.2c11.4-10.6 23.7-28 35.1-52.4 20.3-43.5 34.6-102.9 37.5-167.4zM160.9 232l190.9 0C349 167.5 334.7 108.1 314.4 64.6 303 40.2 290.7 22.8 279.3 12.2 268.1 1.7 260.4 0 256.4 0s-11.7 1.7-22.9 12.2c-11.4 10.6-23.7 28-35.1 52.4-20.3 43.5-34.6 102.9-37.5 167.4zm-48 0C116.4 146.4 138.5 66.9 170.8 14.7 78.7 47.3 10.9 131.2 1.5 232l111.4 0zM1.5 280c9.4 100.8 77.2 184.7 169.3 217.3-32.3-52.2-54.4-131.7-57.9-217.3L1.5 280zm398.4 0c-3.5 85.6-25.6 165.1-57.9 217.3 92.1-32.7 159.9-116.5 169.3-217.3l-111.4 0zm111.4-48C501.9 131.2 434.1 47.3 342 14.7 374.3 66.9 396.4 146.4 399.9 232l111.4 0z\"/></svg>"), format: "svg", height: 0.9em))~#link("https://budi-santoso.id")[https\:\/\/budi\-santoso\.id]

Jl\. Gatot Subroto No\. 88, Jakarta Selatan, DKI Jakarta, Indonesia, 12930

#box(baseline: 0.2em, image(bytes("<svg xmlns=\"http://www.w3.org/2000/svg\" viewBox=\"0 0 448 512\"><path fill=\"#000000\" d=\"M416 32L31.9 32C14.3 32 0 46.5 0 64.3L0 447.7C0 465.5 14.3 480 31.9 480L416 480c17.6 0 32-14.5 32-32.3l0-383.4C448 46.5 433.6 32 416 32zM135.4 416l-66.4 0 0-213.8 66.5 0 0 213.8-.1 0zM102.2 96a38.5 38.5 0 1 1 0 77 38.5 38.5 0 1 1 0-77zM384.3 416l-66.4 0 0-104c0-24.8-.5-56.7-34.5-56.7-34.6 0-39.9 27-39.9 54.9l0 105.8-66.4 0 0-213.8 63.7 0 0 29.2 .9 0c8.9-16.8 30.6-34.5 62.9-34.5 67.2 0 79.7 44.3 79.7 101.9l0 117.2z\"/></svg>"), format: "svg", height: 0.9em)) #link("https://www.linkedin.com/in/budisantoso-ee")[budisantoso\-ee] | #box(baseline: 0.2em, image(bytes("<svg xmlns=\"http://www.w3.org/2000/svg\" viewBox=\"0 0 512 512\"><path fill=\"#000000\" d=\"M216.5 362.5c-66-8-112.5-55.5-112.5-117 0-25 9-52 24-70-6.5-16.5-5.5-51.5 2-66 20-2.5 47 8 63 22.5 19-6 39-9 63.5-9s44.5 3 62.5 8.5c15.5-14 43-24.5 63-22 7 13.5 8 48.5 1.5 65.5 16 19 24.5 44.5 24.5 70.5 0 61.5-46.5 108-113.5 116.5 17 11 28.5 35 28.5 62.5l0 52C323 491.5 335.5 500 350.5 494 441 459.5 512 369 512 257 512 115.5 397 0 255.5 0S0 115.5 0 257c0 111 70.5 203 165.5 237.5 13.5 5 26.5-4 26.5-17.5l0-40c-7 3-16 5-24 5-33 0-52.5-18-66.5-51.5-5.5-13.5-11.5-21.5-23-23-6-.5-8-3-8-6 0-6 10-10.5 20-10.5 14.5 0 27 9 40 27.5 10 14.5 20.5 21 33 21s20.5-4.5 32-16c8.5-8.5 15-16 21-21z\"/></svg>"), format: "svg", height: 0.9em)) #link("https://github.com/budisantoso")[budisantoso]
]

= Informasi Dasar

#resume-pad[
Insinyur listrik dengan pengalaman lebih dari 8 tahun dalam perencanaan, desain, dan commissioning sistem tenaga listrik\.

- Berpengalaman dalam studi aliran daya, proteksi, dan optimasi distribusi tegangan menengah\.
- Terbiasa memimpin tim teknis, mengelola anggaran proyek, dan memastikan kepatuhan terhadap standar K3 serta SNI\.
- Kuat dalam penggunaan ETAP, DIgSILENT, AutoCAD Electrical, dan sistem SCADA\.
]

= Pendidikan
#resume-pad[
#resume-subheading[Institut Teknologi Bandung][#link("https://www.itb.ac.id")[https\:\/\/www\.itb\.ac\.id]][Sarjana, Teknik Elektro, Nilai: 3\.72][Agu 2012–Jul 2016]
- Fokus pada sistem tenaga listrik, mesin listrik, dan elektronika daya\.
- Menyelesaikan tugas akhir tentang optimasi keandalan jaringan distribusi\.
- Aktif dalam organisasi mahasiswa dan kompetisi desain teknik\.
#strong[Mata Kuliah]: Rangkaian Listrik, Mesin Listrik, Sistem Tenaga Listrik, Elektronika Daya, Sistem Kendali, Proteksi Sistem Tenaga, Instalasi Listrik, Manajemen Proyek Teknik
]

= Pengalaman Kerja
#resume-pad[
#resume-subheading[Insinyur Listrik Senior][#link("https://www.energinusantara.co.id")[https\:\/\/www\.energinusantara\.co\.id]][PT Energi Nusantara][Feb 2021–Sekarang]
- Memimpin desain elektrikal untuk gardu induk 150 kV dan sistem distribusi 20 kV\.
- Melakukan studi aliran daya, hubung singkat, dan koordinasi proteksi menggunakan ETAP\.
- Mengawasi commissioning, pengujian relay, dan integrasi SCADA bersama tim vendor\.
- Menyusun spesifikasi teknis, RAB, dan jadwal proyek untuk memastikan penyelesaian tepat waktu\.
- Membimbing 4 insinyur junior dan menerapkan standar keselamatan kelistrikan\.
#strong[Kata Kunci]: Sistem Tenaga, Desain Elektrikal, Commissioning, Kepatuhan

#resume-subheading[Insinyur Listrik][#link("https://www.sinardayamandiri.co.id")[https\:\/\/www\.sinardayamandiri\.co\.id]][PT Sinar Daya Mandiri][Mar 2017–Jan 2021]
- Merancang panel distribusi MV\/LV, single line diagram, dan tata letak kabel untuk proyek industri\.
- Melakukan survei lokasi, perhitungan beban, dan studi kelayakan teknis\.
- Berkoordinasi dengan kontraktor dan klien selama instalasi serta pengujian\.
- Menyusun laporan as\-built dan dokumentasi teknis\.
#strong[Kata Kunci]: Distribusi Tenaga, Panel Listrik, AutoCAD, Studi Kelayakan

#resume-subheading[Insinyur Listrik Junior][#link("https://www.primateknik.co.id")[https\:\/\/www\.primateknik\.co\.id]][PT Prima Teknik Elektrikal][Agu 2016–Feb 2017]
- Mendukung senior engineer dalam perhitungan beban dan pemilihan peralatan listrik\.
- Membantu proses pengujian panel dan instalasi penerangan\.
- Menyiapkan gambar kerja AutoCAD dan bill of quantity\.
#strong[Kata Kunci]: Instalasi Listrik, Gambar Kerja, Bill of Quantity
]

= Bahasa
#resume-pad[
#grid(columns: (auto, 1fr), column-gutter: 1em, align: (left, right), [#strong[Indonesia]: Bahasa Ibu / Bilingual], [#strong[Kata Kunci]: Bahasa ibu, Penulisan teknis])

#grid(columns: (auto, 1fr), column-gutter: 1em, align: (left, right), [#strong[Inggris]: Tingkat Profesional Penuh], [#strong[Kata Kunci]: TOEFL 105, Presentasi teknis])

#grid(columns: (auto, 1fr), column-gutter: 1em, align: (left, right), [#strong[Mandarin]: Tingkat Dasar], [#strong[Kata Kunci]: HSK 2])
]

= Keahlian
#resume-pad[
#grid(columns: (auto, 1fr), column-gutter: 1em, align: (left, right), [#strong[Sistem Tenaga Listrik]: Ahli], [#strong[Kata Kunci]: Perencanaan Distribusi, Analisis Aliran Daya, Proteksi Sistem, ETAP, DIgSILENT])

#grid(columns: (auto, 1fr), column-gutter: 1em, align: (left, right), [#strong[Desain Elektrikal]: Mahir], [#strong[Kata Kunci]: AutoCAD Electrical, Panel MV\/LV, Single Line Diagram, Kabel dan Trafo])

#grid(columns: (auto, 1fr), column-gutter: 1em, align: (left, right), [#strong[Otomasi dan Kontrol]: Mahir], [#strong[Kata Kunci]: PLC Siemens, SCADA, HMI, Inverter])

#grid(columns: (auto, 1fr), column-gutter: 1em, align: (left, right), [#strong[Manajemen Proyek]: Menengah], [#strong[Kata Kunci]: Microsoft Project, QA\/QC, K3 Listrik, Anggaran])
]

= Penghargaan
#resume-pad[
#resume-subheading[Penghargaan Proyek Terbaik][][PT Energi Nusantara][Des 2023]
Diberikan atas kontribusi dalam menyelesaikan modernisasi gardu induk 150 kV dengan tingkat keandalan di atas target\.

#resume-subheading[Insinyur Muda Berprestasi][][Persatuan Insinyur Indonesia][Nov 2019]
Penghargaan untuk insinyur muda yang menunjukkan kinerja teknis dan kepemimpinan proyek yang menonjol\.
]

= Sertifikat
#resume-pad[
#resume-subheading[Insinyur Listrik Bersertifikat][#link("https://www.pii.or.id")[https\:\/\/www\.pii\.or\.id]][Persatuan Insinyur Indonesia][Jun 2018]

#resume-subheading[Ahli K3 Listrik][#link("https://kemnaker.go.id")[https\:\/\/kemnaker\.go\.id]][Kementerian Ketenagakerjaan Republik Indonesia][Mar 2020]

#resume-subheading[Manajer Energi Bersertifikat][#link("https://www.esdm.go.id")[https\:\/\/www\.esdm\.go\.id]][Kementerian ESDM][Sep 2022]
]

= Publikasi
#resume-pad[
#resume-subheading[Optimasi Penempatan Kapasitor untuk Perbaikan Tegangan pada Jaringan Distribusi 20 kV][#link("https://jurnal.ft.undip.ac.id/index.php/transmisi")[https\:\/\/jurnal\.ft\.undip\.ac\.id\/index\.php\/transmisi]][Jurnal Teknik Elektro Indonesia][Okt 2021]
- Membahas metode penempatan kapasitor shunt untuk memperbaiki profil tegangan\.
- Menggunakan simulasi ETAP dan data beban penyulang 20 kV\.
- Diterbitkan pada jurnal nasional terakreditasi\.
]

= Referensi
#resume-pad[
#resume-subheading[Dr\. Ir\. Siti Rahmawati, M\.T\.][Dosen Teknik Elektro][siti\.rahmawati\@itb\.ac\.id][\+62 22 250 1234]
Budi Santoso memiliki kemampuan analisis teknis yang kuat, kepemimpinan proyek yang baik, dan komitmen tinggi terhadap keselamatan kerja\. Ia layak menjadi bagian dari tim engineering yang menuntut keandalan tinggi\.
]

= Proyek
#resume-pad[
#resume-subheading[Modernisasi Gardu Induk 150 kV][#link("https://www.energinusantara.co.id/proyek/gardu-induk-150-kv")[https\:\/\/www\.energinusantara\.co\.id\/proyek\/gardu\-induk\-150\-kv]][Modernisasi sistem proteksi dan SCADA pada gardu induk 150 kV\.][Jan 2022–Nov 2023]
- Meningkatkan keandalan pasokan listrik melalui penggantian relay proteksi dan integrasi SCADA\.
- Mengoordinasikan commissioning tanpa gangguan operasional\.
- Mengurangi waktu pemulihan gangguan sebesar 25%\.
#strong[Kata Kunci]: Gardu Induk, SCADA, Relay Proteksi, Commissioning

#resume-subheading[Sistem Monitoring Energi Pabrik][#link("https://www.sinardayamandiri.co.id/proyek/monitoring-energi")[https\:\/\/www\.sinardayamandiri\.co\.id\/proyek\/monitoring\-energi]][Implementasi monitoring energi berbasis IoT untuk pabrik manufaktur\.][Mar 2020–Des 2020]
- Mengembangkan dashboard monitoring konsumsi energi untuk tiga lini produksi\.
- Mengintegrasikan sensor daya dan gateway IoT dengan sistem pelaporan\.
- Mengidentifikasi peluang penghematan energi hingga 12%\.
#strong[Kata Kunci]: IoT, Energi, Dashboard
]

= Minat
#resume-pad[
#strong[Energi Terbarukan]: PLTS, PLTB, Transisi Energi

#strong[Sepeda]: Gowes, Perawatan Sepeda
]

= Kegiatan Sukarela
#resume-pad[
#resume-subheading[Mentor Teknis][#link("https://www.miei.or.id")[https\:\/\/www\.miei\.or\.id]][Masyarakat Insinyur Listrik Indonesia][Jan 2018–Des 2022]
- Menjadi mentor teknis bagi mahasiswa dan lulusan baru di bidang teknik elektro\.
- Membantu menyelenggarakan pelatihan ETAP, K3 listrik, dan persiapan sertifikasi\.
- Berkontribusi pada program pengabdian masyarakat instalasi listrik sekolah\.
]