# Keterangan Insight Data Warehouse SIREKA

Pengguna ketiga data warehouse: Kepala HR.

## DW 1 – Analisis Jumlah Lamaran

**Pertanyaan:** Divisi mana yang menerima lamaran terbanyak dan paling sedikit, dilihat dari jenjang pendidikan pelamar dan kuartal?

**Kubus:** X = jenjang pendidikan (DIM_PELAMAR), Y = kuartal (DIM_TIME), Z = divisi (DIM_DIVISI). Isi = jumlah_lamaran.

**Insight:** DW 1 menunjukkan peta minat pelamar terhadap setiap divisi beserta latar belakang pendidikannya. Berdasarkan Tabel 5, Software Engineering paling diminati (68 lamaran), sedangkan Cloud Infrastructure & DevOps paling sepi (29 lamaran). Pelamar S1 mendominasi (104 dari 141 lamaran), pelamar S2 paling banyak melamar ke Data Science & AI, dan jumlah lamaran naik dari 64 pada Q1 menjadi 77 pada Q2.

**Keputusan yang didukung:** HR dapat memperbanyak promosi lowongan untuk divisi yang sepi peminat dan menyesuaikan target promosi dengan jenjang pendidikan yang paling banyak melamar. Untuk divisi yang ramai, HR dapat memperketat syarat atau menambah kuota penerimaan.

## DW 2 – Talent Pool dan Kecocokan Skill

**Pertanyaan:** Kandidat Talent Pool mana yang paling cocok untuk setiap lowongan yang sedang dibuka, berdasarkan kesesuaian skill?

**Kubus:** X = lowongan (DIM_JOB), Y = kandidat (DIM_PELAMAR), Z = kuartal masuk Talent Pool (DIM_TIME). Isi = persen_kecocokan.

**Insight:** DW 2 membandingkan skill milik kandidat (DIM_PELAMAR.skill_dimiliki) dengan skill yang dibutuhkan lowongan (DIM_JOB.skill). Hasilnya adalah persentase kecocokan setiap kandidat terhadap setiap lowongan. Berdasarkan Tabel 10, Sari cocok 100% untuk Internship Web Developer dan Bima cocok 100% untuk Data Analyst, sehingga keduanya dapat langsung dipertimbangkan untuk posisi tersebut.

**Keputusan yang didukung:** Saat ada lowongan yang perlu diisi, HR dapat langsung memilih kandidat dari Talent Pool yang kecocokannya tinggi tanpa membuka rekrutmen baru. Cara ini menghemat waktu dan biaya rekrutmen.

## DW 3 – Penyelesaian Complaint per Divisi

**Pertanyaan:** Berapa complaint yang sudah dan belum di-solve di setiap divisi, dan complaint tersebut tentang apa?

**Kubus:** X = kategori complaint (DIM_COMPLAINT), Y = kuartal (DIM_TIME), Z = divisi (DIM_DIVISI). Isi = total_solved dan total_not_solved.

**Insight:** DW 3 menunjukkan seberapa baik HR menangani complaint pelamar di setiap divisi. Berdasarkan Tabel 15, dari 35 complaint, 24 sudah di-solve (69%) dan 11 belum. Kategori Interview Schedule paling banyak dikeluhkan (16 complaint). Setiap complaint juga dapat ditelusuri ke identitas pelamarnya (nik_pelamar dan nama_pelamar) melalui DIM_COMPLAINT.

**Keputusan yang didukung:** HR dapat memprioritaskan divisi yang persentase penyelesaian complaint-nya rendah, misalnya dengan menambah staf penanggap. HR juga dapat memperbaiki proses yang paling sering dikeluhkan, misalnya penjadwalan interview.

## Ringkasan

| DW | Fakta | Dimensi | Sumbu X / Y / Z | Insight utama |
|---|---|---|---|---|
| DW 1 | FACT_LAMARAN | TIME, DIVISI, PELAMAR | Jenjang pendidikan / Kuartal / Divisi | Divisi mana yang paling dan paling sedikit diminati |
| DW 2 | FACT_TALENT_POOL | TIME, PELAMAR, JOB | Lowongan / Kandidat / Kuartal | Kandidat Talent Pool mana yang cocok untuk lowongan mana |
| DW 3 | FACT_COMPLAINT | TIME, DIVISI, COMPLAINT | Kategori / Kuartal / Divisi | Divisi mana yang paling banyak complaint belum di-solve |

Dimensi yang dipakai bersama (conformed): DIM_TIME (DW 1, 2, 3), DIM_DIVISI (DW 1, 3), dan DIM_PELAMAR (DW 1, 2).
