SIREKA_DW - Paket Final (Dimensi + Fakta + Data Dummy)
=======================================================

CARA CEPAT (tanpa Pentaho)
--------------------------
Import sireka_dw_dump.sql ke MySQL/phpMyAdmin (buat database sireka_dw dulu).
Isinya sudah lengkap: struktur tabel + data hasil ETL termasuk data dummy.
Lalu buka menu Analisis OLAP di aplikasi SIREKA (admin/olap_dashboard.php).
Catatan: halaman Analisis OLAP juga butuh sireka_db yang sudah berisi data
dummy (langkah 2c di bawah), karena isi keluhan dibaca dari sireka_db.


CARA LENGKAP (menjalankan ETL sendiri)
--------------------------------------
1. Buka koneksi SIREKA_OLTP dan SIREKA_DW di Spoon, sesuaikan host/username/
   password kalau beda. SIREKA_OLTP = database sireka_db, SIREKA_DW = sireka_dw.

2. Jalankan di MySQL/phpMyAdmin (urutan WAJIB):
   a. 01_ddl_dim.sql          -> bikin database sireka_dw + 5 tabel dimensi
   b. 02_ddl_fact.sql         -> bikin 3 tabel fakta
   c. 05_seed_dummy_olap.sql  -> tambah data dummy ke sireka_db
      (16 pelamar, 47 lamaran Q1-Q4 2026, 8 kandidat talent pool,
       26 keluhan dengan 6 kategori, 2 lowongan baru divisi Tech Talent).
      Aman dijalankan ulang, data dummy lama dihapus dulu.

3. Buka SIREKA_DW_Main.kjb di Spoon, klik Run. Urutannya:
     Kosongkan Tabel Fakta -> ETL_DIM_TIME -> ETL_DIM_DIVISI -> ETL_DIM_JOB
     -> ETL_DIM_PELAMAR -> ETL_DIM_COMPLAINT -> ETL_FACT_LAMARAN
     -> ETL_FACT_TALENT_POOL -> ETL_FACT_COMPLAINT
   Langkah "Kosongkan Tabel Fakta" wajib ada supaya job bisa dijalankan
   berulang kali (tanpa ini, run kedua gagal karena foreign key).
   Semua kotak harus hijau.

4. Jalankan 04_verifikasi_fact.sql, cocokkan jumlah barisnya:

   DIM_TIME           86 baris
   DIM_DIVISI          8 baris (termasuk "Belum ditentukan")
   DIM_JOB            14 baris
   DIM_PELAMAR        10 baris
   DIM_COMPLAINT      28 baris
   FACT_LAMARAN       55 baris, SUM(jumlah_lamaran) = 55
   FACT_TALENT_POOL  130 baris (10 kandidat x 13 lowongan Open)
   FACT_COMPLAINT     28 baris (17 selesai, 11 belum selesai)

   V3 dan V4 di file verifikasi HARUS 0 baris.

Kalau ada step yang gagal atau angkanya beda, screenshot error-nya dan kirim ke grup.
