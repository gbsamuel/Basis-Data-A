-- =====================================================================
-- Data dummy tambahan untuk analisis OLAP SIREKA (jalankan di sireka_db)
-- Setelah ini, jalankan ulang SIREKA_DW_Main.kjb supaya sireka_dw terisi.
--
-- Isi:
--   * 2 lowongan baru di divisi Tech Talent & People Operations
--   * 16 pelamar dummy (email @dummy.sireka.id) + skill mereka
--   * 47 lamaran tersebar di Q1 sampai Q4 2026 dan di semua divisi
--   * 8 kandidat Talent Pool baru (total 10)
--   * 26 keluhan baru, 6 kategori, sebagian belum selesai
--
-- File ini aman dijalankan ulang: data dummy lama dihapus dulu.
-- =====================================================================
USE `sireka_db`;

-- ---------------------------------------------------------------------
-- 0. Bersihkan data dummy dari run sebelumnya
-- ---------------------------------------------------------------------
DELETE FROM complaint
WHERE id_complaint > 2
  AND nik IN ('3471010311010011', '3201011505990001', '3172011910000012', '3374011807980010', '3276012803000009');
DELETE FROM application WHERE cv_file LIKE 'dummy/%';
DELETE FROM user_all WHERE email LIKE '%@dummy.sireka.id';
DELETE FROM job WHERE nama_job IN ('Talent Acquisition Specialist', 'Internship People Analytics');

-- ---------------------------------------------------------------------
-- 1. Lowongan baru di divisi Tech Talent & People Operations
-- ---------------------------------------------------------------------
SET @div_tt = (SELECT id_division FROM division WHERE nama_divisi = 'Tech Talent & People Operations');

INSERT INTO job (id_division, nama_job, job_type, deskripsi, requirements, responsibilities,
                 education_requirement, experience_requirement, salary_min, salary_max, location, deadline, status)
VALUES
(@div_tt, 'Talent Acquisition Specialist', 'Kerja',
 'Mengelola proses rekrutmen talenta teknologi dari sourcing sampai offering.',
 'Pengalaman rekrutmen IT, komunikasi baik, terbiasa mengolah data kandidat.',
 'Sourcing kandidat, screening awal, koordinasi jadwal interview, employer branding.',
 'S1 Psikologi / Manajemen SDM', '1-2 Tahun', 8000000, 12000000, 'Jakarta Selatan', '2026-12-20', 'Open'),
(@div_tt, 'Internship People Analytics', 'Magang',
 'Program magang untuk membantu analisis data karyawan dan rekrutmen.',
 'Mahasiswa tingkat akhir, menguasai Excel dan dasar SQL.',
 'Menyusun laporan rekrutmen, membersihkan data karyawan, membuat dashboard HR.',
 'D3/S1 Semua Jurusan', 'Fresh Graduate', 3000000, 4000000, 'Jakarta Selatan', '2026-12-15', 'Open');

SET @job_ta = (SELECT id_job FROM job WHERE nama_job = 'Talent Acquisition Specialist');
SET @job_pa = (SELECT id_job FROM job WHERE nama_job = 'Internship People Analytics');

INSERT INTO job_skill (id_job, id_skill, is_required)
SELECT @job_ta, id_skill, 1 FROM skill WHERE nama_skill IN ('Public Speaking & Tech Pitch', 'Excel & Analytics', 'Leadership & Agile/Scrum')
UNION ALL
SELECT @job_pa, id_skill, 1 FROM skill WHERE nama_skill IN ('Excel & Analytics', 'Data Analysis & Tableau', 'SQL');

-- ---------------------------------------------------------------------
-- 2. Pelamar dummy (password sama dengan akun pelamar contoh lainnya)
-- ---------------------------------------------------------------------
SET @pw = '$2y$12$Fr70W3R5fPZqOdTmGC1NPOCdgM2QjK7qnh6QhiwcXKe2CVGdgxhQi';

INSERT INTO user_all (nik, nama, email, no_telepon, tanggal_lahir, pendidikan_terakhir, tahun_lulus, alamat, password, role) VALUES
('3171010501990101', 'Rina Marlina',       'rina.marlina@dummy.sireka.id',       '081200000101', '1999-01-05', 'S1 Sistem Informasi',        2021, 'Jl. Cempaka Putih No. 12, Jakarta Pusat', @pw, 'user'),
('3171010702980102', 'Yoga Pratama',       'yoga.pratama@dummy.sireka.id',       '081200000102', '1998-02-07', 'S1 Teknik Informatika',      2020, 'Jl. Salemba Raya No. 8, Jakarta Pusat',   @pw, 'user'),
('3172011103000103', 'Dimas Aditya',       'dimas.aditya@dummy.sireka.id',       '081200000103', '2000-03-11', 'D3 Teknik Komputer',         2021, 'Jl. Pemuda No. 21, Jakarta Timur',        @pw, 'user'),
('3173012004010104', 'Putri Ayu Lestari',  'putri.lestari@dummy.sireka.id',      '081200000104', '2001-04-20', 'S1 Statistika',              2023, 'Jl. Tanjung Duren No. 5, Jakarta Barat',  @pw, 'user'),
('3174010905970105', 'Fajar Nugroho',      'fajar.nugroho@dummy.sireka.id',      '081200000105', '1997-05-09', 'S1 Teknik Informatika',      2019, 'Jl. Kemanggisan No. 17, Jakarta Barat',   @pw, 'user'),
('3175011506990106', 'Intan Permatasari',  'intan.permata@dummy.sireka.id',      '081200000106', '1999-06-15', 'S1 Psikologi',               2021, 'Jl. Kalimalang No. 30, Jakarta Timur',    @pw, 'user'),
('3201012107000107', 'Arif Hidayat',       'arif.hidayat@dummy.sireka.id',       '081200000107', '2000-07-21', 'S1 Ilmu Komputer',           2022, 'Jl. Margonda No. 44, Depok',              @pw, 'user'),
('3202010808980108', 'Melati Kusuma',      'melati.kusuma@dummy.sireka.id',      '081200000108', '1998-08-08', 'S1 Desain Komunikasi Visual', 2020, 'Jl. Pajajaran No. 9, Bogor',              @pw, 'user'),
('3273011209010109', 'Bagas Saputra',      'bagas.saputra@dummy.sireka.id',      '081200000109', '2001-09-12', 'D3 Manajemen Informatika',   2022, 'Jl. Dago No. 101, Bandung',               @pw, 'user'),
('3273012510000110', 'Sarah Amelia',       'sarah.amelia@dummy.sireka.id',       '081200000110', '2000-10-25', 'S2 Ilmu Komputer',           2024, 'Jl. Dipatiukur No. 35, Bandung',          @pw, 'user'),
('3374010311990111', 'Hendra Wijaya',      'hendra.wijaya@dummy.sireka.id',      '081200000111', '1999-11-03', 'S1 Teknik Elektro',          2021, 'Jl. Pandanaran No. 60, Semarang',         @pw, 'user'),
('3374011412000112', 'Laila Fitriani',     'laila.fitriani@dummy.sireka.id',     '081200000112', '2000-12-14', 'S1 Manajemen SDM',           2022, 'Jl. Pemuda No. 77, Semarang',             @pw, 'user'),
('3471010101980113', 'Galih Ramadhan',     'galih.ramadhan@dummy.sireka.id',     '081200000113', '1998-01-01', 'S1 Sistem Informasi',        2020, 'Jl. Kaliurang Km 5, Yogyakarta',          @pw, 'user'),
('3471011702010114', 'Nabila Khairunnisa', 'nabila.khairunnisa@dummy.sireka.id', '081200000114', '2001-02-17', 'S1 Matematika',              2023, 'Jl. Gejayan No. 14, Yogyakarta',          @pw, 'user'),
('3578010603990115', 'Teguh Santoso',      'teguh.santoso@dummy.sireka.id',      '081200000115', '1999-03-06', 'S1 Teknik Informatika',      2021, 'Jl. Rungkut No. 23, Surabaya',            @pw, 'user'),
('3578012404000116', 'Vania Larasati',     'vania.larasati@dummy.sireka.id',     '081200000116', '2000-04-24', 'S1 Desain Produk',           2022, 'Jl. Dharmahusada No. 50, Surabaya',       @pw, 'user');

INSERT INTO user_skill (nik, id_skill, level)
SELECT x.nik, s.id_skill, x.lvl
FROM (
    SELECT '3171010501990101' nik, 'SQL' skill, 'Advanced' lvl UNION ALL
    SELECT '3171010501990101', 'Data Analysis & Tableau', 'Advanced' UNION ALL
    SELECT '3171010501990101', 'Excel & Analytics', 'Expert' UNION ALL
    SELECT '3171010501990101', 'Python', 'Intermediate' UNION ALL
    SELECT '3171010702980102', 'PHP & Laravel', 'Advanced' UNION ALL
    SELECT '3171010702980102', 'MySQL & PostgreSQL', 'Advanced' UNION ALL
    SELECT '3171010702980102', 'JavaScript & TypeScript', 'Intermediate' UNION ALL
    SELECT '3171010702980102', 'Git & Version Control', 'Advanced' UNION ALL
    SELECT '3172011103000103', 'Linux System Administration', 'Intermediate' UNION ALL
    SELECT '3172011103000103', 'Git & Version Control', 'Beginner' UNION ALL
    SELECT '3173012004010104', 'Python', 'Advanced' UNION ALL
    SELECT '3173012004010104', 'SQL', 'Advanced' UNION ALL
    SELECT '3173012004010104', 'Machine Learning & PyTorch', 'Intermediate' UNION ALL
    SELECT '3174010905970105', 'Docker & Kubernetes', 'Advanced' UNION ALL
    SELECT '3174010905970105', 'Linux System Administration', 'Expert' UNION ALL
    SELECT '3174010905970105', 'Git & Version Control', 'Advanced' UNION ALL
    SELECT '3174010905970105', 'AWS / GCP Cloud Architecture', 'Intermediate' UNION ALL
    SELECT '3175011506990106', 'Public Speaking & Tech Pitch', 'Advanced' UNION ALL
    SELECT '3175011506990106', 'Excel & Analytics', 'Intermediate' UNION ALL
    SELECT '3201012107000107', 'Python', 'Intermediate' UNION ALL
    SELECT '3201012107000107', 'SQL', 'Intermediate' UNION ALL
    SELECT '3201012107000107', 'Data Analysis & Tableau', 'Beginner' UNION ALL
    SELECT '3202010808980108', 'UI/UX Design & Figma', 'Expert' UNION ALL
    SELECT '3202010808980108', 'Public Speaking & Tech Pitch', 'Intermediate' UNION ALL
    SELECT '3202010808980108', 'React & Next.js', 'Beginner' UNION ALL
    SELECT '3273011209010109', 'JavaScript & TypeScript', 'Intermediate' UNION ALL
    SELECT '3273011209010109', 'React & Next.js', 'Intermediate' UNION ALL
    SELECT '3273011209010109', 'Git & Version Control', 'Intermediate' UNION ALL
    SELECT '3273012510000110', 'Cybersecurity & Ethical Hacking', 'Advanced' UNION ALL
    SELECT '3273012510000110', 'Linux System Administration', 'Advanced' UNION ALL
    SELECT '3273012510000110', 'SQL', 'Intermediate' UNION ALL
    SELECT '3273012510000110', 'Python', 'Intermediate' UNION ALL
    SELECT '3374010311990111', 'Docker & Kubernetes', 'Intermediate' UNION ALL
    SELECT '3374010311990111', 'AWS / GCP Cloud Architecture', 'Beginner' UNION ALL
    SELECT '3374010311990111', 'Linux System Administration', 'Intermediate' UNION ALL
    SELECT '3374011412000112', 'Public Speaking & Tech Pitch', 'Advanced' UNION ALL
    SELECT '3374011412000112', 'Excel & Analytics', 'Advanced' UNION ALL
    SELECT '3374011412000112', 'Leadership & Agile/Scrum', 'Intermediate' UNION ALL
    SELECT '3471010101980113', 'PHP & Laravel', 'Intermediate' UNION ALL
    SELECT '3471010101980113', 'MySQL & PostgreSQL', 'Intermediate' UNION ALL
    SELECT '3471010101980113', 'SQL', 'Advanced' UNION ALL
    SELECT '3471011702010114', 'Python', 'Intermediate' UNION ALL
    SELECT '3471011702010114', 'Machine Learning & PyTorch', 'Beginner' UNION ALL
    SELECT '3471011702010114', 'Excel & Analytics', 'Advanced' UNION ALL
    SELECT '3578010603990115', 'Automated Testing (Selenium/Cypress)', 'Advanced' UNION ALL
    SELECT '3578010603990115', 'JavaScript & TypeScript', 'Advanced' UNION ALL
    SELECT '3578010603990115', 'SQL', 'Intermediate' UNION ALL
    SELECT '3578010603990115', 'Git & Version Control', 'Intermediate' UNION ALL
    SELECT '3578012404000116', 'UI/UX Design & Figma', 'Advanced' UNION ALL
    SELECT '3578012404000116', 'Public Speaking & Tech Pitch', 'Beginner'
) x
JOIN skill s ON s.nama_skill = x.skill;

-- ---------------------------------------------------------------------
-- 3. Lamaran Q1 sampai Q4 2026 (cv_file 'dummy/...' = penanda data dummy)
-- ---------------------------------------------------------------------
INSERT INTO application (nik, id_job, cv_file, cover_letter, applied_at, current_status)
SELECT x.nik, j.id_job, x.cv, 'Lamaran data dummy untuk analisis OLAP.', x.tgl, x.st
FROM (
    -- Q1 2026
    SELECT '3201012107000107' nik, 'Data Analyst' job, 'dummy/cv_01.pdf' cv, '2026-01-12 10:00:00' tgl, 'Rejected' st UNION ALL
    SELECT '3471011702010114', 'AI & Machine Learning Specialist', 'dummy/cv_02.pdf', '2026-01-20 09:30:00', 'Rejected' UNION ALL
    SELECT '3471010101980113', 'Senior Backend Engineer', 'dummy/cv_03.pdf', '2026-01-27 13:15:00', 'Accepted' UNION ALL
    SELECT '3273011209010109', 'Mobile Application Developer', 'dummy/cv_04.pdf', '2026-02-03 11:00:00', 'Rejected' UNION ALL
    SELECT '3173012004010104', 'Internship Data Science & AI', 'dummy/cv_05.pdf', '2026-02-10 14:20:00', 'Talent Pool' UNION ALL
    SELECT '3374010311990111', 'Cloud DevOps Specialist', 'dummy/cv_06.pdf', '2026-02-17 08:45:00', 'Rejected' UNION ALL
    SELECT '3273012510000110', 'Cyber Security Analyst', 'dummy/cv_07.pdf', '2026-02-24 10:10:00', 'Talent Pool' UNION ALL
    SELECT '3578012404000116', 'UI/UX Product Designer', 'dummy/cv_08.pdf', '2026-03-04 15:00:00', 'Rejected' UNION ALL
    SELECT '3578010603990115', 'QA Automation Engineer', 'dummy/cv_09.pdf', '2026-03-11 09:00:00', 'Talent Pool' UNION ALL
    SELECT '3172011103000103', 'Internship Web Developer', 'dummy/cv_10.pdf', '2026-03-18 16:30:00', 'Rejected' UNION ALL
    -- Q2 2026
    SELECT '3171010702980102', 'Internship Web Developer', 'dummy/cv_11.pdf', '2026-04-06 10:00:00', 'Talent Pool' UNION ALL
    SELECT '3171010501990101', 'Data Analyst', 'dummy/cv_12.pdf', '2026-04-13 09:20:00', 'Talent Pool' UNION ALL
    SELECT '3201012107000107', 'AI & Machine Learning Specialist', 'dummy/cv_13.pdf', '2026-04-21 13:00:00', 'Rejected' UNION ALL
    SELECT '3471011702010114', 'Internship Data Science & AI', 'dummy/cv_14.pdf', '2026-04-28 11:30:00', 'Accepted' UNION ALL
    SELECT '3174010905970105', 'Cloud DevOps Specialist', 'dummy/cv_15.pdf', '2026-05-05 08:30:00', 'Talent Pool' UNION ALL
    SELECT '3172011103000103', 'IT Support & System Administrator', 'dummy/cv_16.pdf', '2026-05-12 14:00:00', 'Accepted' UNION ALL
    SELECT '3273011209010109', 'Senior Backend Engineer', 'dummy/cv_17.pdf', '2026-05-19 10:45:00', 'Rejected' UNION ALL
    SELECT '3175011506990106', 'Management Trainee - IT Leadership', 'dummy/cv_18.pdf', '2026-05-26 09:00:00', 'Rejected' UNION ALL
    SELECT '3202010808980108', 'UI/UX Product Designer', 'dummy/cv_19.pdf', '2026-06-02 15:30:00', 'Talent Pool' UNION ALL
    SELECT '3374010311990111', 'Cyber Security Analyst', 'dummy/cv_20.pdf', '2026-06-09 11:15:00', 'Rejected' UNION ALL
    SELECT '3273011209010109', 'QA Automation Engineer', 'dummy/cv_21.pdf', '2026-06-16 10:00:00', 'Rejected' UNION ALL
    SELECT '3173012004010104', 'Data Analyst', 'dummy/cv_22.pdf', '2026-06-23 13:40:00', 'Rejected' UNION ALL
    -- Q3 2026
    SELECT '3374011412000112', 'Management Trainee - IT Leadership', 'dummy/cv_23.pdf', '2026-07-07 10:00:00', 'Talent Pool' UNION ALL
    SELECT '3175011506990106', 'UI/UX Product Designer', 'dummy/cv_24.pdf', '2026-07-14 14:00:00', 'Rejected' UNION ALL
    SELECT '3201012107000107', 'Cyber Security Analyst', 'dummy/cv_25.pdf', '2026-07-21 09:30:00', 'Rejected' UNION ALL
    SELECT '3174010905970105', 'Cyber Security Analyst', 'dummy/cv_26.pdf', '2026-07-28 11:00:00', 'Rejected' UNION ALL
    SELECT '3273011209010109', 'UI/UX Product Designer', 'dummy/cv_27.pdf', '2026-08-04 13:00:00', 'Rejected' UNION ALL
    SELECT '3171010501990101', 'AI & Machine Learning Specialist', 'dummy/cv_28.pdf', '2026-08-11 10:20:00', 'Rejected' UNION ALL
    SELECT '3173012004010104', 'AI & Machine Learning Specialist', 'dummy/cv_29.pdf', '2026-08-18 09:00:00', 'Interview' UNION ALL
    SELECT '3471010101980113', 'Mobile Application Developer', 'dummy/cv_30.pdf', '2026-08-25 13:30:00', 'Interview' UNION ALL
    SELECT '3175011506990106', 'Talent Acquisition Specialist', 'dummy/cv_31.pdf', '2026-09-08 10:00:00', 'HR Review' UNION ALL
    SELECT '3172011103000103', 'Senior Backend Engineer', 'dummy/cv_32.pdf', '2026-09-10 15:00:00', 'Rejected' UNION ALL
    SELECT '3374010311990111', 'QA Automation Engineer', 'dummy/cv_33.pdf', '2026-09-15 09:45:00', 'Document Screening' UNION ALL
    -- Q4 2026
    SELECT '3201012107000107', 'Internship Data Science & AI', 'dummy/cv_34.pdf', '2026-10-05 09:00:00', 'HR Review' UNION ALL
    SELECT '3374011412000112', 'Talent Acquisition Specialist', 'dummy/cv_35.pdf', '2026-10-08 10:30:00', 'Interview' UNION ALL
    SELECT '3171010702980102', 'Senior Backend Engineer', 'dummy/cv_36.pdf', '2026-10-13 14:00:00', 'Interview' UNION ALL
    SELECT '3273012510000110', 'AI & Machine Learning Specialist', 'dummy/cv_37.pdf', '2026-10-16 11:00:00', 'Document Screening' UNION ALL
    SELECT '3578010603990115', 'Cloud DevOps Specialist', 'dummy/cv_38.pdf', '2026-10-20 08:40:00', 'Applied' UNION ALL
    SELECT '3202010808980108', 'Mobile Application Developer', 'dummy/cv_39.pdf', '2026-10-23 13:20:00', 'HR Review' UNION ALL
    SELECT '3471011702010114', 'Internship People Analytics', 'dummy/cv_40.pdf', '2026-10-27 10:00:00', 'Applied' UNION ALL
    SELECT '3171010501990101', 'Internship People Analytics', 'dummy/cv_41.pdf', '2026-11-03 09:15:00', 'Document Screening' UNION ALL
    SELECT '3273011209010109', 'Internship Web Developer', 'dummy/cv_42.pdf', '2026-11-05 15:00:00', 'Applied' UNION ALL
    SELECT '3471010101980113', 'Cyber Security Analyst', 'dummy/cv_43.pdf', '2026-11-10 10:10:00', 'Applied' UNION ALL
    SELECT '3172011103000103', 'Data Analyst', 'dummy/cv_44.pdf', '2026-11-12 11:00:00', 'Applied' UNION ALL
    SELECT '3172011910000012', 'UI/UX Product Designer', 'dummy/cv_45.pdf', '2026-11-17 09:30:00', 'Applied' UNION ALL
    SELECT '3374011807980010', 'UI/UX Product Designer', 'dummy/cv_46.pdf', '2026-11-19 14:10:00', 'HR Review' UNION ALL
    SELECT '3276012803000009', 'QA Automation Engineer', 'dummy/cv_47.pdf', '2026-11-21 10:00:00', 'Applied'
) x
JOIN job j ON j.nama_job = x.job;

-- Skor kecocokan lamaran = skill wajib yang dimiliki / total skill wajib
UPDATE application a
JOIN (
    SELECT a2.id_application,
           ROUND(100 * SUM(us.nik IS NOT NULL) / COUNT(*), 2) AS skor
    FROM application a2
    JOIN job_skill js ON js.id_job = a2.id_job AND js.is_required = 1
    LEFT JOIN user_skill us ON us.nik = a2.nik AND us.id_skill = js.id_skill
    WHERE a2.cv_file LIKE 'dummy/%'
    GROUP BY a2.id_application
) x ON x.id_application = a.id_application
SET a.match_score = x.skor;

INSERT INTO candidate_stage_history (id_application, stage, status, notes, changed_at)
SELECT id_application, 'Applied', 'Applied', 'Lamaran dikirim (data dummy).', applied_at
FROM application WHERE cv_file LIKE 'dummy/%';

-- ---------------------------------------------------------------------
-- 4. Talent Pool baru
-- ---------------------------------------------------------------------
INSERT INTO talent_pool (nik, id_company, source_application, reason, status, added_at)
SELECT a.nik, 1, a.id_application, x.reason, x.st, x.tgl
FROM (
    SELECT 'dummy/cv_05.pdf' cv, 'Kemampuan Python dan machine learning kuat, kuota magang penuh.' reason, 'Available' st, '2026-02-25 10:00:00' tgl UNION ALL
    SELECT 'dummy/cv_07.pdf', 'Sertifikasi keamanan lengkap, disimpan untuk tim security baru.', 'Considered', '2026-03-10 09:00:00' UNION ALL
    SELECT 'dummy/cv_09.pdf', 'Pengalaman automation testing baik, menunggu headcount QA berikutnya.', 'Available', '2026-03-25 14:00:00' UNION ALL
    SELECT 'dummy/cv_11.pdf', 'Fundamental backend Laravel bagus, cocok untuk posisi full-time.', 'Available', '2026-04-20 11:00:00' UNION ALL
    SELECT 'dummy/cv_12.pdf', 'Analisis data dan Tableau sangat baik, batch Data Analyst sudah terisi.', 'Considered', '2026-04-30 13:00:00' UNION ALL
    SELECT 'dummy/cv_15.pdf', 'Pengalaman Docker dan Kubernetes, diprioritaskan saat ekspansi cloud.', 'Available', '2026-05-20 10:30:00' UNION ALL
    SELECT 'dummy/cv_19.pdf', 'Portofolio UI/UX kuat, disimpan untuk produk baru.', 'Available', '2026-06-15 15:00:00' UNION ALL
    SELECT 'dummy/cv_23.pdf', 'Komunikasi dan kepemimpinan baik, lebih cocok di tim people operations.', 'Available', '2026-07-25 09:00:00'
) x
JOIN application a ON a.cv_file = x.cv;

-- ---------------------------------------------------------------------
-- 5. Keluhan baru (Submitted / In Review = belum selesai)
-- ---------------------------------------------------------------------
INSERT INTO complaint (nik, subject, category, description, status, admin_response, created_at, resolved_at) VALUES
('3201012107000107', 'Status lamaran Data Analyst tidak berubah', 'Proses Seleksi',
 'Sudah tiga minggu status lamaran saya masih Applied. Apakah berkas saya sudah diperiksa?', 'Resolved',
 'Berkas Anda sudah kami review. Status akan diperbarui dalam 2 hari kerja.', '2026-02-02 09:10:00', '2026-02-04 10:00:00'),
('3471010101980113', 'Jadwal tes teknis bentrok dengan ujian kampus', 'Interview Schedule',
 'Tes teknis dijadwalkan bersamaan dengan ujian akhir saya. Bisakah dipindah ke minggu depan?', 'Closed',
 'Jadwal tes teknis sudah dipindah ke 12 Februari pukul 10.00 WIB.', '2026-02-05 13:00:00', '2026-02-06 09:00:00'),
('3273011209010109', 'Upload CV gagal terus', 'Website & Teknis',
 'Setiap mengunggah CV format PDF 3 MB muncul pesan error. Sudah dicoba di dua browser.', 'Resolved',
 'Batas ukuran file sudah dinaikkan menjadi 5 MB. Silakan coba unggah ulang.', '2026-02-06 20:15:00', '2026-02-07 08:30:00'),
('3374010311990111', 'Tidak menerima email undangan interview', 'Interview Schedule',
 'Di dashboard tertulis jadwal interview, tetapi saya tidak menerima email undangannya.', 'Resolved',
 'Undangan sudah dikirim ulang. Mohon cek folder spam juga.', '2026-02-25 10:40:00', '2026-02-25 15:00:00'),
('3578012404000116', 'Ingin mengetahui alasan penolakan', 'Proses Seleksi',
 'Saya ingin tahu bagian portofolio mana yang perlu diperbaiki agar bisa melamar lagi.', 'Closed',
 'Terima kasih. Masukan dari reviewer sudah kami kirim lewat email.', '2026-03-20 11:00:00', '2026-03-23 09:00:00'),
('3171010501990101', 'Tidak bisa reset password akun', 'Website & Teknis',
 'Link reset password yang dikirim ke email selalu kedaluwarsa saat dibuka.', 'Resolved',
 'Masa berlaku link reset diperpanjang menjadi 1 jam. Silakan coba lagi.', '2026-04-02 08:20:00', '2026-04-02 13:00:00'),
('3471011702010114', 'LoA belum diterima setelah dinyatakan lolos', 'Letter of Acceptance',
 'Saya dinyatakan lolos program magang, tetapi belum menerima Letter of Acceptance.', 'Resolved',
 'LoA sudah diterbitkan dan dapat diunduh dari dashboard pelamar.', '2026-05-15 09:00:00', '2026-05-16 10:00:00'),
('3172011103000103', 'Revisi tanggal mulai kerja di LoA', 'Letter of Acceptance',
 'Tanggal mulai kerja di LoA tertulis 1 Juni, sedangkan kesepakatan saat interview 15 Juni.', 'Closed',
 'LoA sudah direvisi dengan tanggal mulai 15 Juni 2026.', '2026-06-01 10:30:00', '2026-06-02 09:00:00'),
('3175011506990106', 'Halaman lowongan lambat dibuka', 'Website & Teknis',
 'Halaman detail lowongan butuh lebih dari 20 detik untuk terbuka di jaringan seluler.', 'Resolved',
 'Gambar di halaman lowongan sudah dioptimasi. Waktu muat sekarang di bawah 3 detik.', '2026-06-03 19:00:00', '2026-06-05 11:00:00'),
('3273011209010109', 'Tidak ada kabar hasil interview QA', 'Proses Seleksi',
 'Interview QA Automation sudah dua minggu lalu, tetapi belum ada pengumuman hasil.', 'In Review',
 NULL, '2026-07-02 10:00:00', NULL),
('3374011412000112', 'Pertanyaan program Management Trainee', 'Lainnya',
 'Apakah peserta Management Trainee akan dirotasi ke divisi di luar Software Engineering?', 'Resolved',
 'Ya, peserta MT dirotasi ke tiga divisi selama 12 bulan pertama.', '2026-07-20 14:00:00', '2026-07-21 09:00:00'),
('3201012107000107', 'Notifikasi email masuk ke spam', 'Website & Teknis',
 'Semua email dari SIREKA masuk ke folder spam sehingga saya hampir melewatkan jadwal tes.', 'Closed',
 'Konfigurasi domain email sudah diperbaiki agar tidak lagi masuk spam.', '2026-08-01 08:00:00', '2026-08-03 10:00:00'),
('3471010311010011', 'Meminta feedback penolakan Management Trainee', 'Proses Seleksi',
 'Saya ingin tahu tahap mana yang membuat saya tidak lolos program Management Trainee.', 'Closed',
 'Feedback dari panel interview sudah kami kirim melalui email.', '2026-08-22 09:30:00', '2026-08-25 10:00:00'),
('3173012004010104', 'Permintaan reschedule interview', 'Interview Schedule',
 'Saya sakit pada hari interview. Apakah bisa dijadwalkan ulang?', 'Resolved',
 'Interview dijadwalkan ulang ke 3 September pukul 13.00 WIB.', '2026-08-28 07:45:00', '2026-08-28 11:00:00'),
('3471010101980113', 'Link Google Meet interview tidak bisa dibuka', 'Interview Schedule',
 'Link Google Meet di email undangan menampilkan pesan meeting tidak ditemukan.', 'Resolved',
 'Link baru sudah dikirim dan sudah kami uji.', '2026-09-01 09:50:00', '2026-09-01 10:05:00'),
('3201011505990001', 'Dokumen onboarding belum lengkap', 'Letter of Acceptance',
 'Di LoA disebutkan ada lampiran kontrak kerja, tetapi lampirannya tidak ada.', 'In Review',
 NULL, '2026-09-15 13:00:00', NULL),
('3374010311990111', 'Berkas sertifikat tidak terbaca', 'Proses Seleksi',
 'Reviewer meminta sertifikat ulang padahal sudah saya unggah. Mohon dicek.', 'Submitted',
 NULL, '2026-09-20 16:00:00', NULL),
('3175011506990106', 'Kapan proses HR Review selesai?', 'Proses Seleksi',
 'Lamaran Talent Acquisition Specialist sudah dua minggu di tahap HR Review.', 'In Review',
 NULL, '2026-09-22 10:00:00', NULL),
('3273012510000110', 'Status Talent Pool tidak jelas', 'Lainnya',
 'Saya masuk Talent Pool sejak Maret. Apakah saya otomatis dipertimbangkan untuk lowongan baru?', 'Submitted',
 NULL, '2026-10-18 11:30:00', NULL),
('3171010702980102', 'Jadwal interview diubah mendadak', 'Interview Schedule',
 'Jadwal interview dipindah satu jam sebelum mulai tanpa pemberitahuan sebelumnya.', 'In Review',
 NULL, '2026-10-20 15:20:00', NULL),
('3578010603990115', 'Formulir lamaran error saat submit', 'Website & Teknis',
 'Saat klik kirim lamaran muncul halaman kosong, tetapi lamaran ternyata tetap tercatat.', 'Resolved',
 'Bug tampilan setelah submit sudah diperbaiki. Lamaran Anda tercatat dengan benar.', '2026-10-21 09:00:00', '2026-10-22 14:00:00'),
('3202010808980108', 'Tidak bisa unggah portofolio PDF besar', 'Website & Teknis',
 'Portofolio saya 12 MB dan selalu gagal diunggah. Apakah bisa lewat link Google Drive saja?', 'In Review',
 NULL, '2026-10-25 20:00:00', NULL),
('3471011702010114', 'Persyaratan internship People Analytics', 'Lainnya',
 'Apakah lulusan Matematika boleh melamar internship People Analytics?', 'Submitted',
 NULL, '2026-10-29 08:30:00', NULL),
('3276012803000009', 'Akun terkunci setelah salah password', 'Website & Teknis',
 'Akun saya terkunci setelah tiga kali salah memasukkan password.', 'Submitted',
 NULL, '2026-11-15 21:00:00', NULL),
('3172011910000012', 'Pertanyaan alur seleksi UI/UX', 'Proses Seleksi',
 'Apakah ada tes desain yang harus dikerjakan sebelum interview?', 'Submitted',
 NULL, '2026-11-18 10:00:00', NULL),
('3374011807980010', 'Konfirmasi jadwal portfolio review', 'Interview Schedule',
 'Saya belum menerima jadwal sesi portfolio review untuk posisi UI/UX.', 'Submitted',
 NULL, '2026-11-20 13:45:00', NULL);
