# Dokumentasi Proyek SIREKA (Kelompok A)

Dokumen ini merangkum semua yang sudah dikerjakan di proyek SIREKA, dari tahap UTS (aplikasi web dan basis data operasional) sampai tahap UAS (data warehouse, ETL, dan dashboard OLAP). Tujuannya supaya siapa pun di tim, atau Claude, bisa langsung paham kondisi proyek tanpa perlu dijelaskan dari awal.

Terakhir diperbarui: 6 Desember 2026, di branch `olap-dashboard`.

---

## Daftar Isi

1. [Gambaran Singkat](#1-gambaran-singkat)
2. [Status Repo dan Branch (Baca Dulu)](#2-status-repo-dan-branch-baca-dulu)
3. [Struktur Folder](#3-struktur-folder)
4. [Cara Menjalankan](#4-cara-menjalankan)
5. [Basis Data Operasional `sireka_db`](#5-basis-data-operasional-sireka_db)
6. [Data Warehouse `sireka_dw`](#6-data-warehouse-sireka_dw)
7. [ETL dengan Pentaho](#7-etl-dengan-pentaho)
8. [Dashboard Analisis OLAP](#8-dashboard-analisis-olap)
9. [Data Dummy](#9-data-dummy)
10. [Riwayat Pengerjaan](#10-riwayat-pengerjaan)
11. [Pembagian Tugas UAS](#11-pembagian-tugas-uas)
12. [Masalah yang Diketahui dan Pekerjaan Berikutnya](#12-masalah-yang-diketahui-dan-pekerjaan-berikutnya)
13. [Cara Memakai Dokumen Ini dengan Claude](#13-cara-memakai-dokumen-ini-dengan-claude)

---

## 1. Gambaran Singkat

**SIREKA** (Sistem Informasi Rekrutmen dan Kandidat) adalah aplikasi web rekrutmen untuk perusahaan fiktif PT Solusi Teknologi Nusantara. Pelamar bisa mendaftar, melamar lowongan, melihat skor kecocokan skill, memantau status lamaran, dan mengirim keluhan. HR/admin bisa mengelola divisi, lowongan, skill, kandidat, jadwal interview, Letter of Acceptance (LoA), talent pool, dan keluhan.

Teknologi yang dipakai:

| Bagian | Teknologi |
|---|---|
| Aplikasi web | PHP native + PDO, Bootstrap 5, Bootstrap Icons, Chart.js |
| Basis data operasional | MySQL / MariaDB (XAMPP), database `sireka_db` |
| Data warehouse | MySQL / MariaDB, database `sireka_dw` |
| ETL | Pentaho Data Integration (Spoon/Kitchen) 9.4 |
| Analisis OLAP | Query SQL (JOIN fakta ke dimensi + GROUP BY) yang ditampilkan di halaman admin PHP |
| Versi Laravel | Folder `BasdataKelompokA/` (lihat bagian 12) |
| Deploy (pernah dicoba) | Vercel, Railway (FrankenPHP), database TiDB Cloud |

---

## 2. Status Repo dan Branch (Baca Dulu)

Repo GitHub: <https://github.com/gbsamuel/Basis-Data-A>

| Branch | Isi |
|---|---|
| `main` | Versi tim. Pada awal Desember 2026 ada 4 commit baru di sini, termasuk **perombakan struktur database** (tabel `pelamar` dan `staff`, role `hr`) dan versi Laravel. |
| `olap-dashboard` | Semua pekerjaan data warehouse, ETL, dashboard OLAP, data dummy, laporan, dan perubahan UI lokal. Branch ini dibuat dari `main` **sebelum** 4 commit baru tadi, jadi masih memakai struktur database lama. |

Cara mengambil branch ini:

```bash
git fetch origin
git switch olap-dashboard
```

Atau kalau belum punya repo-nya sama sekali:

```bash
git clone -b olap-dashboard https://github.com/gbsamuel/Basis-Data-A.git
```

> **Penting:** `olap-dashboard` belum digabung ke `main`. Saat digabung, akan ada konflik di sekitar 19 file (misalnya `assets/css/style.css`, `includes/sidebar_admin.php`, `config/database.php`, `database.sql`). File seed data dummy dan pengecekan role di dashboard juga perlu disesuaikan dengan struktur database baru. Detailnya ada di bagian 12.

---

## 3. Struktur Folder

```
Project Basis Data/
├── index.php, jobs.php, job_detail.php, about.php, ...   Halaman publik
├── auth/                  Login, register, logout
├── user/                  Halaman pelamar (dashboard, lamar, tracking, keluhan, ...)
├── admin/                 Halaman HR/admin
│   └── olap_dashboard.php     Halaman Analisis OLAP (baru, tahap UAS)
├── includes/              Header, footer, sidebar admin dan user
├── config/database.php    Koneksi database + fungsi bantu (getDB, getDWDB, login, flash, match score)
├── assets/                CSS, JS, gambar
├── database.sql           Skema + data contoh sireka_db (struktur lama)
│
├── UAS/                   File kerja data warehouse (versi kerja)
│   ├── 01_ddl_dim.sql         Buat database sireka_dw + 5 tabel dimensi
│   ├── 02_ddl_fact.sql        Buat 3 tabel fakta
│   ├── 04_verifikasi_fact.sql Query pengecekan hasil ETL dan kubus OLAP
│   ├── 05_seed_dummy_olap.sql Data dummy tambahan untuk sireka_db
│   ├── ETL_DIM_*.ktr          Transformasi Pentaho untuk 5 dimensi
│   ├── ETL_FACT_*.ktr         Transformasi Pentaho untuk 3 fakta
│   ├── SIREKA_DW_Main.kjb     Job utama yang menjalankan semua transformasi
│   ├── Star_Schema_*.jpeg     Gambar star schema dan fact constellation dari tim
│   └── (file lama: T1-T4_*.ktr, 01_ddl_dw2.sql, 03_verifikasi_dw2.sql,
│        DW2_Talent_Pool_Main.kjb, ETL_FACT_SIREKA.kjb, sireka_dw.sql)  sudah tidak dipakai
│
├── SIREKA_DW_FINAL/       Paket final untuk dibagikan (isi sama dengan UAS + dump)
│   ├── sireka_dw_dump.sql     Dump lengkap sireka_dw (struktur + data hasil ETL)
│   └── README.txt             Langkah singkat dan jumlah baris yang diharapkan
├── SIREKA_DW_FINAL.zip    Versi zip dari folder di atas
│
├── Gambar_Final_DW/       Gambar final star schema + tabel multidimensi untuk laporan
├── olap_dw2/, olap_dw3/   Contoh tabel operasi OLAP (slice, dice, roll-up, drill-down, pivot)
├── star_schema_*.html, tabel*.html, *.png   Sumber dan hasil gambar untuk laporan
├── Laporan_Basis_Data_SIREKA.docx/.html, SIREKA_Laporan_Basis_Data.docx   Laporan
│
├── BasdataKelompokA/      Versi Laravel (sebagian)
├── api/, vercel.json      Konfigurasi deploy Vercel
└── Procfile, nixpacks.toml, Caddyfile   Konfigurasi deploy Railway
```

---

## 4. Cara Menjalankan

### 4.1 Yang perlu diinstal

- **XAMPP** (Apache + MySQL/MariaDB + PHP 8). Instal di `C:\xampp`, jangan di `C:\Program Files`, supaya tidak bermasalah dengan izin Windows (UAC).
- **Pentaho Data Integration 9.4** (`pdi-ce-9.4.0.0-343`) dan **Java 11**. Hanya perlu kalau mau menjalankan ETL sendiri.

### 4.2 Siapkan basis data operasional

1. Nyalakan **MySQL** dari XAMPP Control Panel.
2. Di phpMyAdmin, import `database.sql`. File ini membuat database `sireka_db` beserta data contohnya.
3. Import `UAS/05_seed_dummy_olap.sql` ke `sireka_db` untuk menambah data dummy. Langkah ini wajib kalau mau dashboard OLAP berisi data yang lengkap. File ini aman dijalankan berulang kali.

### 4.3 Jalankan aplikasi web

Pilih salah satu:

- **Server bawaan PHP** (paling gampang). Dari folder proyek jalankan:

  ```bash
  php -S localhost:8000
  ```

  Lalu buka <http://localhost:8000>.

- **Apache XAMPP.** Salin atau buat link folder proyek ke `C:\xampp\htdocs\sireka`, lalu buka <http://localhost/sireka>.

Koneksi database diatur di `config/database.php`. Secara default memakai XAMPP lokal (`localhost`, user `root`, tanpa password). Kalau ada environment variable Railway/Vercel, koneksi otomatis pindah ke TiDB Cloud.

### 4.4 Akun untuk login

| Peran | Email | Password |
|---|---|---|
| Admin | `admin@sireka.com` | `admin123` |
| Interviewer | `dewi.recruiter@sireka.com` | `admin123` |
| Pelamar contoh | misalnya `budi.santoso@gmail.com` | `user123` |
| Pelamar dummy | misalnya `rina.marlina@dummy.sireka.id` | `user123` |

Password ini tercatat di komentar `database.sql` (baris sekitar 342).

### 4.5 Siapkan data warehouse

**Cara cepat (tanpa Pentaho):** buat database `sireka_dw` di phpMyAdmin, lalu import `SIREKA_DW_FINAL/sireka_dw_dump.sql`. Isinya sudah lengkap, termasuk data dummy.

**Cara lengkap (menjalankan ETL sendiri):**

1. Jalankan `UAS/01_ddl_dim.sql` lalu `UAS/02_ddl_fact.sql` di phpMyAdmin.
2. Pastikan `sireka_db` sudah berisi data dummy (langkah 4.2 nomor 3).
3. Buka `UAS/SIREKA_DW_Main.kjb` di Spoon. Cek koneksi `SIREKA_OLTP` (ke `sireka_db`) dan `SIREKA_DW` (ke `sireka_dw`), sesuaikan host/user/password kalau berbeda, lalu klik **Run**. Semua langkah harus hijau.
4. Jalankan `UAS/04_verifikasi_fact.sql` dan cocokkan dengan jumlah baris di bagian 6.4.

Menjalankan ETL dari command line (opsional), dari folder `data-integration`:

```bat
Kitchen.bat "/file:C:\path\ke\UAS\SIREKA_DW_Main.kjb" /level:Basic
```

> Kalau menjalankan Kitchen dari **Git Bash**, argumen yang diawali `/` diubah otomatis jadi path Windows sehingga Kitchen hanya menampilkan menu bantuan. Jalankan dari `cmd` atau PowerShell saja.

### 4.6 Buka dashboard OLAP

Login sebagai admin, lalu pilih menu **Analisis OLAP (DW)** di sidebar, atau buka langsung `/admin/olap_dashboard.php`.

---

## 5. Basis Data Operasional `sireka_db`

Ini basis data transaksi (OLTP) yang dipakai aplikasi sehari-hari. Struktur di bawah adalah versi yang ada di branch `olap-dashboard` (struktur lama). Struktur baru di `main` dijelaskan di bagian 12.

### 5.1 Daftar tabel

| No | Tabel | Isi |
|---|---|---|
| 1 | `company` | Profil perusahaan (satu baris, PT Solusi Teknologi Nusantara) |
| 2 | `user_all` | Semua pengguna: `nik` (PK), nama, email, telepon, tanggal lahir, `pendidikan_terakhir`, tahun lulus, alamat, password (bcrypt), `role` (`user`, `admin`, `interviewer`) |
| 3 | `company_admin` | Penghubung admin dengan perusahaan |
| 4 | `division` | Divisi IT perusahaan |
| 5 | `job` | Lowongan: divisi, nama, `job_type` (`Kerja`, `Magang`, `Management Trainee`), syarat, gaji, lokasi, deadline, `status` (`Open`, `Closed`, `Draft`) |
| 6 | `skill` | Katalog skill (18 skill) |
| 7 | `user_skill` | Skill yang dimiliki pelamar, dengan level |
| 8 | `job_skill` | Skill yang dibutuhkan lowongan, `is_required` untuk skill wajib |
| 9 | `application` | Lamaran: pelamar, lowongan, CV, `match_score`, `applied_at`, `current_status` |
| 10 | `candidate_stage_history` | Riwayat perpindahan tahap seleksi per lamaran |
| 11 | `interviewer` | Data interviewer |
| 12 | `interview` | Jadwal interview (online/offline, status) |
| 13 | `talent_pool` | Kandidat yang disimpan untuk lowongan berikutnya, `added_at` |
| 14 | `loa` | Letter of Acceptance untuk pelamar yang diterima |
| 15 | `complaint` | Keluhan pelamar: `subject`, `category`, `description`, `status` (`Submitted`, `In Review`, `Resolved`, `Closed`), `admin_response`, `created_at`, `resolved_at` |
| 16 | `feedback` | Ulasan pelamar (rating 1 sampai 5) |
| 17 | `system_settings` | Pengaturan aplikasi (misalnya nomor WhatsApp helpdesk) |

Status lamaran (`application.current_status`): `Applied`, `HR Review`, `Document Screening`, `Interview Scheduling`, `Interview`, `Final Decision`, `Accepted`, `Rejected`, `Talent Pool`.

Aturan aplikasi: satu pelamar hanya boleh melamar **satu kali per lowongan**, tapi boleh melamar ke lowongan yang berbeda.

Skor kecocokan (`calculateMatchScore` di `config/database.php`):

```
match score = (jumlah skill wajib lowongan yang dimiliki pelamar / jumlah skill wajib lowongan) x 100%
```

### 5.2 Divisi

| id | Divisi |
|---|---|
| 1 | Software Engineering |
| 2 | Data Science & AI |
| 3 | Cloud Infrastructure & DevOps |
| 4 | Cybersecurity & Compliance |
| 5 | Product Management & UI/UX |
| 6 | Quality Assurance & Testing |
| 7 | Tech Talent & People Operations |

### 5.3 Isi data saat ini (setelah data dummy)

| Tabel | Jumlah baris |
|---|---|
| `user_all` | 30 (1 admin, 1 interviewer, 28 pelamar) |
| `job` | 14 (13 Open, 1 Closed) |
| `skill` | 18 |
| `user_skill` | 82 |
| `application` | 55 (Q1 10, Q2 12, Q3 19, Q4 14, tahun 2026) |
| `candidate_stage_history` | 77 |
| `talent_pool` | 10 |
| `complaint` | 28 (17 selesai, 11 belum selesai) |

---

## 6. Data Warehouse `sireka_dw`

### 6.1 Desain

Data warehouse memakai **fact constellation** (galaxy schema): tiga tabel fakta yang memakai dimensi bersama (*conformed dimension*). Setiap tabel dimensi hanya ada satu dan dipakai bersama oleh fakta-fakta yang membutuhkannya.

| Dimensi | Dipakai oleh |
|---|---|
| `DIM_TIME` | `FACT_LAMARAN`, `FACT_TALENT_POOL`, `FACT_COMPLAINT` |
| `DIM_JOB` | `FACT_LAMARAN`, `FACT_TALENT_POOL` |
| `DIM_DIVISI` | `FACT_LAMARAN`, `FACT_COMPLAINT` |
| `DIM_PELAMAR` | `FACT_TALENT_POOL` |
| `DIM_COMPLAINT` | `FACT_COMPLAINT` |

Tiga analisis (kubus) yang dijawab:

| Analisis | Pertanyaan bisnis | Tabel fakta | Sumbu X | Sumbu Y | Sumbu Z | Ukuran |
|---|---|---|---|---|---|---|
| Tren Lamaran (DW 1) | Divisi dan tipe program mana yang paling banyak dilamar di tiap kuartal? | `FACT_LAMARAN` | Tipe program (`DIM_JOB`) | Kuartal (`DIM_TIME`) | Divisi (`DIM_DIVISI`) | `SUM(jumlah_lamaran)` |
| Talent Pool (DW 2) | Kandidat talent pool mana yang paling cocok untuk tiap lowongan yang dibuka? | `FACT_TALENT_POOL` | Lowongan (`DIM_JOB`) | Kandidat (`DIM_PELAMAR`) | Kuartal masuk talent pool (`DIM_TIME`) | `jumlah_skill_cocok`, `persen_kecocokan` |
| Keluhan (DW 3) | Keluhan apa yang paling sering muncul, dari divisi mana, dan berapa yang sudah selesai? | `FACT_COMPLAINT` | Kategori (`DIM_COMPLAINT`) | Kuartal (`DIM_TIME`) | Divisi (`DIM_DIVISI`) | `SUM(total_solved)`, `SUM(total_not_solved)` |

Gambar star schema ada di `Gambar_Final_DW/` dan `UAS/Star_Schema_*.jpeg`.

### 6.2 Tabel dimensi (`UAS/01_ddl_dim.sql`)

Database dibuat dengan `utf8mb4_unicode_ci`, sama dengan `sireka_db`. Collation harus sama, kalau tidak ETL gagal dengan error *Illegal mix of collations*.

| Tabel | Kolom | Keterangan |
|---|---|---|
| `DIM_TIME` | `sk_time` (PK, auto increment), `tanggal` (unik), `kuartal` (`Q1` sampai `Q4`), `tahun` | Gabungan semua tanggal dari `application.applied_at`, `talent_pool.added_at`, dan `complaint.created_at` |
| `DIM_DIVISI` | `sk_divisi`, `id_division` (boleh NULL), `nama_divisi` (unik) | 7 divisi + 1 baris **"Belum ditentukan"** (`id_division` NULL) untuk keluhan yang tidak bisa dikaitkan ke divisi |
| `DIM_JOB` | `sk_job`, `id_job` (unik), `nama_job`, `tipe_program`, `nama_divisi`, `skill` | `skill` berisi daftar skill wajib lowongan, digabung dengan koma |
| `DIM_PELAMAR` | `sk_pelamar`, `nik` (unik), `nama`, `skill_dimiliki` | Hanya pelamar yang ada di talent pool |
| `DIM_COMPLAINT` | `sk_complaint`, `id_complaint` (unik), `nik_pelamar`, `nama_pelamar`, `kategori`, `status_penyelesaian` | `status_penyelesaian`: `Resolved`/`Closed` jadi **Solved**, `Submitted`/`In Review` jadi **Not Solved** |

`sk_` artinya *surrogate key*, kunci buatan data warehouse yang terpisah dari ID di `sireka_db`.

### 6.3 Tabel fakta (`UAS/02_ddl_fact.sql`)

| Tabel | Grain (1 baris =) | Kolom | Primary key |
|---|---|---|---|
| `FACT_LAMARAN` | jumlah lamaran per tanggal melamar per lowongan | `sk_time`, `sk_job`, `sk_divisi`, `jumlah_lamaran` | (`sk_time`, `sk_job`) |
| `FACT_TALENT_POOL` | 1 kandidat talent pool x 1 lowongan Open | `sk_pelamar`, `sk_job`, `sk_time`, `jumlah_skill_cocok`, `persen_kecocokan` | (`sk_pelamar`, `sk_job`) |
| `FACT_COMPLAINT` | 1 keluhan | `sk_complaint`, `sk_time`, `sk_divisi`, `total_solved` (0/1), `total_not_solved` (0/1) | (`sk_complaint`) |

Semua kolom `sk_` di tabel fakta punya foreign key ke tabel dimensinya.

### 6.4 Jumlah baris saat ini (hasil ETL terakhir)

| Tabel | Baris |
|---|---|
| `DIM_TIME` | 86 |
| `DIM_DIVISI` | 8 |
| `DIM_JOB` | 14 |
| `DIM_PELAMAR` | 10 |
| `DIM_COMPLAINT` | 28 |
| `FACT_LAMARAN` | 55 (`SUM(jumlah_lamaran)` = 55, sama dengan jumlah baris `application`) |
| `FACT_TALENT_POOL` | 130 (10 kandidat x 13 lowongan Open) |
| `FACT_COMPLAINT` | 28 (17 selesai, 11 belum selesai) |

Query V3 (setiap keluhan punya tepat satu status) dan V4 (persen kecocokan di antara 0 dan 100) di `04_verifikasi_fact.sql` harus menghasilkan **0 baris**.

---

## 7. ETL dengan Pentaho

### 7.1 Urutan job `SIREKA_DW_Main.kjb`

```
Start
 -> Kosongkan Tabel Fakta    (DELETE dari ketiga tabel fakta)
 -> ETL_DIM_TIME
 -> ETL_DIM_DIVISI
 -> ETL_DIM_JOB
 -> ETL_DIM_PELAMAR
 -> ETL_DIM_COMPLAINT
 -> ETL_FACT_LAMARAN
 -> ETL_FACT_TALENT_POOL
 -> ETL_FACT_COMPLAINT
```

Setiap transformasi mengosongkan tabel tujuannya dulu (*truncate*), jadi job bisa dijalankan berulang kali tanpa data dobel. Langkah **Kosongkan Tabel Fakta** wajib ada di awal: tanpa langkah ini, run kedua gagal karena tabel dimensi tidak bisa dikosongkan selama tabel fakta masih merujuk ke sana (error *foreign key constraint fails*).

Koneksi yang dipakai semua file:

| Nama koneksi | Database |
|---|---|
| `SIREKA_OLTP` | `sireka_db` (sumber) |
| `SIREKA_DW` | `sireka_dw` (tujuan) |

### 7.2 Logika tiap transformasi

| File | Sumber dan logika |
|---|---|
| `ETL_DIM_TIME.ktr` | `UNION` tanggal dari `application.applied_at`, `talent_pool.added_at`, `complaint.created_at`; hitung `kuartal = CONCAT('Q', QUARTER(tanggal))` dan `tahun` |
| `ETL_DIM_DIVISI.ktr` | Semua baris `division`, ditambah satu baris `NULL, 'Belum ditentukan'` |
| `ETL_DIM_JOB.ktr` | `job JOIN division`, plus `GROUP_CONCAT` skill wajib dari `job_skill` + `skill` |
| `ETL_DIM_PELAMAR.ktr` | Pelamar yang ada di `talent_pool`, plus `GROUP_CONCAT` skill dari `user_skill` |
| `ETL_DIM_COMPLAINT.ktr` | `complaint JOIN user_all`, status diubah jadi Solved / Not Solved |
| `ETL_FACT_LAMARAN.ktr` | `COUNT(*)` lamaran per tanggal per lowongan, lalu cari `sk_time`, `sk_job`, `sk_divisi` lewat Database Lookup |
| `ETL_FACT_TALENT_POOL.ktr` | Setiap kandidat talent pool dipasangkan dengan setiap lowongan Open yang punya skill wajib. Hitung skill yang cocok, lalu `persen_kecocokan = ROUND(cocok x 100 / jumlah skill wajib, 2)` di langkah JavaScript. `sk_time` diambil dari tanggal kandidat masuk talent pool. |
| `ETL_FACT_COMPLAINT.ktr` | Satu baris per keluhan. Tabel `complaint` tidak punya kolom divisi, jadi divisinya diambil dari **lamaran terakhir pelamar sebelum keluhan dibuat**. Kalau pelamar belum pernah melamar, divisinya "Belum ditentukan". `total_solved` = 1 untuk `Resolved`/`Closed`, `total_not_solved` = 1 untuk `Submitted`/`In Review`. |

---

## 8. Dashboard Analisis OLAP

File: `admin/olap_dashboard.php`. Hanya bisa dibuka oleh role `admin` dan `interviewer`.

### 8.1 Cara kerja

- **Tidak memakai Mondrian.** Mondrian adalah OLAP server terpisah berbasis Java yang butuh skema XML sendiri. Untuk skala proyek ini, query SQL langsung (JOIN fakta ke dimensi + `GROUP BY`) sudah cukup untuk operasi slice, dice, roll-up, drill-down, dan pivot, dan lebih mudah dipasang di aplikasi PHP.
- **Dua koneksi database** di `config/database.php`:
  - `getDB()` ke `sireka_db`, untuk transaksi aplikasi.
  - `getDWDB()` ke `sireka_dw`, khusus analisis. Kalau `sireka_dw` belum ada, fungsi ini mengembalikan `null` dan halaman menampilkan pesan untuk menjalankan ETL dulu, tidak error.
- **Keamanan:** semua query memakai prepared statement. Nilai filter periode dicocokkan dulu dengan daftar periode yang ada di `DIM_TIME` sebelum dipakai.

### 8.2 Isi halaman

Bagian atas: tiga kartu angka (total lamaran, jumlah kandidat talent pool, keluhan belum selesai) dan dropdown **Periode** (Semua kuartal, Q1 2026, dan seterusnya). Dropdown ini adalah operasi **slice** pada dimensi waktu.

Tiga tab:

1. **Tren Lamaran**
   - Grafik garis jumlah lamaran per kuartal untuk tiap divisi. Grafik ini selalu menampilkan semua kuartal supaya trennya terlihat.
   - Tabel rincian **divisi x tipe program x kuartal**, dengan baris Jumlah per divisi dan total semua divisi per tipe program di bagian bawah. Baris Jumlah dan Total adalah operasi **roll-up**.
   - Grafik batang dan tabel lamaran per divisi dan tipe program, mengikuti filter periode. Ini operasi **pivot**.
2. **Talent Pool**
   - Tabel lowongan yang paling cocok untuk tiap kandidat, lengkap dengan skill kandidat dan skill yang dibutuhkan lowongan (**drill-down**).
   - Tabel berwarna (heatmap) persen kecocokan setiap kandidat dengan semua lowongan. Makin gelap warnanya, makin cocok (**dice**).
3. **Keluhan Pelamar**
   - Grafik donat status (selesai / belum selesai) dan grafik batang keluhan per kategori.
   - Tabel keluhan per divisi dan kategori (**pivot**).
   - Daftar keluhan dengan filter Semua / Belum selesai / Selesai. Tombol **Lihat** membuka isi keluhan, tanggapan HR, dan status terbaru. Isi keluhan ini diambil langsung dari tabel `complaint` di `sireka_db` (**drill-through**). Ada tombol menuju halaman Keluhan & Tiket untuk menanggapi.

Setiap tab punya baris keterangan sumbu kubus (Sumbu X, Sumbu Y, Sumbu Z, Yang dihitung).

### 8.3 Versi statis untuk dibagikan

Ada juga salinan tampilan dashboard sebagai artifact Claude (halaman statis) untuk dibagikan ke tim. Angkanya ditulis langsung di halaman itu dan memakai data sebelum data dummy ditambahkan, jadi **tidak ikut berubah** kalau ETL dijalankan ulang. Versi yang selalu membaca data terbaru adalah `admin/olap_dashboard.php`.

---

## 9. Data Dummy

File: `UAS/05_seed_dummy_olap.sql` (salinannya juga ada di `SIREKA_DW_FINAL/`). Dijalankan ke `sireka_db`, lalu ETL dijalankan ulang.

Isinya:

- **2 lowongan baru** di divisi Tech Talent & People Operations, yang sebelumnya tidak punya lowongan: *Talent Acquisition Specialist* (Kerja) dan *Internship People Analytics* (Magang), beserta skill wajibnya.
- **16 pelamar dummy** dengan email `@dummy.sireka.id` dan password `user123`, lengkap dengan skill masing-masing.
- **47 lamaran** yang tersebar di Q1 sampai Q4 2026 dan di semua divisi. File lamaran ditandai `cv_file` berawalan `dummy/`. Skor kecocokan dihitung otomatis.
- **8 kandidat talent pool baru**, jadi totalnya 10, dengan tanggal masuk di kuartal yang berbeda-beda.
- **26 keluhan baru** dengan 6 kategori (Proses Seleksi, Interview Schedule, Website & Teknis, Letter of Acceptance, Lainnya, Pendaftaran). Sebagian sudah selesai dan punya tanggapan HR, sebagian masih `Submitted` atau `In Review`. Ada juga keluhan dari pelamar yang belum pernah melamar, sehingga divisinya "Belum ditentukan".

Bagian awal file menghapus data dummy lama, jadi aman dijalankan berulang kali. Penanda yang dipakai untuk menghapus: email `@dummy.sireka.id`, `cv_file` berawalan `dummy/`, nama dua lowongan baru, dan keluhan ber-ID di atas 2 milik lima pelamar contoh tertentu.

---

## 10. Riwayat Pengerjaan

### Tahap UTS: aplikasi dan basis data operasional (September 2026)

Berdasarkan riwayat commit:

| Tanggal | Pekerjaan |
|---|---|
| 15 sampai 16 Sep 2026 | Commit awal aplikasi SIREKA: halaman publik, pelamar, dan admin, beserta `database.sql` |
| 16 Sep 2026 | Percobaan deploy ke **Vercel** (`vercel.json`, `api/index.php`) |
| 16 Sep 2026 | Koneksi ke **TiDB Cloud** dengan SSL di `config/database.php`, dengan fallback otomatis ke XAMPP lokal |
| 16 Sep 2026 | Percobaan deploy ke **Railway** (`Procfile`, `nixpacks.toml`, `Caddyfile` untuk FrankenPHP) |

Setelah itu ada perubahan UI lokal yang baru di-commit pada Desember 2026 di branch `olap-dashboard`: tampilan login dan register, `style.css` dan `main.js` (termasuk animasi muncul saat scroll), sidebar admin dan pelamar, halaman lowongan, profil, about, helpdesk, halaman Master Keahlian (`admin/skills.php`), dan gambar di `assets/img/`.

### Tahap UAS: data warehouse dan OLAP (November sampai Desember 2026)

1. **Desain data warehouse.** Menyusun dan merevisi desain DW 1 (lamaran), DW 2 (talent pool), dan DW 3 (keluhan) berdasarkan masukan dosen. Fokus revisi: kubus harus benar-benar tiga dimensi (dua sumbu tidak boleh berasal dari tabel dimensi yang sama), memakai dimensi bersama, dan grain tabel fakta yang jelas. Tim akhirnya memakai desain di bagian 6.
2. **Gambar untuk laporan.** Star schema tiap DW, tabel multidimensi tiga dimensi, dan contoh operasi OLAP (slice, dice, roll-up, drill-down, pivot) untuk DW 2 dan DW 3.
3. **ETL Pentaho.** Melengkapi transformasi 5 dimensi dan 3 fakta, menyamakan koneksi ke `SIREKA_OLTP` dan `SIREKA_DW`, membuat DDL gabungan, dan job utama `SIREKA_DW_Main.kjb`. Beberapa perbaikan penting:
   - `DIM_TIME` mengambil tanggal dari tiga sumber, bukan hanya `application`.
   - `DIM_JOB` ditambah kolom skill wajib.
   - `DIM_DIVISI` ditambah baris "Belum ditentukan".
   - Rumus persen kecocokan dibulatkan dua desimal.
   - Collation database disamakan (`utf8mb4_unicode_ci`).
   - Ditambah langkah "Kosongkan Tabel Fakta" supaya job bisa dijalankan berulang kali.
4. **Verifikasi.** Hasil ETL dicocokkan dengan data sumber menggunakan `04_verifikasi_fact.sql`.
5. **Dashboard OLAP.** Halaman `admin/olap_dashboard.php`, dirapikan beberapa kali: nama tab tanpa istilah "DW", keterangan sumbu yang rapi, kalimat yang lebih natural, tabel tren yang dirinci per tipe program, dan fitur melihat isi keluhan.
6. **Data dummy.** Menambah data supaya analisis per kuartal dan per divisi lebih bermakna (bagian 9).
7. **Paket untuk tim.** Folder `SIREKA_DW_FINAL/`, zip-nya, dan dump `sireka_dw`.
8. **GitHub.** Semua pekerjaan di atas di-push ke branch `olap-dashboard`.

---

## 11. Pembagian Tugas UAS

| Anggota | Tugas utama |
|---|---|
| 1 | OLAP DW 1 (Tren Lamaran), pengujian akurasi, dokumentasi DW 1 |
| 2 | OLAP DW 2 (Talent Pool), pengujian akurasi, dokumentasi DW 2 |
| 3 | OLAP DW 3 (Keluhan), pengujian akurasi, dokumentasi DW 3 |
| 4 | Backend, koneksi database, integrasi OLAP, pengujian sistem |
| 5 | Frontend, UI/UX dashboard, visualisasi grafik, filter interaktif |

Di pembagian tugas tertulis "Backend Laravel", tapi dashboard yang berjalan sekarang dibuat dengan **PHP native (PDO)** di aplikasi SIREKA utama, bukan di project Laravel. Saat presentasi, sebut backend PHP, kecuali dashboard sudah dipindahkan ke Laravel.

Penjelasan per anggota yang lebih panjang ada di dokumen Claude "Pembagian Tugas OLAP SIREKA". Angka di dokumen itu masih memakai data **sebelum** data dummy ditambahkan (misalnya 8 lamaran dan 2 kandidat talent pool), jadi perlu diperbarui dengan angka di bagian 6.4.

---

## 12. Masalah yang Diketahui dan Pekerjaan Berikutnya

1. **Branch `olap-dashboard` belum digabung ke `main`.** Ada sekitar 19 file yang diubah di kedua sisi, jadi akan ada konflik yang harus diselesaikan satu per satu.
2. **Struktur database di `main` sudah berubah.** Ringkasan perubahannya:
   - `user_all` sekarang hanya berisi data umum. Data pelamar pindah ke tabel `pelamar` (`tanggal_lahir`, `jenjang_pendidikan`, `jurusan`, `institusi`, `status_pendidikan`, `tahun_lulus`, `alamat`). Data HR/admin pindah ke tabel `staff`.
   - Role menjadi `user`, `hr`, `admin`. Role `interviewer` tidak ada lagi.
   - `nik` menjadi `CHAR(16)` dengan pengecekan 16 digit.
   - `job_type` ditambah `PKL`.
   - Status lamaran `Talent Pool` dihapus. Ada aturan unik (`nik`, `id_job`) di tabel `application`.
   - `talent_pool` tidak punya `id_company` lagi, ditambah `added_by`, dan `nik` dibuat unik.
   - `complaint` ditambah `responded_by` (staff yang menanggapi).
3. **Dampak perubahan struktur itu ke pekerjaan data warehouse:**
   - Query ETL kemungkinan masih jalan, karena `user_all.nama`, `complaint`, `talent_pool.added_at`, dan `application` masih ada. Tetap perlu dites ulang setelah digabung.
   - `05_seed_dummy_olap.sql` **pasti gagal** di struktur baru dan harus ditulis ulang: data pelamar harus masuk ke tabel `pelamar`, status `Talent Pool` diganti, dan kolom `id_company` di `talent_pool` dihapus.
   - `requireRole(['admin', 'interviewer'])` di `admin/olap_dashboard.php` perlu diganti menjadi `['admin', 'hr']`.
   - Kalau nanti ingin menganalisis jenjang pendidikan, kolom `pelamar.jenjang_pendidikan` sudah tersedia di struktur baru.
4. **Kode login Laravel** (`BasdataKelompokA/app/Http/Controllers/AuthController.php`) punya kondisi khusus: akun dengan password tersimpan `12345` bisa masuk memakai `user123`. Ini sebaiknya dihapus sebelum aplikasi dipakai sungguhan.
5. **Folder `BasdataKelompokA/` di branch ini hanya sebagian** (beberapa controller, helper, middleware, dan route). Versi Laravel yang lebih lengkap ada di `main` (commit "Add SIREKA Laravel version and page screenshots").
6. **File lama di folder `UAS/`** (`T1` sampai `T4`, `01_ddl_dw2.sql`, `03_verifikasi_dw2.sql`, `DW2_Talent_Pool_Main.kjb`, `ETL_FACT_SIREKA.kjb`, `sireka_dw.sql`) berasal dari versi lama yang hanya berisi DW 2. File-file ini sudah tidak dipakai dan bisa dihapus kalau tim setuju.
7. **Dump `sireka_dw_dump.sql`** dibuat dari data per 1 Desember 2026. Kalau `sireka_db` berubah, jalankan ETL lagi lalu buat dump baru.

---

## 13. Cara Memakai Dokumen Ini dengan Claude

Berikan file ini ke Claude di awal percakapan, misalnya:

> Ini dokumentasi proyek SIREKA kelompok kami. Baca dulu seluruhnya. Aku mau [tugasmu di sini].

Beberapa hal yang membantu Claude bekerja dengan benar:

- Sebutkan kamu sedang di branch mana (`olap-dashboard` atau `main`), karena struktur database keduanya berbeda.
- Kalau mengubah ETL atau struktur `sireka_dw`, minta Claude memperbarui bagian 6 dan 7 di dokumen ini juga.
- Kalau mengubah data dummy, jalankan ulang ETL dan cocokkan dengan bagian 6.4.
