SIREKA_DW - Paket Final (sireka_db 14 tabel + Data Warehouse + Data Dummy 2025-2026)
====================================================================================

CARA PALING GAMPANG (satu file)
-------------------------------
Import SIREKA_DATABASE_LENGKAP.sql di phpMyAdmin (tab Import, tanpa memilih database).
File ini membuat dua database sekaligus, lengkap dengan datanya:
  sireka_db  -> database aplikasi (14 tabel + data contoh + data dummy 2025-2026)
  sireka_dw  -> data warehouse hasil ETL (5 dimensi + 3 fakta)
Lalu buka menu "Analisis OLAP" di aplikasi SIREKA (admin/olap_dashboard.php),
login sebagai admin@sireka.com / admin123 (kepala HR) atau admin@gmail.com / cobain (admin).
Kalau import gagal karena batas ukuran, naikkan upload_max_filesize dan post_max_size di php.ini XAMPP.


CARA BERTAHAP (tanpa file gabungan)
-----------------------------------
1. 00_database_sireka_db.sql   -> sireka_db (14 tabel + data contoh)
2. 05_seed_dummy_olap.sql      -> data dummy 2025-2026 ke sireka_db
3. Buat database sireka_dw, import sireka_dw_dump.sql (hasil ETL yang sudah jadi)


CARA LENGKAP (menjalankan ETL sendiri)
--------------------------------------
1. Jalankan langkah 1 dan 2 di atas.
2. Jalankan 01_ddl_dim.sql lalu 02_ddl_fact.sql (membuat sireka_dw kosong).
3. Buka SIREKA_DW_Main.kjb di Spoon. Cek koneksi SIREKA_OLTP (sireka_db) dan
   SIREKA_DW (sireka_dw), sesuaikan host/user/password kalau beda, lalu Run.
   Semua kotak harus hijau. Job bisa dijalankan berulang kali.
4. Jalankan 04_verifikasi_fact.sql dan cocokkan jumlah barisnya:

   DIM_TIME          314 baris
   DIM_DIVISI          8 baris (termasuk "Belum ditentukan")
   DIM_JOB            31 baris
   DIM_PELAMAR        22 baris
   DIM_COMPLAINT      72 baris
   FACT_LAMARAN      333 baris, SUM(jumlah_lamaran) = 334, SUM(jumlah_diterima) = 44
                     (2025: 150 lamaran, 18 diterima; 2026: 184 lamaran, 26 diterima)
   FACT_TALENT_POOL  198 baris (22 kandidat x 9 lowongan Kerja yang Open)
   FACT_COMPLAINT     72 baris (56 selesai, 16 belum selesai)

   V3 dan V4 di file verifikasi HARUS 0 baris.

Isi data dummy: setiap kombinasi tahun (2025, 2026) x kuartal (Q1-Q4) x divisi (7) x
tipe program (Kerja, Magang, Management Trainee, PKL) berisi data di ketiga DW
(lamaran 224 kombinasi; talent pool dan keluhan 56 kombinasi tahun x kuartal x divisi).
