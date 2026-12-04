#set document(
  title: "Rina Kusumawardhani - Apoteker Klinis dan Manajer Farmasi Rumah Sakit",
  author: "Rina Kusumawardhani",
  keywords: "Farmasi Klinis, Manajemen Farmasi, Sistem Informasi Farmasi",
  description: "Résumé of Rina Kusumawardhani",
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
#text(size: 2.488em, weight: "bold")[#smallcaps[Rina Kusumawardhani]] #v(-0.2em)

#text(size: 1.44em)[Apoteker Klinis dan Manajer Farmasi Rumah Sakit]

#box(baseline: 0.2em, image(bytes("<svg xmlns=\"http://www.w3.org/2000/svg\" viewBox=\"0 0 512 512\"><path fill=\"#000000\" d=\"M160.2 25C152.3 6.1 131.7-3.9 112.1 1.4l-5.5 1.5c-64.6 17.6-119.8 80.2-103.7 156.4 37.1 175 174.8 312.7 349.8 349.8 76.3 16.2 138.8-39.1 156.4-103.7l1.5-5.5c5.4-19.7-4.7-40.3-23.5-48.1l-97.3-40.5c-16.5-6.9-35.6-2.1-47 11.8l-38.6 47.2C233.9 335.4 177.3 277 144.8 205.3L189 169.3c13.9-11.3 18.6-30.4 11.8-47L160.2 25z\"/></svg>"), format: "svg", height: 0.9em))~#link("tel:+62 812 3456 7890")[\+62 812 3456 7890] | #box(baseline: 0.2em, image(bytes("<svg xmlns=\"http://www.w3.org/2000/svg\" viewBox=\"0 0 512 512\"><path fill=\"#000000\" d=\"M61.4 64C27.5 64 0 91.5 0 125.4 0 126.3 0 127.1 .1 128L0 128 0 384c0 35.3 28.7 64 64 64l384 0c35.3 0 64-28.7 64-64l0-256-.1 0c0-.9 .1-1.7 .1-2.6 0-33.9-27.5-61.4-61.4-61.4L61.4 64zM464 192.3L464 384c0 8.8-7.2 16-16 16L64 400c-8.8 0-16-7.2-16-16l0-191.7 154.8 117.4c31.4 23.9 74.9 23.9 106.4 0L464 192.3zM48 125.4C48 118 54 112 61.4 112l389.2 0c7.4 0 13.4 6 13.4 13.4 0 4.2-2 8.2-5.3 10.7L280.2 271.5c-14.3 10.8-34.1 10.8-48.4 0L53.3 136.1c-3.3-2.5-5.3-6.5-5.3-10.7z\"/></svg>"), format: "svg", height: 0.9em))~#link("mailto:rina.kusumawardhani@example.co.id")[rina\.kusumawardhani\@example\.co\.id] | #box(baseline: 0.2em, image(bytes("<svg xmlns=\"http://www.w3.org/2000/svg\" viewBox=\"0 0 512 512\"><path fill=\"#000000\" d=\"M351.9 280l-190.9 0c2.9 64.5 17.2 123.9 37.5 167.4 11.4 24.5 23.7 41.8 35.1 52.4 11.2 10.5 18.9 12.2 22.9 12.2s11.7-1.7 22.9-12.2c11.4-10.6 23.7-28 35.1-52.4 20.3-43.5 34.6-102.9 37.5-167.4zM160.9 232l190.9 0C349 167.5 334.7 108.1 314.4 64.6 303 40.2 290.7 22.8 279.3 12.2 268.1 1.7 260.4 0 256.4 0s-11.7 1.7-22.9 12.2c-11.4 10.6-23.7 28-35.1 52.4-20.3 43.5-34.6 102.9-37.5 167.4zm-48 0C116.4 146.4 138.5 66.9 170.8 14.7 78.7 47.3 10.9 131.2 1.5 232l111.4 0zM1.5 280c9.4 100.8 77.2 184.7 169.3 217.3-32.3-52.2-54.4-131.7-57.9-217.3L1.5 280zm398.4 0c-3.5 85.6-25.6 165.1-57.9 217.3 92.1-32.7 159.9-116.5 169.3-217.3l-111.4 0zm111.4-48C501.9 131.2 434.1 47.3 342 14.7 374.3 66.9 396.4 146.4 399.9 232l111.4 0z\"/></svg>"), format: "svg", height: 0.9em))~#link("https://rinakusumawardhani.id")[https\:\/\/rinakusumawardhani\.id]

Jalan Cikini Raya No\. 45, Jakarta Pusat, DKI Jakarta, Indonesia, 10330

#box(baseline: 0.2em, image(bytes("<svg xmlns=\"http://www.w3.org/2000/svg\" viewBox=\"0 0 448 512\"><path fill=\"#000000\" d=\"M416 32L31.9 32C14.3 32 0 46.5 0 64.3L0 447.7C0 465.5 14.3 480 31.9 480L416 480c17.6 0 32-14.5 32-32.3l0-383.4C448 46.5 433.6 32 416 32zM135.4 416l-66.4 0 0-213.8 66.5 0 0 213.8-.1 0zM102.2 96a38.5 38.5 0 1 1 0 77 38.5 38.5 0 1 1 0-77zM384.3 416l-66.4 0 0-104c0-24.8-.5-56.7-34.5-56.7-34.6 0-39.9 27-39.9 54.9l0 105.8-66.4 0 0-213.8 63.7 0 0 29.2 .9 0c8.9-16.8 30.6-34.5 62.9-34.5 67.2 0 79.7 44.3 79.7 101.9l0 117.2z\"/></svg>"), format: "svg", height: 0.9em)) #link("https://www.linkedin.com/in/rinakusumawardhani")[rinakusumawardhani] | #box(baseline: 0.2em, image(bytes("<svg xmlns=\"http://www.w3.org/2000/svg\" viewBox=\"0 0 448 512\"><path fill=\"#000000\" d=\"M224.3 141a115 115 0 1 0 -.6 230 115 115 0 1 0 .6-230zm-.6 40.4a74.6 74.6 0 1 1 .6 149.2 74.6 74.6 0 1 1 -.6-149.2zm93.4-45.1a26.8 26.8 0 1 1 53.6 0 26.8 26.8 0 1 1 -53.6 0zm129.7 27.2c-1.7-35.9-9.9-67.7-36.2-93.9-26.2-26.2-58-34.4-93.9-36.2-37-2.1-147.9-2.1-184.9 0-35.8 1.7-67.6 9.9-93.9 36.1s-34.4 58-36.2 93.9c-2.1 37-2.1 147.9 0 184.9 1.7 35.9 9.9 67.7 36.2 93.9s58 34.4 93.9 36.2c37 2.1 147.9 2.1 184.9 0 35.9-1.7 67.7-9.9 93.9-36.2 26.2-26.2 34.4-58 36.2-93.9 2.1-37 2.1-147.8 0-184.8zM399 388c-7.8 19.6-22.9 34.7-42.6 42.6-29.5 11.7-99.5 9-132.1 9s-102.7 2.6-132.1-9c-19.6-7.8-34.7-22.9-42.6-42.6-11.7-29.5-9-99.5-9-132.1s-2.6-102.7 9-132.1c7.8-19.6 22.9-34.7 42.6-42.6 29.5-11.7 99.5-9 132.1-9s102.7-2.6 132.1 9c19.6 7.8 34.7 22.9 42.6 42.6 11.7 29.5 9 99.5 9 132.1s2.7 102.7-9 132.1z\"/></svg>"), format: "svg", height: 0.9em)) #link("https://www.instagram.com/rina.apt")[rina\.apt]
]

= Informasi Dasar

#resume-pad[
Apoteker klinis dengan pengalaman lebih dari tujuh tahun di rumah sakit dan layanan primer, berfokus pada keselamatan pasien dan optimalisasi terapi obat\.

- Memimpin pelayanan farmasi klinis, rekonsiliasi obat, dan pemantauan terapi obat untuk pasien rawat inap dan rawat jalan\.
- Berpengalaman dalam manajemen stok, pengadaan, pelaporan narkotika dan psikotropika, serta kesiapan akreditasi rumah sakit\.
- Terampil berkomunikasi dengan tim multidisiplin, pasien, dan keluarga untuk meningkatkan kepatuhan dan hasil terapi\.
- Aktif dalam edukasi masyarakat, farmakovigilans, dan pengembangan staf apoteker muda\.
]

= Pendidikan
#resume-pad[
#resume-subheading[Universitas Indonesia][#link("https://www.ui.ac.id")[https\:\/\/www\.ui\.ac\.id]][Magister, Profesi Apoteker, Nilai: 3\.85][2016\-08\-01–2018\-07\-31]
- Menyelesaikan pendidikan profesi apoteker dengan predikat cum laude\.
- Menjalani rotasi klinis di rumah sakit pendidikan dan apotek komunitas\.
- Menyusun kajian penggunaan antibiotik dan rekomendasi perbaikan terapi\.
#strong[Mata Kuliah]: Farmasi Klinis, Farmakoterapi Lanjut, Manajemen Farmasi Rumah Sakit, Farmakovigilans, Etika dan Hukum Kefarmasian, Komunikasi Kesehatan

#resume-subheading[Universitas Indonesia][#link("https://www.ui.ac.id")[https\:\/\/www\.ui\.ac\.id]][Sarjana, Farmasi, Nilai: 3\.78][2012\-08\-01–2016\-07\-31]
- Memperoleh dasar kuat dalam ilmu farmasi, farmakologi, dan analisis obat\.
- Aktif dalam organisasi mahasiswa dan kegiatan penyuluhan kesehatan\.
- Menyelesaikan tugas akhir tentang stabilitas sediaan cair\.
#strong[Mata Kuliah]: Kimia Farmasi, Farmakologi, Teknologi Sediaan Farmasi, Analisis Farmasi, Mikrobiologi Farmasi, Biostatistika
]

= Pengalaman Kerja
#resume-pad[
#resume-subheading[Apoteker Klinis Senior][#link("https://www.rscm.co.id")[https\:\/\/www\.rscm\.co\.id]][Rumah Sakit Umum Pusat Nasional Dr\. Cipto Mangunkusumo][2021\-01\-01–Sekarang]
- Mengelola pelayanan farmasi klinis untuk bangsal penyakit dalam, kardiologi, dan perawatan intensif\.
- Memimpin rekonsiliasi obat saat admisi dan pulang pasien untuk mengurangi kesalahan obat\.
- Melakukan pemantauan terapi obat, telaah resep, dan konseling pasien berisiko tinggi\.
- Berkolaborasi dengan dokter dan perawat dalam program stewardship antimikroba\.
- Menyusun laporan indikator mutu farmasi dan berkontribusi pada survei akreditasi\.
#strong[Kata Kunci]: Farmasi Klinis, Rekonsiliasi Obat, Keselamatan Pasien, Stewardship Antimikroba, Konseling Pasien

#resume-subheading[Apoteker Penanggung Jawab][][Klinik Pratama Sehat Sentosa][2018\-08\-01–2020\-12\-31]
- Bertanggung jawab atas pengelolaan apotek, pengadaan obat, dan kendali stok\.
- Memberikan pelayanan resep, konseling, dan edukasi penggunaan obat kepada pasien\.
- Menyusun pelaporan narkotika, psikotropika, dan obat tertentu secara berkala\.
- Meningkatkan kepatuhan dokumentasi dan efisiensi waktu layanan resep\.
#strong[Kata Kunci]: Manajemen Apotek, Pengadaan Obat, Kendali Stok, Pelayanan Resep, Edukasi Pasien

#resume-subheading[Apoteker Pendamping][][Apotek Kimia Farma][2018\-01\-01–2018\-07\-31]
- Melayani resep dokter dan memberikan informasi obat kepada pasien\.
- Membantu pengelolaan stok serta penataan obat sesuai standar penyimpanan\.
- Mendukung program layanan kesehatan masyarakat di sekitar apotek\.
#strong[Kata Kunci]: Pelayanan Farmasi, Informasi Obat, Penyimpanan Obat
]

= Bahasa
#resume-pad[
#grid(columns: (auto, 1fr), column-gutter: 1em, align: (left, right), [#strong[Indonesia]: Bahasa Ibu / Bilingual], [#strong[Kata Kunci]: Bahasa Ibu])

#grid(columns: (auto, 1fr), column-gutter: 1em, align: (left, right), [#strong[Inggris]: Tingkat Profesional Penuh], [#strong[Kata Kunci]: TOEFL ITP 603, IELTS 7\.0])
]

= Keahlian
#resume-pad[
#grid(columns: (auto, 1fr), column-gutter: 1em, align: (left, right), [#strong[Farmasi Klinis]: Ahli], [#strong[Kata Kunci]: Konseling Obat, Telaah Resep, Rekonsiliasi Obat, Pemantauan Terapi Obat, Stewardship Antimikroba])

#grid(columns: (auto, 1fr), column-gutter: 1em, align: (left, right), [#strong[Manajemen Farmasi]: Mahir], [#strong[Kata Kunci]: Pengadaan Obat, Kendali Stok, Pelaporan Narkotika, Standar Akreditasi, Manajemen Risiko])

#grid(columns: (auto, 1fr), column-gutter: 1em, align: (left, right), [#strong[Sistem Informasi Farmasi]: Mahir], [#strong[Kata Kunci]: SIMRS, E\-Prescribing, Excel, Analisis Data])
]

= Penghargaan
#resume-pad[
#resume-subheading[Apoteker Teladan][][Ikatan Apoteker Indonesia][2023\-08\-01]
Diberikan atas kontribusi dalam peningkatan keselamatan pasien dan program edukasi obat di rumah sakit\.

#resume-subheading[Juara 2 Lomba Poster Farmasi Klinis][][Kongres Nasional Farmasi Klinis][2022\-11\-01]
Poster tentang implementasi rekonsiliasi obat elektronik untuk pasien rawat inap\.
]

= Sertifikat
#resume-pad[
#resume-subheading[Sertifikat Kompetensi Apoteker][#link("https://ktki.kemkes.go.id")[https\:\/\/ktki\.kemkes\.go\.id]][Konsil Tenaga Kesehatan Indonesia][2018\-09\-01]

#resume-subheading[Pelatihan Stewardship Antimikroba][][Kementerian Kesehatan Republik Indonesia][2022\-05\-01]

#resume-subheading[Pelatihan Praktik Kefarmasian yang Baik][][Ikatan Apoteker Indonesia][2020\-03\-01]
]

= Publikasi
#resume-pad[
#resume-subheading[Evaluasi Penggunaan Antibiotik pada Pasien Rawat Inap Penyakit Dalam][#link("https://jfki.farmasi.ac.id")[https\:\/\/jfki\.farmasi\.ac\.id]][Jurnal Farmasi Klinik Indonesia][2022\-11\-01]
- Menganalisis pola penggunaan antibiotik dan kesesuaiannya dengan pedoman terapi\.
- Memberikan rekomendasi untuk meningkatkan kualitas penggunaan antibiotik di rumah sakit\.
]

= Proyek
#resume-pad[
#resume-subheading[Implementasi Rekonsiliasi Obat Elektronik][][Digitalisasi proses rekonsiliasi obat di rumah sakit\.][2022\-02\-01–2022\-11\-30]
- Merancang alur rekonsiliasi obat yang terintegrasi dengan SIMRS\.
- Melatih apoteker dan perawat dalam penggunaan formulir elektronik\.
- Menurunkan kelalaian pencatatan obat dari 12% menjadi 4% dalam sembilan bulan\.
#strong[Kata Kunci]: Rekonsiliasi Obat, SIMRS, Keselamatan Pasien

#resume-subheading[Kampanye Gerakan Masyarakat Cerdas Menggunakan Obat][][Program edukasi obat untuk masyarakat di pusat kesehatan primer\.][2021\-06\-01–2021\-12\-31]
- Menyusun materi edukasi tentang penggunaan antibiotik dan obat bebas\.
- Mengadakan sesi konseling dan pemeriksaan penggunaan obat bersama kader kesehatan\.
- Menjangkau lebih dari 300 peserta dalam enam kegiatan\.
#strong[Kata Kunci]: Edukasi Obat, Kesehatan Masyarakat, Antibiotik
]

= Minat
#resume-pad[
#strong[Kesehatan Masyarakat]: Edukasi Obat, Farmakovigilans

#strong[Literasi]: Menulis, Membaca, Fotografi
]

= Kegiatan Sukarela
#resume-pad[
#resume-subheading[Relawan Edukasi Obat][][Ikatan Apoteker Indonesia Cabang Jakarta][2019\-01\-01–Sekarang]
- Memberikan penyuluhan tentang penggunaan obat rasional di komunitas\.
- Membantu kegiatan pemeriksaan kesehatan dan konseling obat gratis\.
- Mendukung kampanye vaksinasi dan informasi kesehatan publik\.

#resume-subheading[Fasilitator Kesehatan][#link("https://www.yapkesmas.or.id")[https\:\/\/www\.yapkesmas\.or\.id]][Yayasan Peduli Kesehatan Masyarakat][2017\-01\-01–2018\-12\-31]
- Memfasilitasi diskusi kelompok tentang kepatuhan minum obat\.
- Menyusun leaflet edukasi sederhana untuk pasien hipertensi dan diabetes\.
]