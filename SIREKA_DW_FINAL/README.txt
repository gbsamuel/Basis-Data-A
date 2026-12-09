SIREKA_DW - Paket Final (sireka_db 14 tabel + Data Warehouse + Data Dummy 2025-2026)
====================================================================================

CARA CEPAT (tanpa Pentaho)
--------------------------
1. Import 00_database_sireka_db.sql   -> membuat sireka_db (14 tabel) + data contoh
2. Import 05_seed_dummy_olap.sql      -> menambah data dummy 2025 dan 2026 ke sireka_db
3. Buat database sireka_dw, lalu import sireka_dw_dump.sql (hasil ETL yang sudah jadi)
4. Buka menu "Analisis OLAP" di aplikasi SIREKA (admin/olap_dashboard.php),
   login sebagai admin@sireka.com / admin123 (kepala HR) atau admin@gmail.com / cobain (admin).


CARA LENGKAP (menjalankan ETL sendiri)
--------------------------------------
1. Jalankan langkah 1 dan 2 di atas (sireka_db + data dummy).
2. Jalankan 01_ddl_dim.sql lalu 02_ddl_fact.sql (membuat sireka_dw kosong).
3. Buka SIREKA_DW_Main.kjb di Spoon. Cek koneksi SIREKA_OLTP (sireka_db) dan
   SIREKA_DW (sireka_dw), sesuaikan host/user/password kalau beda, lalu Run.
   Urutan job:
     Kosongkan Tabel Fakta -> ETL_DIM_TIME -> ETL_DIM_DIVISI -> ETL_DIM_JOB
     -> ETL_DIM_PELAMAR -> ETL_DIM_COMPLAINT -> ETL_FACT_LAMARAN
     -> ETL_FACT_TALENT_POOL -> ETL_FACT_COMPLAINT
   Semua kotak harus hijau. Job bisa dijalankan berulang kali.
4. Jalankan 04_verifikasi_fact.sql dan cocokkan jumlah barisnya:

   DIM_TIME          127 baris
   DIM_DIVISI          8 baris (termasuk "Belum ditentukan")
   DIM_JOB            15 baris
   DIM_PELAMAR        13 baris
   DIM_COMPLAINT      37 baris
   FACT_LAMARAN       89 baris, SUM(jumlah_lamaran) = 89, SUM(jumlah_diterima) = 16
                      (2025: 30 lamaran, 6 diterima; 2026: 59 lamaran, 10 diterima)
   FACT_TALENT_POOL  182 baris (13 kandidat x 14 lowongan Open)
   FACT_COMPLAINT     37 baris (30 selesai, 7 belum selesai)

   V3 dan V4 di file verifikasi HARUS 0 baris.

Catatan: FACT_LAMARAN sekarang punya kolom jumlah_diterima. Kalau sireka_dw kamu
dibuat dari versi lama, jalankan ulang 01_ddl_dim.sql dan 02_ddl_fact.sql dulu.

Kalau ada step yang gagal atau angkanya beda, screenshot error-nya dan kirim ke grup.
