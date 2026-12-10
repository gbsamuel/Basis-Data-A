# Dokumentasi Proyek SIREKA (Kelompok A)

Dokumen ini merangkum semua yang sudah dikerjakan di proyek SIREKA, dari tahap UTS (aplikasi web dan basis data operasional) sampai tahap UAS (data warehouse, ETL, dan dashboard OLAP). Tujuannya supaya siapa pun di tim, atau Claude, bisa langsung paham kondisi proyek tanpa perlu dijelaskan dari awal.

Terakhir diperbarui: 9 Desember 2026, di branch `db-14-tabel`.

---

## Daftar Isi

1. [Gambaran Singkat](#1-gambaran-singkat)
2. [Status Repo dan Branch (Baca Dulu)](#2-status-repo-dan-branch-baca-dulu)
3. [Struktur Folder](#3-struktur-folder)
4. [Cara Menjalankan](#4-cara-menjalankan)
5. [Basis Data Operasional `sireka_db` (14 Tabel)](#5-basis-data-operasional-sireka_db-14-tabel)
6. [Data Warehouse `sireka_dw`](#6-data-warehouse-sireka_dw)
7. [ETL dengan Pentaho](#7-etl-dengan-pentaho)
8. [Dashboard Analisis OLAP](#8-dashboard-analisis-olap)
9. [Data Dummy 2025 sampai 2026](#9-data-dummy-2025-sampai-2026)
10. [Riwayat Pengerjaan](#10-riwayat-pengerjaan)
11. [Pembagian Tugas UAS](#11-pembagian-tugas-uas)
12. [Masalah yang Diketahui dan Pekerjaan Berikutnya](#12-masalah-yang-diketahui-dan-pekerjaan-berikutnya)
13. [Cara Memakai Dokumen Ini dengan Claude](#13-cara-memakai-dokumen-ini-dengan-claude)

---

## 1. Gambaran Singkat

**SIREKA** (Sistem Informasi Rekrutmen dan Kandidat) adalah aplikasi web rekrutmen untuk perusahaan fiktif PT Solusi Teknologi Nusantara. Pelamar bisa mendaftar, melamar lowongan, melihat skor kecocokan skill, memantau status lamaran, dan mengirim keluhan. HR mengelola lowongan, kandidat, jadwal interview, Letter of Acceptance (LoA), dan talent pool. Admin mengelola akun, divisi, dan keluhan.

| Bagian | Teknologi |
|---|---|
| Aplikasi web utama | PHP native + PDO, Bootstrap 5, Bootstrap Icons, Chart.js (folder utama) |
| Versi Laravel | `SIREKA-Laravel/` (port dari aplikasi PHP native, kueri SQL yang sama) |
| Basis data operasional | MySQL / MariaDB (XAMPP), database `sireka_db`, 14 tabel |
| Data warehouse | MySQL / MariaDB, database `sireka_dw` |
| ETL | Pentaho Data Integration (Spoon/Kitchen) 9.4 |
| Analisis OLAP | Halaman `admin/olap_dashboard.php` (kueri SQL fakta + dimensi) |
| Deploy (pernah dicoba) | Vercel, Railway (FrankenPHP), database TiDB Cloud |

---

## 2. Status Repo dan Branch (Baca Dulu)

Repo GitHub: <https://github.com/gbsamuel/Basis-Data-A>

| Branch | Isi |
|---|---|
| `main` | Versi tim per awal Desember 2026: database 17 tabel dengan `pelamar` dan `staff`, role `user`/`hr`/`admin`, dan versi Laravel. |
| `db-14-tabel` | **Branch terbaru.** Dibuat dari `main`, lalu: database disederhanakan jadi 14 tabel, ditambah dashboard OLAP, ETL, data dummy 2025 sampai 2026, laporan, dan dokumentasi ini. |
| `olap-dashboard` | Versi lama pekerjaan OLAP di atas struktur database lama (sebelum ada `pelamar`/`staff`). Sudah digantikan oleh `db-14-tabel`, simpan saja sebagai arsip. |

Cara mengambil branch terbaru:

```bash
git fetch origin
git switch db-14-tabel
```

Atau kalau belum punya repo-nya:

```bash
git clone -b db-14-tabel https://github.com/gbsamuel/Basis-Data-A.git
```

`db-14-tabel` belum digabung ke `main`. Karena dibuat dari `main` terbaru, penggabungannya lewat pull request seharusnya tidak bentrok, selama `main` belum berubah lagi.

---

## 3. Struktur Folder

```
Project Basis Data/
├── index.php, jobs.php, job_detail.php, about.php, helpdesk.php   Halaman publik
├── auth/                  Login, register, logout
├── user/                  Halaman pelamar (dashboard, lamar, tracking, keluhan, LoA, profil)
├── admin/                 Halaman HR dan admin
│   └── olap_dashboard.php     Halaman Analisis OLAP
├── includes/              Header, footer, sidebar admin dan pelamar
├── config/
│   ├── database.php           Koneksi (getDB ke sireka_db, getDWDB ke sireka_dw) dan fungsi bantu
│   └── app.php                Profil perusahaan dan pengaturan aplikasi (pengganti tabel company dan system_settings)
├── database.sql           Skema + data contoh sireka_db (14 tabel)
├── SIREKA-Laravel/        Versi Laravel (konfigurasi perusahaan di config/sireka.php)
│
├── UAS/                   File kerja data warehouse
│   ├── 01_ddl_dim.sql         Membuat database sireka_dw + 5 tabel dimensi
│   ├── 02_ddl_fact.sql        Membuat 3 tabel fakta
│   ├── 04_verifikasi_fact.sql Kueri pengecekan hasil ETL dan kubus OLAP
│   ├── 05_seed_dummy_olap.sql Data dummy 2025 sampai 2026 untuk sireka_db
│   ├── ETL_DIM_*.ktr          Transformasi Pentaho untuk 5 dimensi
│   ├── ETL_FACT_*.ktr         Transformasi Pentaho untuk 3 fakta
│   ├── SIREKA_DW_Main.kjb     Job utama yang menjalankan semua transformasi
│   ├── Star_Schema_*.jpeg     Gambar star schema dan fact constellation dari tim
│   └── (T1-T4_*.ktr, 01_ddl_dw2.sql, 03_verifikasi_dw2.sql, DW2_Talent_Pool_Main.kjb,
│        ETL_FACT_SIREKA.kjb, sireka_dw.sql)   file lama, sudah tidak dipakai
│
├── SIREKA_DW_FINAL/       Paket siap pakai untuk tim (lihat README.txt di dalamnya)
│   ├── 00_database_sireka_db.sql   Salinan database.sql (14 tabel)
│   ├── 01..05 *.sql, ETL_*.ktr, SIREKA_DW_Main.kjb
│   └── sireka_dw_dump.sql          Dump sireka_dw hasil ETL (struktur + data)
├── SIREKA_DW_FINAL.zip
│
├── Gambar_Final_DW/, olap_dw2/, olap_dw3/, star_schema_*.html, tabel*.html, *.png
│                          Gambar star schema, tabel multidimensi, dan contoh operasi OLAP untuk laporan
├── Laporan_Basis_Data_SIREKA.docx/.html, SIREKA_Laporan_Basis_Data.docx   Laporan
├── api/, vercel.json      Konfigurasi deploy Vercel
└── Procfile, nixpacks.toml, Caddyfile   Konfigurasi deploy Railway
```

---

## 4. Cara Menjalankan

### 4.1 Yang perlu diinstal

- **XAMPP** (MySQL/MariaDB + PHP 8). Instal di `C:\xampp`, jangan di `C:\Program Files`, supaya tidak bermasalah dengan izin Windows (UAC).
- **Pentaho Data Integration 9.4** dan **Java 11**, hanya kalau mau menjalankan ETL sendiri.
- **Composer**, hanya untuk versi Laravel.

### 4.2 Siapkan basis data

1. Nyalakan **MySQL** dari XAMPP Control Panel.
2. Import `database.sql` (membuat `sireka_db` dengan 14 tabel dan data contoh).
3. Import `UAS/05_seed_dummy_olap.sql` (menambah data dummy 2025 sampai 2026). Aman dijalankan berulang kali.
4. Siapkan `sireka_dw`, pilih salah satu:
   - **Cepat:** buat database `sireka_dw`, lalu import `SIREKA_DW_FINAL/sireka_dw_dump.sql`.
   - **Lengkap:** jalankan `UAS/01_ddl_dim.sql`, `UAS/02_ddl_fact.sql`, lalu `UAS/SIREKA_DW_Main.kjb` di Spoon (bagian 7).

### 4.3 Jalankan aplikasi PHP native

Dari folder proyek:

```bash
php -S localhost:8000
```

Lalu buka <http://localhost:8000>. Bisa juga lewat Apache XAMPP dengan menaruh folder proyek di `C:\xampp\htdocs\sireka`.

Koneksi diatur di `config/database.php`. Default-nya XAMPP lokal (`localhost`, user `root`, tanpa password, database `sireka_db`). Nama database bisa diganti lewat environment variable `DB_NAME`, dan nama data warehouse lewat `DW_NAME`. Koneksi SSL hanya dipakai kalau host-nya TiDB Cloud.

### 4.4 Jalankan versi Laravel

```bash
cd SIREKA-Laravel
composer install
copy .env.example .env
php artisan key:generate
php artisan serve
```

Pastikan `DB_DATABASE=sireka_db` di `.env`.

### 4.5 Akun untuk login

| Peran | Email | Password |
|---|---|---|
| Admin | `admin@gmail.com` | `cobain` |
| Kepala HR | `admin@sireka.com` | `admin123` |
| HR | `HR@gmail.com` | `cobain` |
| Pelamar contoh | misalnya `budi.santoso@gmail.com` | `user123` |
| Pelamar dummy | misalnya `rina.marlina@dummy.sireka.id` | `user123` |

Password ini tercatat di komentar `database.sql` (sekitar baris 327).

### 4.6 Buka dashboard OLAP

Login sebagai admin atau HR, lalu pilih menu **Analisis OLAP** di sidebar (`/admin/olap_dashboard.php`).

---

## 5. Basis Data Operasional `sireka_db` (14 Tabel)

### 5.1 Daftar tabel

| No | Tabel | Isi |
|---|---|---|
| 1 | `user_all` | Semua akun yang bisa login: `nik` (CHAR 16, PK), nama, email, password, telepon, `role` (`user`, `hr`, `admin`) |
| 2 | `pelamar` | Data khusus pelamar: tanggal lahir, `jenjang_pendidikan` (SMA/SMK, D3, S1, S2, S3), jurusan, institusi, status pendidikan, tahun lulus, alamat |
| 3 | `staff` | Data khusus HR dan admin: jabatan, `is_kepala_hr` |
| 4 | `division` | Divisi IT perusahaan |
| 5 | `job` | Lowongan: divisi, `pic_nik` (HR penanggung jawab), `job_type` (Kerja, Magang, Management Trainee, PKL), durasi, syarat, `min_pendidikan`, gaji, `sistem_kerja`, deadline, `status` |
| 6 | `skill` | Katalog skill (18 skill) |
| 7 | `user_skill` | Skill yang dimiliki pelamar |
| 8 | `job_skill` | Skill yang dibutuhkan lowongan, `is_required` untuk skill wajib |
| 9 | `application` | Lamaran: pelamar, lowongan, CV, `match_score`, `applied_at`, `current_status`. Satu pelamar hanya boleh melamar satu kali per lowongan (`UNIQUE (nik, id_job)`). |
| 10 | `candidate_stage_history` | Riwayat tahap seleksi per lamaran |
| 11 | `interview` | Jadwal dan hasil wawancara (`interviewer_nik` = akun HR) |
| 12 | `talent_pool` | Kandidat yang disimpan untuk lowongan berikutnya, satu baris per orang, `added_by`, `added_at` |
| 13 | `loa` | Letter of Acceptance |
| 14 | `complaint` | Keluhan pelamar: `subject`, `category`, `description`, `status` (`Submitted`, `In Review`, `Resolved`, `Closed`), `admin_response`, `responded_by`, `created_at`, `resolved_at` |

Status lamaran: `Applied`, `HR Review`, `Document Screening`, `Interview Scheduling`, `Interview`, `Final Decision`, `Accepted`, `Rejected`.

Skor kecocokan:

```
match score = (jumlah skill wajib lowongan yang dimiliki pelamar / jumlah skill wajib lowongan) x 100%
```

### 5.2 Penyederhanaan dari 17 menjadi 14 tabel

Tiga tabel dari `main` dihapus:

| Tabel | Penggantinya |
|---|---|
| `company` | Profil perusahaan di `config/app.php` (PHP native) dan `config/sireka.php` (Laravel), dibaca lewat `getCompanyProfile()`. Kolom `division.id_company` ikut dihapus. |
| `system_settings` | Pengaturan aplikasi (nomor WhatsApp helpdesk, email, nama platform, pejabat pengesah LoA) di file konfigurasi yang sama, dibaca lewat `getSetting()`. Halaman Pengaturan Sistem sekarang hanya menampilkan isi konfigurasi. |
| `feedback` | Fitur ulasan dan rating dihapus dari kedua aplikasi. |

`pelamar` dan `staff` tetap dipisah supaya foreign key tetap menjaga peran (misalnya hanya pelamar yang bisa melamar, hanya staf yang bisa mewawancarai).

### 5.3 Divisi

| id | Divisi |
|---|---|
| 1 | Software Engineering |
| 2 | Data Science & AI |
| 3 | Cloud Infrastructure & DevOps |
| 4 | Cybersecurity & Compliance |
| 5 | Product Management & UI/UX |
| 6 | Quality Assurance & Testing |
| 7 | Tech Talent & People Operations |

### 5.4 Isi data saat ini (setelah data dummy)

| Tabel | Jumlah baris |
|---|---|
| `user_all` | 114 (109 pelamar, 4 HR, 1 admin) |
| `pelamar` | 109 |
| `job` | 31 (30 Open, 1 Closed) |
| `application` | 334 (2025: 150, 2026: 184) |
| `talent_pool` | 22 |
| `complaint` | 72 (56 selesai, 16 belum selesai) |

---

## 6. Data Warehouse `sireka_dw`

### 6.1 Desain

Data warehouse memakai **fact constellation**: tiga tabel fakta yang memakai dimensi bersama.

| Dimensi | Dipakai oleh |
|---|---|
| `DIM_TIME` | `FACT_LAMARAN`, `FACT_TALENT_POOL`, `FACT_COMPLAINT` |
| `DIM_JOB` | `FACT_LAMARAN`, `FACT_TALENT_POOL` |
| `DIM_DIVISI` | `FACT_LAMARAN`, `FACT_COMPLAINT` |
| `DIM_PELAMAR` | `FACT_TALENT_POOL` |
| `DIM_COMPLAINT` | `FACT_COMPLAINT` |

| Analisis | Pertanyaan bisnis | Tabel fakta | Sumbu X | Sumbu Y | Sumbu Z | Ukuran |
|---|---|---|---|---|---|---|
| Tren Lamaran (DW 1) | Divisi dan tipe program mana yang paling banyak dilamar, dan berapa yang diterima, per kuartal dan per tahun? | `FACT_LAMARAN` | Tipe program (`DIM_JOB`) | Kuartal (`DIM_TIME`) | Divisi (`DIM_DIVISI`) | `SUM(jumlah_lamaran)`, `SUM(jumlah_diterima)` |
| Talent Pool (DW 2) | Kandidat talent pool mana yang paling cocok untuk tiap lowongan yang dibuka? | `FACT_TALENT_POOL` | Lowongan (`DIM_JOB`) | Kandidat (`DIM_PELAMAR`) | Kuartal masuk talent pool (`DIM_TIME`) | `jumlah_skill_cocok`, `persen_kecocokan` |
| Keluhan (DW 3) | Keluhan apa yang paling sering muncul, dari divisi mana, dan berapa yang sudah selesai? | `FACT_COMPLAINT` | Kategori (`DIM_COMPLAINT`) | Kuartal (`DIM_TIME`) | Divisi (`DIM_DIVISI`) | `SUM(total_solved)`, `SUM(total_not_solved)` |

### 6.2 Tabel dimensi (`UAS/01_ddl_dim.sql`)

Database dibuat dengan `utf8mb4_unicode_ci`, sama dengan `sireka_db`. Collation harus sama, kalau tidak ETL gagal dengan error *Illegal mix of collations*.

| Tabel | Kolom | Keterangan |
|---|---|---|
| `DIM_TIME` | `sk_time` (PK), `tanggal` (unik), `kuartal` (`Q1` sampai `Q4`), `tahun` | Gabungan tanggal dari `application.applied_at`, `talent_pool.added_at`, dan `complaint.created_at` |
| `DIM_DIVISI` | `sk_divisi`, `id_division` (boleh NULL), `nama_divisi` (unik) | 7 divisi + 1 baris **"Belum ditentukan"** untuk keluhan yang tidak bisa dikaitkan ke divisi |
| `DIM_JOB` | `sk_job`, `id_job` (unik), `nama_job`, `tipe_program`, `nama_divisi`, `skill` | `skill` berisi skill wajib lowongan, digabung dengan koma |
| `DIM_PELAMAR` | `sk_pelamar`, `nik` (unik), `nama`, `skill_dimiliki` | Hanya pelamar yang ada di talent pool |
| `DIM_COMPLAINT` | `sk_complaint`, `id_complaint` (unik), `nik_pelamar`, `nama_pelamar`, `kategori`, `status_penyelesaian` | `Resolved`/`Closed` jadi **Solved**, `Submitted`/`In Review` jadi **Not Solved** |

`sk_` artinya *surrogate key*, kunci buatan data warehouse yang terpisah dari ID di `sireka_db`.

### 6.3 Tabel fakta (`UAS/02_ddl_fact.sql`)

| Tabel | Grain (1 baris =) | Kolom | Primary key |
|---|---|---|---|
| `FACT_LAMARAN` | lamaran per tanggal melamar per lowongan | `sk_time`, `sk_job`, `sk_divisi`, `jumlah_lamaran`, `jumlah_diterima` | (`sk_time`, `sk_job`) |
| `FACT_TALENT_POOL` | 1 kandidat talent pool x 1 lowongan Kerja yang Open | `sk_pelamar`, `sk_job`, `sk_time`, `jumlah_skill_cocok`, `persen_kecocokan` | (`sk_pelamar`, `sk_job`) |
| `FACT_COMPLAINT` | 1 keluhan | `sk_complaint`, `sk_time`, `sk_divisi`, `total_solved` (0/1), `total_not_solved` (0/1) | (`sk_complaint`) |

`jumlah_diterima` adalah jumlah lamaran berstatus `Accepted` pada baris itu. Kolom ini ditambahkan supaya dashboard bisa membandingkan lamaran masuk dengan yang diterima.

### 6.4 Jumlah baris saat ini (hasil ETL terakhir)

| Tabel | Baris |
|---|---|
| `DIM_TIME` | 314 |
| `DIM_DIVISI` | 8 |
| `DIM_JOB` | 31 |
| `DIM_PELAMAR` | 22 |
| `DIM_COMPLAINT` | 72 |
| `FACT_LAMARAN` | 333 (`SUM(jumlah_lamaran)` = 334, `SUM(jumlah_diterima)` = 44) |
| `FACT_TALENT_POOL` | 198 (22 kandidat x 9 lowongan Kerja yang Open) |
| `FACT_COMPLAINT` | 72 (56 selesai, 16 belum selesai) |

Per tahun: 2025 ada 150 lamaran dengan 18 diterima, 2026 ada 184 lamaran dengan 26 diterima. Keluhan: 2025 ada 31 (3 belum selesai), 2026 ada 41 (13 belum selesai).

Kueri V3 (setiap keluhan punya tepat satu status) dan V4 (persen kecocokan antara 0 dan 100) di `04_verifikasi_fact.sql` harus menghasilkan **0 baris**.

---

## 7. ETL dengan Pentaho

### 7.1 Urutan job `SIREKA_DW_Main.kjb`

```
Start
 -> Kosongkan Tabel Fakta    (DELETE dari ketiga tabel fakta)
 -> ETL_DIM_TIME -> ETL_DIM_DIVISI -> ETL_DIM_JOB -> ETL_DIM_PELAMAR -> ETL_DIM_COMPLAINT
 -> ETL_FACT_LAMARAN -> ETL_FACT_TALENT_POOL -> ETL_FACT_COMPLAINT
```

Setiap transformasi mengosongkan tabel tujuannya dulu, jadi job bisa dijalankan berulang kali tanpa data dobel. Langkah **Kosongkan Tabel Fakta** wajib ada di awal: tanpa langkah ini, run kedua gagal karena tabel dimensi tidak bisa dikosongkan selama tabel fakta masih merujuk ke sana.

| Nama koneksi | Database |
|---|---|
| `SIREKA_OLTP` | `sireka_db` (sumber) |
| `SIREKA_DW` | `sireka_dw` (tujuan) |

Menjalankan dari command line (opsional), dari folder `data-integration`:

```bat
Kitchen.bat "/file:C:\path\ke\UAS\SIREKA_DW_Main.kjb" /level:Basic
```

Jalankan dari `cmd` atau PowerShell. Dari Git Bash, argumen yang diawali `/` diubah jadi path Windows sehingga Kitchen hanya menampilkan menu bantuan.

### 7.2 Logika tiap transformasi

| File | Sumber dan logika |
|---|---|
| `ETL_DIM_TIME.ktr` | `UNION` tanggal dari `application.applied_at`, `talent_pool.added_at`, `complaint.created_at`; `kuartal = CONCAT('Q', QUARTER(tanggal))` dan `tahun` |
| `ETL_DIM_DIVISI.ktr` | Semua baris `division`, ditambah baris `NULL, 'Belum ditentukan'` |
| `ETL_DIM_JOB.ktr` | `job JOIN division`, plus `GROUP_CONCAT` skill wajib |
| `ETL_DIM_PELAMAR.ktr` | Pelamar di `talent_pool` (nama dari `user_all`), plus `GROUP_CONCAT` skill dari `user_skill` |
| `ETL_DIM_COMPLAINT.ktr` | `complaint JOIN user_all`, status diubah jadi Solved / Not Solved |
| `ETL_FACT_LAMARAN.ktr` | Per tanggal per lowongan: `COUNT(*)` sebagai `jumlah_lamaran` dan `SUM(current_status = 'Accepted')` sebagai `jumlah_diterima`, lalu cari `sk_time`, `sk_job`, `sk_divisi` |
| `ETL_FACT_TALENT_POOL.ktr` | Setiap kandidat talent pool dipasangkan dengan setiap lowongan tipe Kerja yang Open dan punya skill wajib. `persen_kecocokan = ROUND(cocok x 100 / jumlah skill wajib, 2)`. `sk_time` dari tanggal kandidat masuk talent pool. |
| `ETL_FACT_COMPLAINT.ktr` | Satu baris per keluhan. Divisi diambil dari **lamaran terakhir pelamar sebelum keluhan dibuat**, atau "Belum ditentukan" kalau belum pernah melamar. |

---

## 8. Dashboard Analisis OLAP

File: `admin/olap_dashboard.php`. Bisa dibuka oleh role `admin` dan `hr`, lewat menu **Analisis OLAP** di sidebar.

### 8.1 Cara kerja

- **Tidak memakai Mondrian.** Kueri SQL langsung (JOIN fakta ke dimensi + `GROUP BY`) sudah cukup untuk slice, dice, roll-up, drill-down, dan pivot, dan lebih mudah dipasang di aplikasi PHP.
- **Dua koneksi:** `getDB()` ke `sireka_db` dan `getDWDB()` ke `sireka_dw`. Kalau `sireka_dw` belum ada, halaman menampilkan pesan untuk menjalankan ETL dulu.
- **Keamanan:** semua kueri memakai prepared statement, dan setiap nilai filter dicocokkan dulu dengan isi tabel dimensi sebelum dipakai.

### 8.2 Filter (slice dan dice)

Di bagian atas ada filter **Tahun**, **Kuartal**, **Divisi**, dan **Tipe program**. Filter ini berlaku di semua tab, dan tab yang sedang dibuka tetap tersimpan saat filter diganti. Pengecualian:
- Grafik **perbandingan tahunan** selalu menampilkan semua tahun.
- Filter tipe program tidak berlaku untuk keluhan, karena keluhan tidak terikat ke satu lowongan.
- Talent pool khusus lowongan tipe **Kerja**, jadi filter tipe program tidak berlaku di tab Talent Pool dan kolom talent pool di tab Rekomendasi.

Setiap pie chart, grafik, dan tabel punya **label cakupan** di bawah judulnya (misalnya "Semua tahun", "Tahun 2025", atau "Q1 2025", lalu divisi dan tipe program), supaya jelas data yang ditampilkan itu untuk periode apa. Label ikut berubah mengikuti filter. Grafik perbandingan tahunan selalu berlabel "Semua tahun", dan label tipe program tidak muncul di tab Keluhan karena filter itu tidak berlaku untuk keluhan.

Setiap tab dibuka dengan **pie chart (donut)** untuk melihat proporsi: persen tertulis di tiap potongan, total di tengah, dan keterangan di samping berisi jumlah serta persennya.

### 8.3 Isi tiap tab

1. **Tren Lamaran**
   - Pie chart lamaran diterima dan tidak diterima, serta pie chart lamaran per tipe program.
   - Grafik garis jumlah lamaran per kuartal, satu garis per divisi.
   - Grafik perbandingan tahunan jumlah lamaran per kuartal (2025 dan 2026).
   - Grafik dan tabel per divisi: lamaran per tahun, jumlah diterima, dan tingkat diterima.
   - Tabel rincian divisi x tipe program x kuartal, dengan baris Jumlah per divisi (roll-up).
2. **Talent Pool** (alurnya: ditolak, disimpan di talent pool, dicarikan posisi lain)
   - **Aturan:** talent pool hanya berisi pelamar lowongan tipe Kerja yang ditolak setelah interview pertama: kuotanya penuh padahal orangnya bagus, atau belum cocok di posisi itu tetapi berpotensi di divisi lain. Di web, kotak "Masukkan ke Talent Pool" hanya muncul untuk lamaran seperti itu.
   - Pie chart pelamar kerja yang ditolak: berapa yang masuk talent pool dan berapa yang tidak.
   - Pie chart kandidat menurut kecocokan terbaiknya (100%, 50 sampai 99%, di bawah 50%), khusus untuk lowongan tipe Kerja.
   - Tabel kandidat talent pool dan potensinya: dulu ditolak di lowongan mana, berpotensi ke mana (sampai 3 lowongan kerja dengan kecocokan minimal 50%), dan persennya.
   - Heatmap persen kecocokan setiap kandidat dengan semua lowongan kerja (dice).
   - Semua tabel di tab ini ditampilkan 10 baris per halaman.
3. **Keluhan Pelamar**
   - Pie chart status keluhan (selesai dan belum) dan pie chart keluhan per kategori, lengkap dengan persen dan jumlahnya. Klik potongan pie status untuk membuka daftar keluhannya (drill-down).
   - Tabel keluhan per divisi dan kategori (pivot).
   - **Rangkuman isi keluhan:** pie chart 5 topik keluhan teratas (dikelompokkan dari kata kunci, misalnya jadwal interview atau upload berkas) beserta contohnya.
   - Daftar keluhan, yang belum selesai di atas, dengan filter Semua / Belum selesai / Selesai dan 10 baris per halaman. Tombol **Lihat** membuka isi keluhan, tanggapan HR, dan status terbaru langsung dari tabel `complaint` (drill-through).
4. **Rekomendasi Bukaan**
   - Tabel per divisi: lamaran, diterima, tingkat diterima, perubahan jumlah lamaran dari tahun lalu, jumlah kandidat talent pool yang cocok, keluhan yang belum selesai, dan **saran** untuk bukaan berikutnya.
   - Saran dibuat otomatis dari aturan sederhana: peminat naik banyak (tambah kuota), peminat turun atau sedikit (perluas promosi), banyak pelamar tapi sedikit yang diterima (perjelas syarat skill), ada kandidat talent pool yang cocok (hubungi dulu), dan ada keluhan terbuka (selesaikan dulu).

---

## 9. Data Dummy 2025 sampai 2026

File: `UAS/05_seed_dummy_olap.sql` (salinannya juga di `SIREKA_DW_FINAL/`). Dijalankan ke `sireka_db` setelah `database.sql`, lalu ETL dijalankan ulang.

**Aturan utama: tidak ada kombinasi yang kosong.** Setiap kombinasi tahun (2025, 2026), kuartal (Q1 sampai Q4), divisi (7), dan tipe program (Kerja, Magang, Management Trainee, PKL) berisi data di ketiga DW. Hasil pengecekan setelah ETL:

| DW | Kombinasi yang dicek | Terisi |
|---|---|---|
| Tren Lamaran | tahun x kuartal x divisi x tipe program | 224 dari 224 |
| Talent Pool (khusus tipe Kerja) | tahun x kuartal x divisi | 56 dari 56 |
| Keluhan | tahun x kuartal x divisi | 56 dari 56 |

Selain itu seluruh 224 kombinasi filter di dashboard sudah dicoba dan tidak ada bagian halaman yang kosong.

Isinya:

- **18 lowongan baru** supaya setiap divisi punya lowongan di keempat tipe program (sebelumnya banyak divisi tidak punya Magang, Management Trainee, atau PKL), lengkap dengan skill wajibnya.
- **96 pelamar dummy** (email `@dummy.sireka.id`, password `user123`): 24 siswa SMK untuk lowongan PKL, sisanya D3, S1, dan S2 dengan latar belakang dan skill sesuai bidang. Pelamar dicocokkan dengan tipe program (misalnya PKL hanya untuk siswa SMK, Management Trainee untuk S1 dan S2).
- **326 lamaran** (ditambah 8 dari data contoh): minimal satu per kombinasi, dengan jumlah yang lebih banyak di divisi populer dan di 2026. Status disesuaikan dengan tanggal: lamaran lama sudah Diterima atau Ditolak, lamaran terbaru masih diproses. Satu pelamar hanya diterima sekali.
- **22 kandidat talent pool**, 1 sampai 3 orang di setiap kuartal, semuanya pelamar lowongan Kerja yang ditolak setelah interview.
- **70 keluhan** dengan 6 kategori, minimal satu di setiap kuartal untuk setiap divisi. Divisi keluhan mengikuti lamaran terakhir pelamar sebelum keluhan dibuat, sama dengan aturan di ETL. Setiap tahun ada keluhan yang sudah selesai dan yang belum.

File ini dibuat oleh skrip pembangkit dengan seed acak tetap, jadi isinya selalu sama. Bagian awal file menghapus data dummy lama, jadi aman dijalankan berulang kali.

---

## 10. Riwayat Pengerjaan

### Tahap UTS: aplikasi dan basis data operasional (September 2026)

| Tanggal | Pekerjaan |
|---|---|
| 15 sampai 16 Sep 2026 | Commit awal aplikasi SIREKA beserta `database.sql` |
| 16 Sep 2026 | Percobaan deploy ke Vercel, koneksi ke TiDB Cloud dengan SSL, dan percobaan deploy ke Railway (FrankenPHP) |

### Perubahan tim di `main` (awal Desember 2026)

Redesign database (tabel `pelamar` dan `staff`, role `hr`, `nik` CHAR(16), tipe PKL), pembaruan fitur rekrutmen, halaman profil, dan versi Laravel.

### Tahap UAS: data warehouse dan OLAP (November sampai Desember 2026)

1. **Desain data warehouse** DW 1 (lamaran), DW 2 (talent pool), DW 3 (keluhan), direvisi berdasarkan masukan dosen: kubus benar-benar tiga dimensi, dimensi bersama, grain yang jelas.
2. **Gambar laporan:** star schema, tabel multidimensi, dan contoh operasi OLAP.
3. **ETL Pentaho:** 5 dimensi, 3 fakta, dan job utama. Perbaikan penting: `DIM_TIME` dari tiga sumber, skill wajib di `DIM_JOB`, baris "Belum ditentukan", collation disamakan, dan langkah "Kosongkan Tabel Fakta".
4. **Dashboard OLAP** di aplikasi PHP native, dirapikan beberapa kali berdasarkan masukan.
5. **Penyederhanaan database jadi 14 tabel** (branch `db-14-tabel`): `company`, `feedback`, dan `system_settings` dihapus dari kedua aplikasi. Sekaligus diperbaiki bug koneksi yang selalu memaksa SSL sehingga aplikasi tidak bisa terhubung ke XAMPP lokal.
6. **Pindah ke struktur 14 tabel:** dashboard dan ETL dibawa ke `db-14-tabel`, data dummy ditulis ulang untuk 2025 sampai 2026, dan `FACT_LAMARAN` ditambah `jumlah_diterima`.
7. **Pembaruan dashboard:** filter tahun/kuartal/divisi/tipe, perbandingan lamaran dan diterima, perbandingan tahunan, pie chart keluhan dalam persen, rangkuman isi keluhan, dan tab Rekomendasi Bukaan.

---

## 11. Pembagian Tugas UAS

| Anggota | Tugas utama |
|---|---|
| 1 | OLAP DW 1 (Tren Lamaran), pengujian akurasi, dokumentasi DW 1 |
| 2 | OLAP DW 2 (Talent Pool), pengujian akurasi, dokumentasi DW 2 |
| 3 | OLAP DW 3 (Keluhan), pengujian akurasi, dokumentasi DW 3 |
| 4 | Backend, koneksi database, integrasi OLAP, pengujian sistem |
| 5 | Frontend, UI/UX dashboard, visualisasi grafik, filter interaktif |

Dashboard OLAP saat ini dibuat di aplikasi **PHP native**, bukan di versi Laravel. Saat presentasi, sebut backend PHP, kecuali dashboard sudah dipindahkan ke Laravel.

---

## 12. Masalah yang Diketahui dan Pekerjaan Berikutnya

1. **`db-14-tabel` belum digabung ke `main`.** Buat pull request kalau tim sudah setuju dengan struktur 14 tabel.
2. **Dashboard OLAP belum ada di versi Laravel.** Kalau tim memakai Laravel sebagai aplikasi utama, halaman ini perlu dipindahkan.
3. **Halaman Laporan & Statistik versi PHP native** (`admin/reports.php`) masih memeriksa role `interviewer` yang sudah tidak ada, sehingga HR tidak bisa membukanya. Masalah ini sudah ada di `main` sebelumnya.
4. **Kode login Laravel** (`AuthController`) di branch lama `olap-dashboard` punya kondisi khusus: akun dengan password `12345` bisa masuk memakai `user123`. Pastikan kondisi ini tidak ikut ke versi akhir.
5. **File lama di folder `UAS/`** (`T1` sampai `T4`, `01_ddl_dw2.sql`, `03_verifikasi_dw2.sql`, `DW2_Talent_Pool_Main.kjb`, `ETL_FACT_SIREKA.kjb`, `sireka_dw.sql`) sudah tidak dipakai dan bisa dihapus kalau tim setuju.
6. **Dump `sireka_dw_dump.sql`** dibuat dari data per 9 Desember 2026. Kalau `sireka_db` berubah, jalankan ETL lagi lalu buat dump baru.
7. **Dokumen "Pembagian Tugas OLAP SIREKA"** dan artifact dashboard statis di Claude masih memakai angka lama (sebelum data dummy dan struktur 14 tabel).

---

## 13. Cara Memakai Dokumen Ini dengan Claude

Berikan file ini ke Claude di awal percakapan, misalnya:

> Ini dokumentasi proyek SIREKA kelompok kami. Baca dulu seluruhnya. Aku mau [tugasmu di sini].

Beberapa hal yang membantu Claude bekerja dengan benar:

- Sebutkan kamu sedang di branch mana. Branch terbaru adalah `db-14-tabel`.
- Kalau mengubah ETL atau struktur `sireka_dw`, minta Claude memperbarui bagian 6 dan 7 di dokumen ini juga.
- Kalau mengubah data dummy, jalankan ulang ETL dan cocokkan dengan bagian 6.4.
