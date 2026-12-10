-- =====================================================================
-- Data dummy OLAP SIREKA (sireka_db, struktur 14 tabel), tahun 2025 dan 2026
-- Jalankan SETELAH database.sql. Setelah itu jalankan SIREKA_DW_Main.kjb.
--
-- Isi: 18 lowongan baru (tiap divisi punya 4 tipe program), 96 pelamar (@dummy.sireka.id, password user123),
--      326 lamaran, 20 kandidat talent pool, 70 keluhan.
-- Setiap kombinasi tahun, kuartal, divisi, dan tipe program berisi data di ketiga DW.
-- Aman dijalankan ulang. Dibuat otomatis dengan seed acak tetap, jadi isinya selalu sama.
-- =====================================================================
USE `sireka_db`;

DELETE FROM user_all WHERE email LIKE '%@dummy.sireka.id';
DELETE FROM job WHERE nama_job IN ('Talent Acquisition Specialist', 'Internship People Analytics', 'PKL Web Developer Junior', 'Management Trainee - Data & AI', 'PKL Data Entry & Analisis', 'Internship Cloud Engineer', 'Management Trainee - Cloud Operations', 'Internship Security Analyst', 'Management Trainee - Cyber Governance', 'PKL Keamanan Jaringan', 'Internship UI/UX Designer', 'Management Trainee - Product Management', 'PKL Desain Antarmuka', 'Internship QA Tester', 'Management Trainee - Quality Engineering', 'PKL Software Tester', 'Management Trainee - People Operations', 'PKL Administrasi People Ops');

-- 1. Lowongan baru
INSERT INTO job (id_division, pic_nik, nama_job, job_type, durasi_bulan, deskripsi, requirements, responsibilities, min_pendidikan, experience_requirement, salary_min, salary_max, sistem_kerja, deadline, status) VALUES
(7, '3171019999000007', 'Talent Acquisition Specialist', 'Kerja', NULL, 'Lowongan Talent Acquisition Specialist untuk mendukung kebutuhan divisi.', 'Memenuhi skill wajib dan bersedia mengikuti proses seleksi.', 'Mendukung pekerjaan tim sesuai bidang divisi.', 'S1', '1-2 Tahun', 8000000, 12000000, 'Hybrid', '2026-12-31', 'Open'),
(7, '3171012503880002', 'Internship People Analytics', 'Magang', 6, 'Lowongan Internship People Analytics untuk mendukung kebutuhan divisi.', 'Memenuhi skill wajib dan bersedia mengikuti proses seleksi.', 'Mendukung pekerjaan tim sesuai bidang divisi.', 'D3', 'Fresh Graduate', 3000000, 4000000, 'Hybrid', '2026-12-31', 'Open'),
(1, '3171019999000006', 'PKL Web Developer Junior', 'PKL', 4, 'Lowongan PKL Web Developer Junior untuk mendukung kebutuhan divisi.', 'Memenuhi skill wajib dan bersedia mengikuti proses seleksi.', 'Mendukung pekerjaan tim sesuai bidang divisi.', 'SMA/SMK', 'Tanpa pengalaman', 1000000, 1500000, 'Hybrid', '2026-12-31', 'Open'),
(2, '3171012503880002', 'Management Trainee - Data & AI', 'Management Trainee', NULL, 'Lowongan Management Trainee - Data & AI untuk mendukung kebutuhan divisi.', 'Memenuhi skill wajib dan bersedia mengikuti proses seleksi.', 'Mendukung pekerjaan tim sesuai bidang divisi.', 'S1', 'Fresh Graduate', 6000000, 8000000, 'Onsite', '2026-12-31', 'Open'),
(2, '3171012503880002', 'PKL Data Entry & Analisis', 'PKL', 4, 'Lowongan PKL Data Entry & Analisis untuk mendukung kebutuhan divisi.', 'Memenuhi skill wajib dan bersedia mengikuti proses seleksi.', 'Mendukung pekerjaan tim sesuai bidang divisi.', 'SMA/SMK', 'Tanpa pengalaman', 1000000, 1500000, 'Onsite', '2026-12-31', 'Open'),
(3, '3171019999000006', 'Internship Cloud Engineer', 'Magang', 6, 'Lowongan Internship Cloud Engineer untuk mendukung kebutuhan divisi.', 'Memenuhi skill wajib dan bersedia mengikuti proses seleksi.', 'Mendukung pekerjaan tim sesuai bidang divisi.', 'D3', 'Fresh Graduate', 3000000, 4000000, 'Hybrid', '2026-12-31', 'Open'),
(3, '3171012503880002', 'Management Trainee - Cloud Operations', 'Management Trainee', NULL, 'Lowongan Management Trainee - Cloud Operations untuk mendukung kebutuhan divisi.', 'Memenuhi skill wajib dan bersedia mengikuti proses seleksi.', 'Mendukung pekerjaan tim sesuai bidang divisi.', 'S1', 'Fresh Graduate', 6000000, 8000000, 'Onsite', '2026-12-31', 'Open'),
(4, '3171012301900001', 'Internship Security Analyst', 'Magang', 6, 'Lowongan Internship Security Analyst untuk mendukung kebutuhan divisi.', 'Memenuhi skill wajib dan bersedia mengikuti proses seleksi.', 'Mendukung pekerjaan tim sesuai bidang divisi.', 'D3', 'Fresh Graduate', 3000000, 4000000, 'Onsite', '2026-12-31', 'Open'),
(4, '3171012301900001', 'Management Trainee - Cyber Governance', 'Management Trainee', NULL, 'Lowongan Management Trainee - Cyber Governance untuk mendukung kebutuhan divisi.', 'Memenuhi skill wajib dan bersedia mengikuti proses seleksi.', 'Mendukung pekerjaan tim sesuai bidang divisi.', 'S1', 'Fresh Graduate', 6000000, 8000000, 'Onsite', '2026-12-31', 'Open'),
(4, '3171012503880002', 'PKL Keamanan Jaringan', 'PKL', 4, 'Lowongan PKL Keamanan Jaringan untuk mendukung kebutuhan divisi.', 'Memenuhi skill wajib dan bersedia mengikuti proses seleksi.', 'Mendukung pekerjaan tim sesuai bidang divisi.', 'SMA/SMK', 'Tanpa pengalaman', 1000000, 1500000, 'Onsite', '2026-12-31', 'Open'),
(5, '3171012503880002', 'Internship UI/UX Designer', 'Magang', 6, 'Lowongan Internship UI/UX Designer untuk mendukung kebutuhan divisi.', 'Memenuhi skill wajib dan bersedia mengikuti proses seleksi.', 'Mendukung pekerjaan tim sesuai bidang divisi.', 'D3', 'Fresh Graduate', 3000000, 4000000, 'Onsite', '2026-12-31', 'Open'),
(5, '3171019999000006', 'Management Trainee - Product Management', 'Management Trainee', NULL, 'Lowongan Management Trainee - Product Management untuk mendukung kebutuhan divisi.', 'Memenuhi skill wajib dan bersedia mengikuti proses seleksi.', 'Mendukung pekerjaan tim sesuai bidang divisi.', 'S1', 'Fresh Graduate', 6000000, 8000000, 'Hybrid', '2026-12-31', 'Open'),
(5, '3171012503880002', 'PKL Desain Antarmuka', 'PKL', 4, 'Lowongan PKL Desain Antarmuka untuk mendukung kebutuhan divisi.', 'Memenuhi skill wajib dan bersedia mengikuti proses seleksi.', 'Mendukung pekerjaan tim sesuai bidang divisi.', 'SMA/SMK', 'Tanpa pengalaman', 1000000, 1500000, 'Hybrid', '2026-12-31', 'Open'),
(6, '3171012301900001', 'Internship QA Tester', 'Magang', 6, 'Lowongan Internship QA Tester untuk mendukung kebutuhan divisi.', 'Memenuhi skill wajib dan bersedia mengikuti proses seleksi.', 'Mendukung pekerjaan tim sesuai bidang divisi.', 'D3', 'Fresh Graduate', 3000000, 4000000, 'Onsite', '2026-12-31', 'Open'),
(6, '3171012301900001', 'Management Trainee - Quality Engineering', 'Management Trainee', NULL, 'Lowongan Management Trainee - Quality Engineering untuk mendukung kebutuhan divisi.', 'Memenuhi skill wajib dan bersedia mengikuti proses seleksi.', 'Mendukung pekerjaan tim sesuai bidang divisi.', 'S1', 'Fresh Graduate', 6000000, 8000000, 'Hybrid', '2026-12-31', 'Open'),
(6, '3171019999000007', 'PKL Software Tester', 'PKL', 4, 'Lowongan PKL Software Tester untuk mendukung kebutuhan divisi.', 'Memenuhi skill wajib dan bersedia mengikuti proses seleksi.', 'Mendukung pekerjaan tim sesuai bidang divisi.', 'SMA/SMK', 'Tanpa pengalaman', 1000000, 1500000, 'Onsite', '2026-12-31', 'Open'),
(7, '3171012301900001', 'Management Trainee - People Operations', 'Management Trainee', NULL, 'Lowongan Management Trainee - People Operations untuk mendukung kebutuhan divisi.', 'Memenuhi skill wajib dan bersedia mengikuti proses seleksi.', 'Mendukung pekerjaan tim sesuai bidang divisi.', 'S1', 'Fresh Graduate', 6000000, 8000000, 'Onsite', '2026-12-31', 'Open'),
(7, '3171012503880002', 'PKL Administrasi People Ops', 'PKL', 4, 'Lowongan PKL Administrasi People Ops untuk mendukung kebutuhan divisi.', 'Memenuhi skill wajib dan bersedia mengikuti proses seleksi.', 'Mendukung pekerjaan tim sesuai bidang divisi.', 'SMA/SMK', 'Tanpa pengalaman', 1000000, 1500000, 'Hybrid', '2026-12-31', 'Open');
INSERT INTO job_skill (id_job, id_skill, is_required) SELECT j.id_job, s.id_skill, 1 FROM job j JOIN skill s ON s.nama_skill IN ('Public Speaking & Tech Pitch', 'Excel & Analytics', 'Leadership & Agile/Scrum') WHERE j.nama_job = 'Talent Acquisition Specialist';
INSERT INTO job_skill (id_job, id_skill, is_required) SELECT j.id_job, s.id_skill, 1 FROM job j JOIN skill s ON s.nama_skill IN ('Excel & Analytics', 'Data Analysis & Tableau', 'SQL') WHERE j.nama_job = 'Internship People Analytics';
INSERT INTO job_skill (id_job, id_skill, is_required) SELECT j.id_job, s.id_skill, 1 FROM job j JOIN skill s ON s.nama_skill IN ('Git & Version Control', 'JavaScript & TypeScript') WHERE j.nama_job = 'PKL Web Developer Junior';
INSERT INTO job_skill (id_job, id_skill, is_required) SELECT j.id_job, s.id_skill, 1 FROM job j JOIN skill s ON s.nama_skill IN ('Python', 'SQL', 'Leadership & Agile/Scrum') WHERE j.nama_job = 'Management Trainee - Data & AI';
INSERT INTO job_skill (id_job, id_skill, is_required) SELECT j.id_job, s.id_skill, 1 FROM job j JOIN skill s ON s.nama_skill IN ('Excel & Analytics', 'SQL') WHERE j.nama_job = 'PKL Data Entry & Analisis';
INSERT INTO job_skill (id_job, id_skill, is_required) SELECT j.id_job, s.id_skill, 1 FROM job j JOIN skill s ON s.nama_skill IN ('Linux System Administration', 'Docker & Kubernetes') WHERE j.nama_job = 'Internship Cloud Engineer';
INSERT INTO job_skill (id_job, id_skill, is_required) SELECT j.id_job, s.id_skill, 1 FROM job j JOIN skill s ON s.nama_skill IN ('Leadership & Agile/Scrum', 'Linux System Administration') WHERE j.nama_job = 'Management Trainee - Cloud Operations';
INSERT INTO job_skill (id_job, id_skill, is_required) SELECT j.id_job, s.id_skill, 1 FROM job j JOIN skill s ON s.nama_skill IN ('Cybersecurity & Ethical Hacking', 'Linux System Administration') WHERE j.nama_job = 'Internship Security Analyst';
INSERT INTO job_skill (id_job, id_skill, is_required) SELECT j.id_job, s.id_skill, 1 FROM job j JOIN skill s ON s.nama_skill IN ('Leadership & Agile/Scrum', 'Cybersecurity & Ethical Hacking') WHERE j.nama_job = 'Management Trainee - Cyber Governance';
INSERT INTO job_skill (id_job, id_skill, is_required) SELECT j.id_job, s.id_skill, 1 FROM job j JOIN skill s ON s.nama_skill IN ('Linux System Administration', 'Cybersecurity & Ethical Hacking') WHERE j.nama_job = 'PKL Keamanan Jaringan';
INSERT INTO job_skill (id_job, id_skill, is_required) SELECT j.id_job, s.id_skill, 1 FROM job j JOIN skill s ON s.nama_skill IN ('UI/UX Design & Figma', 'Public Speaking & Tech Pitch') WHERE j.nama_job = 'Internship UI/UX Designer';
INSERT INTO job_skill (id_job, id_skill, is_required) SELECT j.id_job, s.id_skill, 1 FROM job j JOIN skill s ON s.nama_skill IN ('Leadership & Agile/Scrum', 'Public Speaking & Tech Pitch') WHERE j.nama_job = 'Management Trainee - Product Management';
INSERT INTO job_skill (id_job, id_skill, is_required) SELECT j.id_job, s.id_skill, 1 FROM job j JOIN skill s ON s.nama_skill IN ('UI/UX Design & Figma') WHERE j.nama_job = 'PKL Desain Antarmuka';
INSERT INTO job_skill (id_job, id_skill, is_required) SELECT j.id_job, s.id_skill, 1 FROM job j JOIN skill s ON s.nama_skill IN ('Automated Testing (Selenium/Cypress)', 'SQL') WHERE j.nama_job = 'Internship QA Tester';
INSERT INTO job_skill (id_job, id_skill, is_required) SELECT j.id_job, s.id_skill, 1 FROM job j JOIN skill s ON s.nama_skill IN ('Leadership & Agile/Scrum', 'Automated Testing (Selenium/Cypress)') WHERE j.nama_job = 'Management Trainee - Quality Engineering';
INSERT INTO job_skill (id_job, id_skill, is_required) SELECT j.id_job, s.id_skill, 1 FROM job j JOIN skill s ON s.nama_skill IN ('Automated Testing (Selenium/Cypress)', 'Git & Version Control') WHERE j.nama_job = 'PKL Software Tester';
INSERT INTO job_skill (id_job, id_skill, is_required) SELECT j.id_job, s.id_skill, 1 FROM job j JOIN skill s ON s.nama_skill IN ('Leadership & Agile/Scrum', 'Excel & Analytics') WHERE j.nama_job = 'Management Trainee - People Operations';
INSERT INTO job_skill (id_job, id_skill, is_required) SELECT j.id_job, s.id_skill, 1 FROM job j JOIN skill s ON s.nama_skill IN ('Excel & Analytics', 'Public Speaking & Tech Pitch') WHERE j.nama_job = 'PKL Administrasi People Ops';

-- 2. Pelamar dummy
INSERT INTO user_all (nik, nama, email, password, no_telepon, role) VALUES
('3601010000000001', 'Rina Marlina', 'rina.marlina@dummy.sireka.id', '$2y$12$Fr70W3R5fPZqOdTmGC1NPOCdgM2QjK7qnh6QhiwcXKe2CVGdgxhQi', '081230000000', 'user'),
('3601010000000002', 'Yoga Kusuma', 'yoga.kusuma@dummy.sireka.id', '$2y$12$Fr70W3R5fPZqOdTmGC1NPOCdgM2QjK7qnh6QhiwcXKe2CVGdgxhQi', '081230000001', 'user'),
('3601010000000003', 'Dimas Santoso', 'dimas.santoso@dummy.sireka.id', '$2y$12$Fr70W3R5fPZqOdTmGC1NPOCdgM2QjK7qnh6QhiwcXKe2CVGdgxhQi', '081230000002', 'user'),
('3601010000000004', 'Putri Savitri', 'putri.savitri@dummy.sireka.id', '$2y$12$Fr70W3R5fPZqOdTmGC1NPOCdgM2QjK7qnh6QhiwcXKe2CVGdgxhQi', '081230000003', 'user'),
('3601010000000005', 'Fajar Setiawan', 'fajar.setiawan@dummy.sireka.id', '$2y$12$Fr70W3R5fPZqOdTmGC1NPOCdgM2QjK7qnh6QhiwcXKe2CVGdgxhQi', '081230000004', 'user'),
('3601010000000006', 'Intan Permata', 'intan.permata@dummy.sireka.id', '$2y$12$Fr70W3R5fPZqOdTmGC1NPOCdgM2QjK7qnh6QhiwcXKe2CVGdgxhQi', '081230000005', 'user'),
('3601010000000007', 'Arif Ramadhan', 'arif.ramadhan@dummy.sireka.id', '$2y$12$Fr70W3R5fPZqOdTmGC1NPOCdgM2QjK7qnh6QhiwcXKe2CVGdgxhQi', '081230000006', 'user'),
('3601010000000008', 'Melati Prasetyo', 'melati.prasetyo@dummy.sireka.id', '$2y$12$Fr70W3R5fPZqOdTmGC1NPOCdgM2QjK7qnh6QhiwcXKe2CVGdgxhQi', '081230000007', 'user'),
('3601010000000009', 'Bagas Putra', 'bagas.putra@dummy.sireka.id', '$2y$12$Fr70W3R5fPZqOdTmGC1NPOCdgM2QjK7qnh6QhiwcXKe2CVGdgxhQi', '081230000008', 'user'),
('3601010000000010', 'Sarah Lestari', 'sarah.lestari@dummy.sireka.id', '$2y$12$Fr70W3R5fPZqOdTmGC1NPOCdgM2QjK7qnh6QhiwcXKe2CVGdgxhQi', '081230000009', 'user'),
('3601010000000011', 'Hendra Wijaya', 'hendra.wijaya@dummy.sireka.id', '$2y$12$Fr70W3R5fPZqOdTmGC1NPOCdgM2QjK7qnh6QhiwcXKe2CVGdgxhQi', '081230000010', 'user'),
('3601010000000012', 'Laila Aryasatya', 'laila.aryasatya@dummy.sireka.id', '$2y$12$Fr70W3R5fPZqOdTmGC1NPOCdgM2QjK7qnh6QhiwcXKe2CVGdgxhQi', '081230000011', 'user'),
('3601010000000013', 'Galih Gunawan', 'galih.gunawan@dummy.sireka.id', '$2y$12$Fr70W3R5fPZqOdTmGC1NPOCdgM2QjK7qnh6QhiwcXKe2CVGdgxhQi', '081230000012', 'user'),
('3601010000000014', 'Nabila Pratama', 'nabila.pratama@dummy.sireka.id', '$2y$12$Fr70W3R5fPZqOdTmGC1NPOCdgM2QjK7qnh6QhiwcXKe2CVGdgxhQi', '081230000013', 'user'),
('3601010000000015', 'Teguh Saputra', 'teguh.saputra@dummy.sireka.id', '$2y$12$Fr70W3R5fPZqOdTmGC1NPOCdgM2QjK7qnh6QhiwcXKe2CVGdgxhQi', '081230000014', 'user'),
('3601010000000016', 'Vania Larasati', 'vania.larasati@dummy.sireka.id', '$2y$12$Fr70W3R5fPZqOdTmGC1NPOCdgM2QjK7qnh6QhiwcXKe2CVGdgxhQi', '081230000015', 'user'),
('3601010000000017', 'Rangga Hakim', 'rangga.hakim@dummy.sireka.id', '$2y$12$Fr70W3R5fPZqOdTmGC1NPOCdgM2QjK7qnh6QhiwcXKe2CVGdgxhQi', '081230000016', 'user'),
('3601010000000018', 'Citra Wibowo', 'citra.wibowo@dummy.sireka.id', '$2y$12$Fr70W3R5fPZqOdTmGC1NPOCdgM2QjK7qnh6QhiwcXKe2CVGdgxhQi', '081230000017', 'user'),
('3601010000000019', 'Bima Hidayat', 'bima.hidayat@dummy.sireka.id', '$2y$12$Fr70W3R5fPZqOdTmGC1NPOCdgM2QjK7qnh6QhiwcXKe2CVGdgxhQi', '081230000018', 'user'),
('3601010000000020', 'Dewi Khairunnisa', 'dewi.khairunnisa@dummy.sireka.id', '$2y$12$Fr70W3R5fPZqOdTmGC1NPOCdgM2QjK7qnh6QhiwcXKe2CVGdgxhQi', '081230000019', 'user'),
('3601010000000021', 'Eko Maulana', 'eko.maulana@dummy.sireka.id', '$2y$12$Fr70W3R5fPZqOdTmGC1NPOCdgM2QjK7qnh6QhiwcXKe2CVGdgxhQi', '081230000020', 'user'),
('3601010000000022', 'Farhan Rahma', 'farhan.rahma@dummy.sireka.id', '$2y$12$Fr70W3R5fPZqOdTmGC1NPOCdgM2QjK7qnh6QhiwcXKe2CVGdgxhQi', '081230000021', 'user'),
('3601010000000023', 'Gita Nugroho', 'gita.nugroho@dummy.sireka.id', '$2y$12$Fr70W3R5fPZqOdTmGC1NPOCdgM2QjK7qnh6QhiwcXKe2CVGdgxhQi', '081230000022', 'user'),
('3601010000000024', 'Hafiz Fitriani', 'hafiz.fitriani@dummy.sireka.id', '$2y$12$Fr70W3R5fPZqOdTmGC1NPOCdgM2QjK7qnh6QhiwcXKe2CVGdgxhQi', '081230000023', 'user'),
('3601010000000025', 'Indra Anggraini', 'indra.anggraini@dummy.sireka.id', '$2y$12$Fr70W3R5fPZqOdTmGC1NPOCdgM2QjK7qnh6QhiwcXKe2CVGdgxhQi', '081230000024', 'user'),
('3601010000000026', 'Jihan Susanto', 'jihan.susanto@dummy.sireka.id', '$2y$12$Fr70W3R5fPZqOdTmGC1NPOCdgM2QjK7qnh6QhiwcXKe2CVGdgxhQi', '081230000025', 'user'),
('3601010000000027', 'Kevin Aditya', 'kevin.aditya@dummy.sireka.id', '$2y$12$Fr70W3R5fPZqOdTmGC1NPOCdgM2QjK7qnh6QhiwcXKe2CVGdgxhQi', '081230000026', 'user'),
('3601010000000028', 'Lutfi Amelia', 'lutfi.amelia@dummy.sireka.id', '$2y$12$Fr70W3R5fPZqOdTmGC1NPOCdgM2QjK7qnh6QhiwcXKe2CVGdgxhQi', '081230000027', 'user'),
('3601010000000029', 'Mira Maharani', 'mira.maharani@dummy.sireka.id', '$2y$12$Fr70W3R5fPZqOdTmGC1NPOCdgM2QjK7qnh6QhiwcXKe2CVGdgxhQi', '081230000028', 'user'),
('3601010000000030', 'Nanda Utami', 'nanda.utami@dummy.sireka.id', '$2y$12$Fr70W3R5fPZqOdTmGC1NPOCdgM2QjK7qnh6QhiwcXKe2CVGdgxhQi', '081230000029', 'user'),
('3601010000000031', 'Oki Marlina', 'oki.marlina@dummy.sireka.id', '$2y$12$Fr70W3R5fPZqOdTmGC1NPOCdgM2QjK7qnh6QhiwcXKe2CVGdgxhQi', '081230000030', 'user'),
('3601010000000032', 'Pratiwi Kusuma', 'pratiwi.kusuma@dummy.sireka.id', '$2y$12$Fr70W3R5fPZqOdTmGC1NPOCdgM2QjK7qnh6QhiwcXKe2CVGdgxhQi', '081230000031', 'user'),
('3601010000000033', 'Reza Santoso', 'reza.santoso@dummy.sireka.id', '$2y$12$Fr70W3R5fPZqOdTmGC1NPOCdgM2QjK7qnh6QhiwcXKe2CVGdgxhQi', '081230000032', 'user'),
('3601010000000034', 'Salsa Savitri', 'salsa.savitri@dummy.sireka.id', '$2y$12$Fr70W3R5fPZqOdTmGC1NPOCdgM2QjK7qnh6QhiwcXKe2CVGdgxhQi', '081230000033', 'user'),
('3601010000000035', 'Tio Setiawan', 'tio.setiawan@dummy.sireka.id', '$2y$12$Fr70W3R5fPZqOdTmGC1NPOCdgM2QjK7qnh6QhiwcXKe2CVGdgxhQi', '081230000034', 'user'),
('3601010000000036', 'Umar Permata', 'umar.permata@dummy.sireka.id', '$2y$12$Fr70W3R5fPZqOdTmGC1NPOCdgM2QjK7qnh6QhiwcXKe2CVGdgxhQi', '081230000035', 'user'),
('3601010000000037', 'Vira Ramadhan', 'vira.ramadhan@dummy.sireka.id', '$2y$12$Fr70W3R5fPZqOdTmGC1NPOCdgM2QjK7qnh6QhiwcXKe2CVGdgxhQi', '081230000036', 'user'),
('3601010000000038', 'Wahyu Prasetyo', 'wahyu.prasetyo@dummy.sireka.id', '$2y$12$Fr70W3R5fPZqOdTmGC1NPOCdgM2QjK7qnh6QhiwcXKe2CVGdgxhQi', '081230000037', 'user'),
('3601010000000039', 'Yuni Putra', 'yuni.putra@dummy.sireka.id', '$2y$12$Fr70W3R5fPZqOdTmGC1NPOCdgM2QjK7qnh6QhiwcXKe2CVGdgxhQi', '081230000038', 'user'),
('3601010000000040', 'Zaki Lestari', 'zaki.lestari@dummy.sireka.id', '$2y$12$Fr70W3R5fPZqOdTmGC1NPOCdgM2QjK7qnh6QhiwcXKe2CVGdgxhQi', '081230000039', 'user'),
('3601010000000041', 'Rina Savitri', 'rina.savitri@dummy.sireka.id', '$2y$12$Fr70W3R5fPZqOdTmGC1NPOCdgM2QjK7qnh6QhiwcXKe2CVGdgxhQi', '081230000040', 'user'),
('3601010000000042', 'Yoga Setiawan', 'yoga.setiawan@dummy.sireka.id', '$2y$12$Fr70W3R5fPZqOdTmGC1NPOCdgM2QjK7qnh6QhiwcXKe2CVGdgxhQi', '081230000041', 'user'),
('3601010000000043', 'Dimas Permata', 'dimas.permata@dummy.sireka.id', '$2y$12$Fr70W3R5fPZqOdTmGC1NPOCdgM2QjK7qnh6QhiwcXKe2CVGdgxhQi', '081230000042', 'user'),
('3601010000000044', 'Putri Ramadhan', 'putri.ramadhan@dummy.sireka.id', '$2y$12$Fr70W3R5fPZqOdTmGC1NPOCdgM2QjK7qnh6QhiwcXKe2CVGdgxhQi', '081230000043', 'user'),
('3601010000000045', 'Fajar Prasetyo', 'fajar.prasetyo@dummy.sireka.id', '$2y$12$Fr70W3R5fPZqOdTmGC1NPOCdgM2QjK7qnh6QhiwcXKe2CVGdgxhQi', '081230000044', 'user'),
('3601010000000046', 'Intan Putra', 'intan.putra@dummy.sireka.id', '$2y$12$Fr70W3R5fPZqOdTmGC1NPOCdgM2QjK7qnh6QhiwcXKe2CVGdgxhQi', '081230000045', 'user'),
('3601010000000047', 'Arif Lestari', 'arif.lestari@dummy.sireka.id', '$2y$12$Fr70W3R5fPZqOdTmGC1NPOCdgM2QjK7qnh6QhiwcXKe2CVGdgxhQi', '081230000046', 'user'),
('3601010000000048', 'Melati Wijaya', 'melati.wijaya@dummy.sireka.id', '$2y$12$Fr70W3R5fPZqOdTmGC1NPOCdgM2QjK7qnh6QhiwcXKe2CVGdgxhQi', '081230000047', 'user'),
('3601010000000049', 'Bagas Aryasatya', 'bagas.aryasatya@dummy.sireka.id', '$2y$12$Fr70W3R5fPZqOdTmGC1NPOCdgM2QjK7qnh6QhiwcXKe2CVGdgxhQi', '081230000048', 'user'),
('3601010000000050', 'Sarah Gunawan', 'sarah.gunawan@dummy.sireka.id', '$2y$12$Fr70W3R5fPZqOdTmGC1NPOCdgM2QjK7qnh6QhiwcXKe2CVGdgxhQi', '081230000049', 'user'),
('3601010000000051', 'Hendra Pratama', 'hendra.pratama@dummy.sireka.id', '$2y$12$Fr70W3R5fPZqOdTmGC1NPOCdgM2QjK7qnh6QhiwcXKe2CVGdgxhQi', '081230000050', 'user'),
('3601010000000052', 'Laila Saputra', 'laila.saputra@dummy.sireka.id', '$2y$12$Fr70W3R5fPZqOdTmGC1NPOCdgM2QjK7qnh6QhiwcXKe2CVGdgxhQi', '081230000051', 'user'),
('3601010000000053', 'Galih Larasati', 'galih.larasati@dummy.sireka.id', '$2y$12$Fr70W3R5fPZqOdTmGC1NPOCdgM2QjK7qnh6QhiwcXKe2CVGdgxhQi', '081230000052', 'user'),
('3601010000000054', 'Nabila Hakim', 'nabila.hakim@dummy.sireka.id', '$2y$12$Fr70W3R5fPZqOdTmGC1NPOCdgM2QjK7qnh6QhiwcXKe2CVGdgxhQi', '081230000053', 'user'),
('3601010000000055', 'Teguh Wibowo', 'teguh.wibowo@dummy.sireka.id', '$2y$12$Fr70W3R5fPZqOdTmGC1NPOCdgM2QjK7qnh6QhiwcXKe2CVGdgxhQi', '081230000054', 'user'),
('3601010000000056', 'Vania Hidayat', 'vania.hidayat@dummy.sireka.id', '$2y$12$Fr70W3R5fPZqOdTmGC1NPOCdgM2QjK7qnh6QhiwcXKe2CVGdgxhQi', '081230000055', 'user'),
('3601010000000057', 'Rangga Khairunnisa', 'rangga.khairunnisa@dummy.sireka.id', '$2y$12$Fr70W3R5fPZqOdTmGC1NPOCdgM2QjK7qnh6QhiwcXKe2CVGdgxhQi', '081230000056', 'user'),
('3601010000000058', 'Citra Maulana', 'citra.maulana@dummy.sireka.id', '$2y$12$Fr70W3R5fPZqOdTmGC1NPOCdgM2QjK7qnh6QhiwcXKe2CVGdgxhQi', '081230000057', 'user'),
('3601010000000059', 'Bima Rahma', 'bima.rahma@dummy.sireka.id', '$2y$12$Fr70W3R5fPZqOdTmGC1NPOCdgM2QjK7qnh6QhiwcXKe2CVGdgxhQi', '081230000058', 'user'),
('3601010000000060', 'Dewi Nugroho', 'dewi.nugroho@dummy.sireka.id', '$2y$12$Fr70W3R5fPZqOdTmGC1NPOCdgM2QjK7qnh6QhiwcXKe2CVGdgxhQi', '081230000059', 'user'),
('3601010000000061', 'Eko Fitriani', 'eko.fitriani@dummy.sireka.id', '$2y$12$Fr70W3R5fPZqOdTmGC1NPOCdgM2QjK7qnh6QhiwcXKe2CVGdgxhQi', '081230000060', 'user'),
('3601010000000062', 'Farhan Anggraini', 'farhan.anggraini@dummy.sireka.id', '$2y$12$Fr70W3R5fPZqOdTmGC1NPOCdgM2QjK7qnh6QhiwcXKe2CVGdgxhQi', '081230000061', 'user'),
('3601010000000063', 'Gita Susanto', 'gita.susanto@dummy.sireka.id', '$2y$12$Fr70W3R5fPZqOdTmGC1NPOCdgM2QjK7qnh6QhiwcXKe2CVGdgxhQi', '081230000062', 'user'),
('3601010000000064', 'Hafiz Aditya', 'hafiz.aditya@dummy.sireka.id', '$2y$12$Fr70W3R5fPZqOdTmGC1NPOCdgM2QjK7qnh6QhiwcXKe2CVGdgxhQi', '081230000063', 'user'),
('3601010000000065', 'Indra Amelia', 'indra.amelia@dummy.sireka.id', '$2y$12$Fr70W3R5fPZqOdTmGC1NPOCdgM2QjK7qnh6QhiwcXKe2CVGdgxhQi', '081230000064', 'user'),
('3601010000000066', 'Jihan Maharani', 'jihan.maharani@dummy.sireka.id', '$2y$12$Fr70W3R5fPZqOdTmGC1NPOCdgM2QjK7qnh6QhiwcXKe2CVGdgxhQi', '081230000065', 'user'),
('3601010000000067', 'Kevin Utami', 'kevin.utami@dummy.sireka.id', '$2y$12$Fr70W3R5fPZqOdTmGC1NPOCdgM2QjK7qnh6QhiwcXKe2CVGdgxhQi', '081230000066', 'user'),
('3601010000000068', 'Lutfi Marlina', 'lutfi.marlina@dummy.sireka.id', '$2y$12$Fr70W3R5fPZqOdTmGC1NPOCdgM2QjK7qnh6QhiwcXKe2CVGdgxhQi', '081230000067', 'user'),
('3601010000000069', 'Mira Kusuma', 'mira.kusuma@dummy.sireka.id', '$2y$12$Fr70W3R5fPZqOdTmGC1NPOCdgM2QjK7qnh6QhiwcXKe2CVGdgxhQi', '081230000068', 'user'),
('3601010000000070', 'Nanda Santoso', 'nanda.santoso@dummy.sireka.id', '$2y$12$Fr70W3R5fPZqOdTmGC1NPOCdgM2QjK7qnh6QhiwcXKe2CVGdgxhQi', '081230000069', 'user'),
('3601010000000071', 'Oki Savitri', 'oki.savitri@dummy.sireka.id', '$2y$12$Fr70W3R5fPZqOdTmGC1NPOCdgM2QjK7qnh6QhiwcXKe2CVGdgxhQi', '081230000070', 'user'),
('3601010000000072', 'Pratiwi Setiawan', 'pratiwi.setiawan@dummy.sireka.id', '$2y$12$Fr70W3R5fPZqOdTmGC1NPOCdgM2QjK7qnh6QhiwcXKe2CVGdgxhQi', '081230000071', 'user'),
('3601010000000073', 'Reza Permata', 'reza.permata@dummy.sireka.id', '$2y$12$Fr70W3R5fPZqOdTmGC1NPOCdgM2QjK7qnh6QhiwcXKe2CVGdgxhQi', '081230000072', 'user'),
('3601010000000074', 'Salsa Ramadhan', 'salsa.ramadhan@dummy.sireka.id', '$2y$12$Fr70W3R5fPZqOdTmGC1NPOCdgM2QjK7qnh6QhiwcXKe2CVGdgxhQi', '081230000073', 'user'),
('3601010000000075', 'Tio Prasetyo', 'tio.prasetyo@dummy.sireka.id', '$2y$12$Fr70W3R5fPZqOdTmGC1NPOCdgM2QjK7qnh6QhiwcXKe2CVGdgxhQi', '081230000074', 'user'),
('3601010000000076', 'Umar Putra', 'umar.putra@dummy.sireka.id', '$2y$12$Fr70W3R5fPZqOdTmGC1NPOCdgM2QjK7qnh6QhiwcXKe2CVGdgxhQi', '081230000075', 'user'),
('3601010000000077', 'Vira Lestari', 'vira.lestari@dummy.sireka.id', '$2y$12$Fr70W3R5fPZqOdTmGC1NPOCdgM2QjK7qnh6QhiwcXKe2CVGdgxhQi', '081230000076', 'user'),
('3601010000000078', 'Wahyu Wijaya', 'wahyu.wijaya@dummy.sireka.id', '$2y$12$Fr70W3R5fPZqOdTmGC1NPOCdgM2QjK7qnh6QhiwcXKe2CVGdgxhQi', '081230000077', 'user'),
('3601010000000079', 'Yuni Aryasatya', 'yuni.aryasatya@dummy.sireka.id', '$2y$12$Fr70W3R5fPZqOdTmGC1NPOCdgM2QjK7qnh6QhiwcXKe2CVGdgxhQi', '081230000078', 'user'),
('3601010000000080', 'Zaki Gunawan', 'zaki.gunawan@dummy.sireka.id', '$2y$12$Fr70W3R5fPZqOdTmGC1NPOCdgM2QjK7qnh6QhiwcXKe2CVGdgxhQi', '081230000079', 'user'),
('3601010000000081', 'Rina Ramadhan', 'rina.ramadhan@dummy.sireka.id', '$2y$12$Fr70W3R5fPZqOdTmGC1NPOCdgM2QjK7qnh6QhiwcXKe2CVGdgxhQi', '081230000080', 'user'),
('3601010000000082', 'Yoga Prasetyo', 'yoga.prasetyo@dummy.sireka.id', '$2y$12$Fr70W3R5fPZqOdTmGC1NPOCdgM2QjK7qnh6QhiwcXKe2CVGdgxhQi', '081230000081', 'user'),
('3601010000000083', 'Dimas Putra', 'dimas.putra@dummy.sireka.id', '$2y$12$Fr70W3R5fPZqOdTmGC1NPOCdgM2QjK7qnh6QhiwcXKe2CVGdgxhQi', '081230000082', 'user'),
('3601010000000084', 'Putri Lestari', 'putri.lestari@dummy.sireka.id', '$2y$12$Fr70W3R5fPZqOdTmGC1NPOCdgM2QjK7qnh6QhiwcXKe2CVGdgxhQi', '081230000083', 'user'),
('3601010000000085', 'Fajar Wijaya', 'fajar.wijaya@dummy.sireka.id', '$2y$12$Fr70W3R5fPZqOdTmGC1NPOCdgM2QjK7qnh6QhiwcXKe2CVGdgxhQi', '081230000084', 'user'),
('3601010000000086', 'Intan Aryasatya', 'intan.aryasatya@dummy.sireka.id', '$2y$12$Fr70W3R5fPZqOdTmGC1NPOCdgM2QjK7qnh6QhiwcXKe2CVGdgxhQi', '081230000085', 'user'),
('3601010000000087', 'Arif Gunawan', 'arif.gunawan@dummy.sireka.id', '$2y$12$Fr70W3R5fPZqOdTmGC1NPOCdgM2QjK7qnh6QhiwcXKe2CVGdgxhQi', '081230000086', 'user'),
('3601010000000088', 'Melati Pratama', 'melati.pratama@dummy.sireka.id', '$2y$12$Fr70W3R5fPZqOdTmGC1NPOCdgM2QjK7qnh6QhiwcXKe2CVGdgxhQi', '081230000087', 'user'),
('3601010000000089', 'Bagas Saputra', 'bagas.saputra@dummy.sireka.id', '$2y$12$Fr70W3R5fPZqOdTmGC1NPOCdgM2QjK7qnh6QhiwcXKe2CVGdgxhQi', '081230000088', 'user'),
('3601010000000090', 'Sarah Larasati', 'sarah.larasati@dummy.sireka.id', '$2y$12$Fr70W3R5fPZqOdTmGC1NPOCdgM2QjK7qnh6QhiwcXKe2CVGdgxhQi', '081230000089', 'user'),
('3601010000000091', 'Hendra Hakim', 'hendra.hakim@dummy.sireka.id', '$2y$12$Fr70W3R5fPZqOdTmGC1NPOCdgM2QjK7qnh6QhiwcXKe2CVGdgxhQi', '081230000090', 'user'),
('3601010000000092', 'Laila Wibowo', 'laila.wibowo@dummy.sireka.id', '$2y$12$Fr70W3R5fPZqOdTmGC1NPOCdgM2QjK7qnh6QhiwcXKe2CVGdgxhQi', '081230000091', 'user'),
('3601010000000093', 'Galih Hidayat', 'galih.hidayat@dummy.sireka.id', '$2y$12$Fr70W3R5fPZqOdTmGC1NPOCdgM2QjK7qnh6QhiwcXKe2CVGdgxhQi', '081230000092', 'user'),
('3601010000000094', 'Nabila Khairunnisa', 'nabila.khairunnisa@dummy.sireka.id', '$2y$12$Fr70W3R5fPZqOdTmGC1NPOCdgM2QjK7qnh6QhiwcXKe2CVGdgxhQi', '081230000093', 'user'),
('3601010000000095', 'Teguh Maulana', 'teguh.maulana@dummy.sireka.id', '$2y$12$Fr70W3R5fPZqOdTmGC1NPOCdgM2QjK7qnh6QhiwcXKe2CVGdgxhQi', '081230000094', 'user'),
('3601010000000096', 'Vania Rahma', 'vania.rahma@dummy.sireka.id', '$2y$12$Fr70W3R5fPZqOdTmGC1NPOCdgM2QjK7qnh6QhiwcXKe2CVGdgxhQi', '081230000095', 'user');
INSERT INTO pelamar (nik, tanggal_lahir, jenjang_pendidikan, jurusan, institusi, status_pendidikan, tahun_lulus, alamat) VALUES
('3601010000000001', '2008-02-23', 'SMA/SMK', 'Teknik Komputer dan Jaringan', 'SMK Negeri 60 Bandung', 'Masih Sekolah/Kuliah', 2026, 'Jl. Kenanga No. 41, Yogyakarta'),
('3601010000000002', '2008-08-20', 'SMA/SMK', 'Teknik Komputer dan Jaringan', 'SMK Negeri 10 Surabaya', 'Masih Sekolah/Kuliah', 2026, 'Jl. Sudirman No. 7, Tangerang'),
('3601010000000003', '2008-12-01', 'SMA/SMK', 'Rekayasa Perangkat Lunak', 'SMK Negeri 25 Bandung', 'Masih Sekolah/Kuliah', 2026, 'Jl. Melati No. 50, Semarang'),
('3601010000000004', '2009-11-10', 'SMA/SMK', 'Teknik Komputer dan Jaringan', 'SMK Negeri 53 Semarang', 'Masih Sekolah/Kuliah', 2027, 'Jl. Sudirman No. 16, Jakarta Selatan'),
('3601010000000005', '2009-08-07', 'SMA/SMK', 'Rekayasa Perangkat Lunak', 'SMK Negeri 9 Bekasi', 'Masih Sekolah/Kuliah', 2027, 'Jl. Mawar No. 11, Jakarta Selatan'),
('3601010000000006', '2008-07-16', 'SMA/SMK', 'Rekayasa Perangkat Lunak', 'SMK Negeri 7 Surabaya', 'Masih Sekolah/Kuliah', 2026, 'Jl. Cempaka No. 6, Bekasi'),
('3601010000000007', '2008-08-22', 'SMA/SMK', 'Teknik Komputer dan Jaringan', 'SMK Negeri 7 Bandung', 'Masih Sekolah/Kuliah', 2026, 'Jl. Sudirman No. 95, Surabaya'),
('3601010000000008', '2008-08-25', 'SMA/SMK', 'Teknik Komputer dan Jaringan', 'SMK Negeri 47 Bandung', 'Masih Sekolah/Kuliah', 2026, 'Jl. Mawar No. 11, Jakarta Selatan'),
('3601010000000009', '2008-10-17', 'SMA/SMK', 'Rekayasa Perangkat Lunak', 'SMK Negeri 22 Bekasi', 'Masih Sekolah/Kuliah', 2026, 'Jl. Sudirman No. 75, Bekasi'),
('3601010000000010', '2009-11-28', 'SMA/SMK', 'Rekayasa Perangkat Lunak', 'SMK Negeri 10 Bekasi', 'Masih Sekolah/Kuliah', 2027, 'Jl. Melati No. 82, Yogyakarta'),
('3601010000000011', '2009-01-06', 'SMA/SMK', 'Teknik Komputer dan Jaringan', 'SMK Negeri 44 Jakarta', 'Masih Sekolah/Kuliah', 2027, 'Jl. Diponegoro No. 86, Jakarta Barat'),
('3601010000000012', '2009-08-14', 'SMA/SMK', 'Teknik Komputer dan Jaringan', 'SMK Negeri 50 Semarang', 'Masih Sekolah/Kuliah', 2027, 'Jl. Pemuda No. 37, Bekasi'),
('3601010000000013', '2008-05-24', 'SMA/SMK', 'Rekayasa Perangkat Lunak', 'SMK Negeri 51 Bandung', 'Masih Sekolah/Kuliah', 2026, 'Jl. Merdeka No. 71, Bandung'),
('3601010000000014', '2008-02-26', 'SMA/SMK', 'Rekayasa Perangkat Lunak', 'SMK Negeri 1 Bandung', 'Masih Sekolah/Kuliah', 2026, 'Jl. Pemuda No. 27, Surabaya'),
('3601010000000015', '2009-03-15', 'SMA/SMK', 'Rekayasa Perangkat Lunak', 'SMK Negeri 23 Bandung', 'Masih Sekolah/Kuliah', 2027, 'Jl. Sudirman No. 98, Yogyakarta'),
('3601010000000016', '2008-04-05', 'SMA/SMK', 'Teknik Komputer dan Jaringan', 'SMK Negeri 21 Surabaya', 'Masih Sekolah/Kuliah', 2026, 'Jl. Diponegoro No. 15, Bogor'),
('3601010000000017', '2009-11-09', 'SMA/SMK', 'Teknik Komputer dan Jaringan', 'SMK Negeri 24 Semarang', 'Masih Sekolah/Kuliah', 2027, 'Jl. Sudirman No. 38, Yogyakarta'),
('3601010000000018', '2008-01-24', 'SMA/SMK', 'Rekayasa Perangkat Lunak', 'SMK Negeri 31 Bekasi', 'Masih Sekolah/Kuliah', 2026, 'Jl. Melati No. 7, Jakarta Barat'),
('3601010000000019', '2008-09-10', 'SMA/SMK', 'Rekayasa Perangkat Lunak', 'SMK Negeri 2 Surabaya', 'Masih Sekolah/Kuliah', 2026, 'Jl. Pemuda No. 84, Bekasi'),
('3601010000000020', '2008-02-26', 'SMA/SMK', 'Rekayasa Perangkat Lunak', 'SMK Negeri 55 Semarang', 'Masih Sekolah/Kuliah', 2026, 'Jl. Diponegoro No. 57, Tangerang'),
('3601010000000021', '2009-12-25', 'SMA/SMK', 'Teknik Komputer dan Jaringan', 'SMK Negeri 24 Bandung', 'Masih Sekolah/Kuliah', 2027, 'Jl. Cempaka No. 6, Bogor'),
('3601010000000022', '2008-12-17', 'SMA/SMK', 'Rekayasa Perangkat Lunak', 'SMK Negeri 16 Semarang', 'Masih Sekolah/Kuliah', 2026, 'Jl. Pemuda No. 98, Surabaya'),
('3601010000000023', '2009-11-03', 'SMA/SMK', 'Rekayasa Perangkat Lunak', 'SMK Negeri 1 Semarang', 'Masih Sekolah/Kuliah', 2027, 'Jl. Cempaka No. 79, Bandung'),
('3601010000000024', '2008-04-23', 'SMA/SMK', 'Rekayasa Perangkat Lunak', 'SMK Negeri 10 Jakarta', 'Masih Sekolah/Kuliah', 2026, 'Jl. Melati No. 42, Bekasi'),
('3601010000000025', '2001-08-22', 'S1', 'Sistem Informasi', 'Universitas Indonesia', 'Lulus', 2023, 'Jl. Diponegoro No. 37, Surabaya'),
('3601010000000026', '2002-12-17', 'S1', 'Statistika', 'Universitas Gadjah Mada', 'Lulus', 2024, 'Jl. Cempaka No. 98, Bandung'),
('3601010000000027', '1999-09-10', 'D3', 'Teknik Informatika', 'Institut Teknologi Bandung', 'Lulus', 2021, 'Jl. Cempaka No. 48, Surabaya'),
('3601010000000028', '2002-06-13', 'S1', 'Ilmu Komputer', 'Universitas Brawijaya', 'Lulus', 2024, 'Jl. Diponegoro No. 11, Depok'),
('3601010000000029', '2002-04-06', 'S2', 'Teknik Komputer', 'Universitas Diponegoro', 'Lulus', 2024, 'Jl. Melati No. 97, Tangerang'),
('3601010000000030', '2002-05-15', 'S1', 'Teknik Informatika', 'Universitas Telkom', 'Lulus', 2024, 'Jl. Mawar No. 60, Surabaya'),
('3601010000000031', '2001-04-01', 'S1', 'Desain Komunikasi Visual', 'Universitas Bina Nusantara', 'Lulus', 2023, 'Jl. Pemuda No. 29, Tangerang'),
('3601010000000032', '2000-02-16', 'S1', 'Sistem Informasi', 'Institut Teknologi Sepuluh Nusantara', 'Lulus', 2022, 'Jl. Sudirman No. 70, Semarang'),
('3601010000000033', '1998-05-08', 'D3', 'Manajemen SDM', 'Universitas Indonesia', 'Lulus', 2020, 'Jl. Pemuda No. 99, Depok'),
('3601010000000034', '2000-02-17', 'S1', 'Sistem Informasi', 'Universitas Gadjah Mada', 'Lulus', 2022, 'Jl. Melati No. 42, Surabaya'),
('3601010000000035', '2001-05-24', 'S2', 'Statistika', 'Institut Teknologi Bandung', 'Lulus', 2023, 'Jl. Melati No. 17, Jakarta Barat'),
('3601010000000036', '2002-06-22', 'S1', 'Teknik Informatika', 'Universitas Brawijaya', 'Lulus', 2024, 'Jl. Diponegoro No. 87, Bogor'),
('3601010000000037', '2000-10-06', 'S1', 'Ilmu Komputer', 'Universitas Diponegoro', 'Lulus', 2022, 'Jl. Pemuda No. 51, Tangerang'),
('3601010000000038', '2000-09-14', 'S1', 'Teknik Komputer', 'Universitas Telkom', 'Lulus', 2022, 'Jl. Sudirman No. 75, Jakarta Barat'),
('3601010000000039', '2002-01-11', 'D3', 'Teknik Informatika', 'Universitas Bina Nusantara', 'Lulus', 2024, 'Jl. Sudirman No. 32, Jakarta Barat'),
('3601010000000040', '2001-12-06', 'S1', 'Desain Komunikasi Visual', 'Institut Teknologi Sepuluh Nusantara', 'Lulus', 2023, 'Jl. Mawar No. 87, Yogyakarta'),
('3601010000000041', '1999-08-02', 'S2', 'Sistem Informasi', 'Universitas Indonesia', 'Lulus', 2021, 'Jl. Cempaka No. 67, Bekasi'),
('3601010000000042', '1999-03-13', 'S1', 'Manajemen SDM', 'Universitas Gadjah Mada', 'Lulus', 2021, 'Jl. Cempaka No. 32, Semarang'),
('3601010000000043', '2001-12-18', 'S1', 'Sistem Informasi', 'Institut Teknologi Bandung', 'Lulus', 2023, 'Jl. Cempaka No. 24, Bogor'),
('3601010000000044', '2001-10-26', 'S1', 'Statistika', 'Universitas Brawijaya', 'Lulus', 2023, 'Jl. Melati No. 72, Bekasi'),
('3601010000000045', '1997-08-06', 'D3', 'Teknik Informatika', 'Universitas Diponegoro', 'Lulus', 2019, 'Jl. Sudirman No. 43, Depok'),
('3601010000000046', '1998-08-08', 'S1', 'Ilmu Komputer', 'Universitas Telkom', 'Lulus', 2020, 'Jl. Mawar No. 16, Bogor'),
('3601010000000047', '1997-04-04', 'S2', 'Teknik Komputer', 'Universitas Bina Nusantara', 'Lulus', 2019, 'Jl. Cempaka No. 50, Jakarta Barat'),
('3601010000000048', '2002-10-27', 'S1', 'Teknik Informatika', 'Institut Teknologi Sepuluh Nusantara', 'Lulus', 2024, 'Jl. Merdeka No. 76, Depok'),
('3601010000000049', '2002-10-08', 'S1', 'Desain Komunikasi Visual', 'Universitas Indonesia', 'Lulus', 2024, 'Jl. Sudirman No. 98, Tangerang'),
('3601010000000050', '1999-04-16', 'S1', 'Sistem Informasi', 'Universitas Gadjah Mada', 'Lulus', 2021, 'Jl. Kenanga No. 65, Tangerang'),
('3601010000000051', '2002-03-26', 'D3', 'Manajemen SDM', 'Institut Teknologi Bandung', 'Lulus', 2024, 'Jl. Melati No. 80, Tangerang'),
('3601010000000052', '1998-02-10', 'S1', 'Sistem Informasi', 'Universitas Brawijaya', 'Lulus', 2020, 'Jl. Diponegoro No. 26, Semarang'),
('3601010000000053', '2001-02-27', 'S2', 'Statistika', 'Universitas Diponegoro', 'Lulus', 2023, 'Jl. Kenanga No. 71, Yogyakarta'),
('3601010000000054', '2000-11-24', 'S1', 'Teknik Informatika', 'Universitas Telkom', 'Lulus', 2022, 'Jl. Cempaka No. 65, Semarang'),
('3601010000000055', '1999-03-05', 'S1', 'Ilmu Komputer', 'Universitas Bina Nusantara', 'Lulus', 2021, 'Jl. Mawar No. 60, Surabaya'),
('3601010000000056', '1999-02-07', 'S1', 'Teknik Komputer', 'Institut Teknologi Sepuluh Nusantara', 'Lulus', 2021, 'Jl. Merdeka No. 87, Tangerang'),
('3601010000000057', '1998-04-19', 'D3', 'Teknik Informatika', 'Universitas Indonesia', 'Lulus', 2020, 'Jl. Melati No. 91, Jakarta Barat'),
('3601010000000058', '1997-08-08', 'S1', 'Desain Komunikasi Visual', 'Universitas Gadjah Mada', 'Lulus', 2019, 'Jl. Sudirman No. 93, Depok'),
('3601010000000059', '2000-06-09', 'S2', 'Sistem Informasi', 'Institut Teknologi Bandung', 'Lulus', 2022, 'Jl. Cempaka No. 34, Bandung'),
('3601010000000060', '1998-03-22', 'S1', 'Manajemen SDM', 'Universitas Brawijaya', 'Lulus', 2020, 'Jl. Diponegoro No. 2, Bogor'),
('3601010000000061', '1997-06-14', 'S1', 'Sistem Informasi', 'Universitas Diponegoro', 'Lulus', 2019, 'Jl. Pemuda No. 62, Bekasi'),
('3601010000000062', '1998-06-21', 'S1', 'Statistika', 'Universitas Telkom', 'Lulus', 2020, 'Jl. Pemuda No. 15, Bogor'),
('3601010000000063', '1999-09-02', 'D3', 'Teknik Informatika', 'Universitas Bina Nusantara', 'Lulus', 2021, 'Jl. Pemuda No. 9, Semarang'),
('3601010000000064', '2000-11-02', 'S1', 'Ilmu Komputer', 'Institut Teknologi Sepuluh Nusantara', 'Lulus', 2022, 'Jl. Merdeka No. 62, Bandung'),
('3601010000000065', '1999-08-28', 'S2', 'Teknik Komputer', 'Universitas Indonesia', 'Lulus', 2021, 'Jl. Cempaka No. 53, Jakarta Selatan'),
('3601010000000066', '2001-09-07', 'S1', 'Teknik Informatika', 'Universitas Gadjah Mada', 'Lulus', 2023, 'Jl. Diponegoro No. 5, Jakarta Barat'),
('3601010000000067', '2001-11-05', 'S1', 'Desain Komunikasi Visual', 'Institut Teknologi Bandung', 'Lulus', 2023, 'Jl. Kenanga No. 36, Bekasi'),
('3601010000000068', '1998-11-04', 'S1', 'Sistem Informasi', 'Universitas Brawijaya', 'Lulus', 2020, 'Jl. Sudirman No. 12, Yogyakarta'),
('3601010000000069', '1997-10-25', 'D3', 'Manajemen SDM', 'Universitas Diponegoro', 'Lulus', 2019, 'Jl. Pemuda No. 82, Jakarta Selatan'),
('3601010000000070', '1998-02-15', 'S1', 'Sistem Informasi', 'Universitas Telkom', 'Lulus', 2020, 'Jl. Mawar No. 8, Bogor'),
('3601010000000071', '1997-07-28', 'S2', 'Statistika', 'Universitas Bina Nusantara', 'Lulus', 2019, 'Jl. Diponegoro No. 80, Bandung'),
('3601010000000072', '2000-04-25', 'S1', 'Teknik Informatika', 'Institut Teknologi Sepuluh Nusantara', 'Lulus', 2022, 'Jl. Sudirman No. 35, Jakarta Barat'),
('3601010000000073', '1998-08-28', 'S1', 'Ilmu Komputer', 'Universitas Indonesia', 'Lulus', 2020, 'Jl. Sudirman No. 44, Depok'),
('3601010000000074', '1998-04-08', 'S1', 'Teknik Komputer', 'Universitas Gadjah Mada', 'Lulus', 2020, 'Jl. Kenanga No. 55, Surabaya'),
('3601010000000075', '2001-09-23', 'D3', 'Teknik Informatika', 'Institut Teknologi Bandung', 'Lulus', 2023, 'Jl. Sudirman No. 84, Bekasi'),
('3601010000000076', '1999-05-05', 'S1', 'Desain Komunikasi Visual', 'Universitas Brawijaya', 'Lulus', 2021, 'Jl. Cempaka No. 50, Yogyakarta'),
('3601010000000077', '2002-09-05', 'S2', 'Sistem Informasi', 'Universitas Diponegoro', 'Lulus', 2024, 'Jl. Kenanga No. 39, Jakarta Barat'),
('3601010000000078', '2001-07-10', 'S1', 'Manajemen SDM', 'Universitas Telkom', 'Lulus', 2023, 'Jl. Pemuda No. 17, Jakarta Barat'),
('3601010000000079', '2002-10-10', 'S1', 'Sistem Informasi', 'Universitas Bina Nusantara', 'Lulus', 2024, 'Jl. Diponegoro No. 80, Tangerang'),
('3601010000000080', '1997-08-02', 'S1', 'Statistika', 'Institut Teknologi Sepuluh Nusantara', 'Lulus', 2019, 'Jl. Mawar No. 10, Depok'),
('3601010000000081', '2002-12-05', 'D3', 'Teknik Informatika', 'Universitas Indonesia', 'Lulus', 2024, 'Jl. Merdeka No. 26, Semarang'),
('3601010000000082', '1997-06-21', 'S1', 'Ilmu Komputer', 'Universitas Gadjah Mada', 'Lulus', 2019, 'Jl. Melati No. 42, Depok'),
('3601010000000083', '1998-10-25', 'S2', 'Teknik Komputer', 'Institut Teknologi Bandung', 'Lulus', 2020, 'Jl. Mawar No. 13, Yogyakarta'),
('3601010000000084', '1998-01-10', 'S1', 'Teknik Informatika', 'Universitas Brawijaya', 'Lulus', 2020, 'Jl. Sudirman No. 2, Depok'),
('3601010000000085', '1999-10-07', 'S1', 'Desain Komunikasi Visual', 'Universitas Diponegoro', 'Lulus', 2021, 'Jl. Mawar No. 51, Bogor'),
('3601010000000086', '2002-04-05', 'S1', 'Sistem Informasi', 'Universitas Telkom', 'Lulus', 2024, 'Jl. Merdeka No. 81, Tangerang'),
('3601010000000087', '2000-01-25', 'D3', 'Manajemen SDM', 'Universitas Bina Nusantara', 'Lulus', 2022, 'Jl. Sudirman No. 56, Tangerang'),
('3601010000000088', '1999-02-26', 'S1', 'Sistem Informasi', 'Institut Teknologi Sepuluh Nusantara', 'Lulus', 2021, 'Jl. Diponegoro No. 90, Bandung'),
('3601010000000089', '2000-02-07', 'S2', 'Statistika', 'Universitas Indonesia', 'Lulus', 2022, 'Jl. Merdeka No. 80, Jakarta Selatan'),
('3601010000000090', '2002-03-17', 'S1', 'Teknik Informatika', 'Universitas Gadjah Mada', 'Lulus', 2024, 'Jl. Merdeka No. 17, Bekasi'),
('3601010000000091', '2000-10-27', 'S1', 'Ilmu Komputer', 'Institut Teknologi Bandung', 'Lulus', 2022, 'Jl. Melati No. 2, Jakarta Selatan'),
('3601010000000092', '2001-04-27', 'S1', 'Teknik Komputer', 'Universitas Brawijaya', 'Lulus', 2023, 'Jl. Kenanga No. 99, Bandung'),
('3601010000000093', '2001-08-22', 'D3', 'Teknik Informatika', 'Universitas Diponegoro', 'Lulus', 2023, 'Jl. Merdeka No. 31, Bandung'),
('3601010000000094', '2001-01-08', 'S1', 'Desain Komunikasi Visual', 'Universitas Telkom', 'Lulus', 2023, 'Jl. Cempaka No. 94, Bekasi'),
('3601010000000095', '2001-04-05', 'S2', 'Sistem Informasi', 'Universitas Bina Nusantara', 'Lulus', 2023, 'Jl. Pemuda No. 19, Bogor'),
('3601010000000096', '1998-05-23', 'S1', 'Manajemen SDM', 'Institut Teknologi Sepuluh Nusantara', 'Lulus', 2020, 'Jl. Mawar No. 65, Surabaya');
INSERT INTO user_skill (nik, id_skill, level)
SELECT '3601010000000001', id_skill, 'Intermediate' FROM skill WHERE nama_skill = 'JavaScript & TypeScript'
UNION ALL SELECT '3601010000000001', id_skill, 'Beginner' FROM skill WHERE nama_skill = 'SQL'
UNION ALL SELECT '3601010000000001', id_skill, 'Advanced' FROM skill WHERE nama_skill = 'Git & Version Control'
UNION ALL SELECT '3601010000000001', id_skill, 'Advanced' FROM skill WHERE nama_skill = 'Excel & Analytics'
UNION ALL SELECT '3601010000000002', id_skill, 'Intermediate' FROM skill WHERE nama_skill = 'Excel & Analytics'
UNION ALL SELECT '3601010000000002', id_skill, 'Intermediate' FROM skill WHERE nama_skill = 'JavaScript & TypeScript'
UNION ALL SELECT '3601010000000002', id_skill, 'Advanced' FROM skill WHERE nama_skill = 'Git & Version Control'
UNION ALL SELECT '3601010000000002', id_skill, 'Intermediate' FROM skill WHERE nama_skill = 'Linux System Administration'
UNION ALL SELECT '3601010000000002', id_skill, 'Intermediate' FROM skill WHERE nama_skill = 'SQL'
UNION ALL SELECT '3601010000000003', id_skill, 'Beginner' FROM skill WHERE nama_skill = 'Linux System Administration'
UNION ALL SELECT '3601010000000003', id_skill, 'Beginner' FROM skill WHERE nama_skill = 'JavaScript & TypeScript'
UNION ALL SELECT '3601010000000003', id_skill, 'Advanced' FROM skill WHERE nama_skill = 'Excel & Analytics'
UNION ALL SELECT '3601010000000003', id_skill, 'Intermediate' FROM skill WHERE nama_skill = 'Git & Version Control'
UNION ALL SELECT '3601010000000003', id_skill, 'Beginner' FROM skill WHERE nama_skill = 'SQL'
UNION ALL SELECT '3601010000000004', id_skill, 'Intermediate' FROM skill WHERE nama_skill = 'JavaScript & TypeScript'
UNION ALL SELECT '3601010000000004', id_skill, 'Advanced' FROM skill WHERE nama_skill = 'Excel & Analytics'
UNION ALL SELECT '3601010000000004', id_skill, 'Intermediate' FROM skill WHERE nama_skill = 'Linux System Administration'
UNION ALL SELECT '3601010000000004', id_skill, 'Intermediate' FROM skill WHERE nama_skill = 'Git & Version Control'
UNION ALL SELECT '3601010000000004', id_skill, 'Intermediate' FROM skill WHERE nama_skill = 'SQL'
UNION ALL SELECT '3601010000000005', id_skill, 'Advanced' FROM skill WHERE nama_skill = 'Excel & Analytics'
UNION ALL SELECT '3601010000000005', id_skill, 'Intermediate' FROM skill WHERE nama_skill = 'Linux System Administration'
UNION ALL SELECT '3601010000000005', id_skill, 'Advanced' FROM skill WHERE nama_skill = 'JavaScript & TypeScript'
UNION ALL SELECT '3601010000000005', id_skill, 'Beginner' FROM skill WHERE nama_skill = 'SQL'
UNION ALL SELECT '3601010000000006', id_skill, 'Beginner' FROM skill WHERE nama_skill = 'JavaScript & TypeScript'
UNION ALL SELECT '3601010000000006', id_skill, 'Intermediate' FROM skill WHERE nama_skill = 'Git & Version Control'
UNION ALL SELECT '3601010000000006', id_skill, 'Beginner' FROM skill WHERE nama_skill = 'Excel & Analytics'
UNION ALL SELECT '3601010000000006', id_skill, 'Beginner' FROM skill WHERE nama_skill = 'SQL'
UNION ALL SELECT '3601010000000006', id_skill, 'Advanced' FROM skill WHERE nama_skill = 'Linux System Administration'
UNION ALL SELECT '3601010000000007', id_skill, 'Advanced' FROM skill WHERE nama_skill = 'Linux System Administration'
UNION ALL SELECT '3601010000000007', id_skill, 'Intermediate' FROM skill WHERE nama_skill = 'SQL'
UNION ALL SELECT '3601010000000007', id_skill, 'Intermediate' FROM skill WHERE nama_skill = 'Git & Version Control'
UNION ALL SELECT '3601010000000007', id_skill, 'Beginner' FROM skill WHERE nama_skill = 'JavaScript & TypeScript'
UNION ALL SELECT '3601010000000008', id_skill, 'Intermediate' FROM skill WHERE nama_skill = 'SQL'
UNION ALL SELECT '3601010000000008', id_skill, 'Advanced' FROM skill WHERE nama_skill = 'Linux System Administration'
UNION ALL SELECT '3601010000000008', id_skill, 'Intermediate' FROM skill WHERE nama_skill = 'Git & Version Control'
UNION ALL SELECT '3601010000000009', id_skill, 'Beginner' FROM skill WHERE nama_skill = 'JavaScript & TypeScript'
UNION ALL SELECT '3601010000000009', id_skill, 'Intermediate' FROM skill WHERE nama_skill = 'Git & Version Control'
UNION ALL SELECT '3601010000000009', id_skill, 'Intermediate' FROM skill WHERE nama_skill = 'Linux System Administration'
UNION ALL SELECT '3601010000000010', id_skill, 'Beginner' FROM skill WHERE nama_skill = 'SQL'
UNION ALL SELECT '3601010000000010', id_skill, 'Intermediate' FROM skill WHERE nama_skill = 'Linux System Administration'
UNION ALL SELECT '3601010000000010', id_skill, 'Intermediate' FROM skill WHERE nama_skill = 'JavaScript & TypeScript'
UNION ALL SELECT '3601010000000010', id_skill, 'Advanced' FROM skill WHERE nama_skill = 'Git & Version Control'
UNION ALL SELECT '3601010000000010', id_skill, 'Intermediate' FROM skill WHERE nama_skill = 'Excel & Analytics'
UNION ALL SELECT '3601010000000011', id_skill, 'Advanced' FROM skill WHERE nama_skill = 'Linux System Administration'
UNION ALL SELECT '3601010000000011', id_skill, 'Beginner' FROM skill WHERE nama_skill = 'SQL'
UNION ALL SELECT '3601010000000011', id_skill, 'Beginner' FROM skill WHERE nama_skill = 'Git & Version Control'
UNION ALL SELECT '3601010000000011', id_skill, 'Beginner' FROM skill WHERE nama_skill = 'Excel & Analytics'
UNION ALL SELECT '3601010000000012', id_skill, 'Intermediate' FROM skill WHERE nama_skill = 'JavaScript & TypeScript'
UNION ALL SELECT '3601010000000012', id_skill, 'Beginner' FROM skill WHERE nama_skill = 'Linux System Administration'
UNION ALL SELECT '3601010000000012', id_skill, 'Advanced' FROM skill WHERE nama_skill = 'Git & Version Control'
UNION ALL SELECT '3601010000000013', id_skill, 'Intermediate' FROM skill WHERE nama_skill = 'JavaScript & TypeScript'
UNION ALL SELECT '3601010000000013', id_skill, 'Advanced' FROM skill WHERE nama_skill = 'Git & Version Control'
UNION ALL SELECT '3601010000000013', id_skill, 'Beginner' FROM skill WHERE nama_skill = 'Excel & Analytics'
UNION ALL SELECT '3601010000000014', id_skill, 'Advanced' FROM skill WHERE nama_skill = 'Git & Version Control'
UNION ALL SELECT '3601010000000014', id_skill, 'Advanced' FROM skill WHERE nama_skill = 'Linux System Administration'
UNION ALL SELECT '3601010000000014', id_skill, 'Intermediate' FROM skill WHERE nama_skill = 'Excel & Analytics'
UNION ALL SELECT '3601010000000014', id_skill, 'Intermediate' FROM skill WHERE nama_skill = 'SQL'
UNION ALL SELECT '3601010000000014', id_skill, 'Intermediate' FROM skill WHERE nama_skill = 'JavaScript & TypeScript'
UNION ALL SELECT '3601010000000015', id_skill, 'Advanced' FROM skill WHERE nama_skill = 'JavaScript & TypeScript'
UNION ALL SELECT '3601010000000015', id_skill, 'Beginner' FROM skill WHERE nama_skill = 'Linux System Administration'
UNION ALL SELECT '3601010000000015', id_skill, 'Intermediate' FROM skill WHERE nama_skill = 'Git & Version Control'
UNION ALL SELECT '3601010000000016', id_skill, 'Intermediate' FROM skill WHERE nama_skill = 'Excel & Analytics'
UNION ALL SELECT '3601010000000016', id_skill, 'Intermediate' FROM skill WHERE nama_skill = 'Linux System Administration'
UNION ALL SELECT '3601010000000016', id_skill, 'Beginner' FROM skill WHERE nama_skill = 'Git & Version Control'
UNION ALL SELECT '3601010000000016', id_skill, 'Advanced' FROM skill WHERE nama_skill = 'SQL'
UNION ALL SELECT '3601010000000016', id_skill, 'Intermediate' FROM skill WHERE nama_skill = 'JavaScript & TypeScript'
UNION ALL SELECT '3601010000000017', id_skill, 'Advanced' FROM skill WHERE nama_skill = 'Git & Version Control'
UNION ALL SELECT '3601010000000017', id_skill, 'Intermediate' FROM skill WHERE nama_skill = 'SQL'
UNION ALL SELECT '3601010000000017', id_skill, 'Advanced' FROM skill WHERE nama_skill = 'Linux System Administration'
UNION ALL SELECT '3601010000000018', id_skill, 'Intermediate' FROM skill WHERE nama_skill = 'Linux System Administration'
UNION ALL SELECT '3601010000000018', id_skill, 'Intermediate' FROM skill WHERE nama_skill = 'JavaScript & TypeScript'
UNION ALL SELECT '3601010000000018', id_skill, 'Beginner' FROM skill WHERE nama_skill = 'Excel & Analytics'
UNION ALL SELECT '3601010000000018', id_skill, 'Intermediate' FROM skill WHERE nama_skill = 'Git & Version Control'
UNION ALL SELECT '3601010000000018', id_skill, 'Intermediate' FROM skill WHERE nama_skill = 'SQL'
UNION ALL SELECT '3601010000000019', id_skill, 'Beginner' FROM skill WHERE nama_skill = 'JavaScript & TypeScript'
UNION ALL SELECT '3601010000000019', id_skill, 'Intermediate' FROM skill WHERE nama_skill = 'Linux System Administration'
UNION ALL SELECT '3601010000000019', id_skill, 'Advanced' FROM skill WHERE nama_skill = 'Git & Version Control'
UNION ALL SELECT '3601010000000020', id_skill, 'Intermediate' FROM skill WHERE nama_skill = 'Git & Version Control'
UNION ALL SELECT '3601010000000020', id_skill, 'Intermediate' FROM skill WHERE nama_skill = 'Linux System Administration'
UNION ALL SELECT '3601010000000020', id_skill, 'Intermediate' FROM skill WHERE nama_skill = 'JavaScript & TypeScript'
UNION ALL SELECT '3601010000000021', id_skill, 'Intermediate' FROM skill WHERE nama_skill = 'SQL'
UNION ALL SELECT '3601010000000021', id_skill, 'Intermediate' FROM skill WHERE nama_skill = 'Linux System Administration'
UNION ALL SELECT '3601010000000021', id_skill, 'Advanced' FROM skill WHERE nama_skill = 'Git & Version Control'
UNION ALL SELECT '3601010000000021', id_skill, 'Intermediate' FROM skill WHERE nama_skill = 'JavaScript & TypeScript'
UNION ALL SELECT '3601010000000021', id_skill, 'Beginner' FROM skill WHERE nama_skill = 'Excel & Analytics'
UNION ALL SELECT '3601010000000022', id_skill, 'Advanced' FROM skill WHERE nama_skill = 'JavaScript & TypeScript'
UNION ALL SELECT '3601010000000022', id_skill, 'Advanced' FROM skill WHERE nama_skill = 'SQL'
UNION ALL SELECT '3601010000000022', id_skill, 'Intermediate' FROM skill WHERE nama_skill = 'Linux System Administration'
UNION ALL SELECT '3601010000000022', id_skill, 'Beginner' FROM skill WHERE nama_skill = 'Excel & Analytics'
UNION ALL SELECT '3601010000000022', id_skill, 'Advanced' FROM skill WHERE nama_skill = 'Git & Version Control'
UNION ALL SELECT '3601010000000023', id_skill, 'Beginner' FROM skill WHERE nama_skill = 'SQL'
UNION ALL SELECT '3601010000000023', id_skill, 'Intermediate' FROM skill WHERE nama_skill = 'Linux System Administration'
UNION ALL SELECT '3601010000000023', id_skill, 'Intermediate' FROM skill WHERE nama_skill = 'Excel & Analytics'
UNION ALL SELECT '3601010000000023', id_skill, 'Advanced' FROM skill WHERE nama_skill = 'Git & Version Control'
UNION ALL SELECT '3601010000000023', id_skill, 'Intermediate' FROM skill WHERE nama_skill = 'JavaScript & TypeScript'
UNION ALL SELECT '3601010000000024', id_skill, 'Intermediate' FROM skill WHERE nama_skill = 'SQL'
UNION ALL SELECT '3601010000000024', id_skill, 'Intermediate' FROM skill WHERE nama_skill = 'Excel & Analytics'
UNION ALL SELECT '3601010000000024', id_skill, 'Beginner' FROM skill WHERE nama_skill = 'JavaScript & TypeScript'
UNION ALL SELECT '3601010000000024', id_skill, 'Advanced' FROM skill WHERE nama_skill = 'Linux System Administration'
UNION ALL SELECT '3601010000000025', id_skill, 'Intermediate' FROM skill WHERE nama_skill = 'Machine Learning & PyTorch'
UNION ALL SELECT '3601010000000025', id_skill, 'Advanced' FROM skill WHERE nama_skill = 'Python'
UNION ALL SELECT '3601010000000025', id_skill, 'Beginner' FROM skill WHERE nama_skill = 'SQL'
UNION ALL SELECT '3601010000000025', id_skill, 'Advanced' FROM skill WHERE nama_skill = 'Data Analysis & Tableau'
UNION ALL SELECT '3601010000000026', id_skill, 'Beginner' FROM skill WHERE nama_skill = 'Data Analysis & Tableau'
UNION ALL SELECT '3601010000000026', id_skill, 'Intermediate' FROM skill WHERE nama_skill = 'Python'
UNION ALL SELECT '3601010000000026', id_skill, 'Intermediate' FROM skill WHERE nama_skill = 'SQL'
UNION ALL SELECT '3601010000000027', id_skill, 'Beginner' FROM skill WHERE nama_skill = 'PHP & Laravel'
UNION ALL SELECT '3601010000000027', id_skill, 'Beginner' FROM skill WHERE nama_skill = 'Git & Version Control'
UNION ALL SELECT '3601010000000027', id_skill, 'Intermediate' FROM skill WHERE nama_skill = 'SQL'
UNION ALL SELECT '3601010000000028', id_skill, 'Beginner' FROM skill WHERE nama_skill = 'JavaScript & TypeScript'
UNION ALL SELECT '3601010000000028', id_skill, 'Beginner' FROM skill WHERE nama_skill = 'React & Next.js'
UNION ALL SELECT '3601010000000028', id_skill, 'Beginner' FROM skill WHERE nama_skill = 'UI/UX Design & Figma'
UNION ALL SELECT '3601010000000029', id_skill, 'Intermediate' FROM skill WHERE nama_skill = 'AWS / GCP Cloud Architecture'
UNION ALL SELECT '3601010000000029', id_skill, 'Intermediate' FROM skill WHERE nama_skill = 'Linux System Administration'
UNION ALL SELECT '3601010000000029', id_skill, 'Beginner' FROM skill WHERE nama_skill = 'Docker & Kubernetes'
UNION ALL SELECT '3601010000000029', id_skill, 'Intermediate' FROM skill WHERE nama_skill = 'Git & Version Control'
UNION ALL SELECT '3601010000000030', id_skill, 'Advanced' FROM skill WHERE nama_skill = 'Cybersecurity & Ethical Hacking'
UNION ALL SELECT '3601010000000030', id_skill, 'Advanced' FROM skill WHERE nama_skill = 'Python'
UNION ALL SELECT '3601010000000030', id_skill, 'Beginner' FROM skill WHERE nama_skill = 'SQL'
UNION ALL SELECT '3601010000000030', id_skill, 'Intermediate' FROM skill WHERE nama_skill = 'Linux System Administration'
UNION ALL SELECT '3601010000000031', id_skill, 'Intermediate' FROM skill WHERE nama_skill = 'Public Speaking & Tech Pitch'
UNION ALL SELECT '3601010000000031', id_skill, 'Advanced' FROM skill WHERE nama_skill = 'React & Next.js'
UNION ALL SELECT '3601010000000031', id_skill, 'Intermediate' FROM skill WHERE nama_skill = 'UI/UX Design & Figma'
UNION ALL SELECT '3601010000000032', id_skill, 'Intermediate' FROM skill WHERE nama_skill = 'JavaScript & TypeScript'
UNION ALL SELECT '3601010000000032', id_skill, 'Advanced' FROM skill WHERE nama_skill = 'Automated Testing (Selenium/Cypress)'
UNION ALL SELECT '3601010000000032', id_skill, 'Beginner' FROM skill WHERE nama_skill = 'SQL'
UNION ALL SELECT '3601010000000032', id_skill, 'Beginner' FROM skill WHERE nama_skill = 'Git & Version Control'
UNION ALL SELECT '3601010000000033', id_skill, 'Intermediate' FROM skill WHERE nama_skill = 'Excel & Analytics'
UNION ALL SELECT '3601010000000033', id_skill, 'Intermediate' FROM skill WHERE nama_skill = 'Leadership & Agile/Scrum'
UNION ALL SELECT '3601010000000033', id_skill, 'Advanced' FROM skill WHERE nama_skill = 'Data Analysis & Tableau'
UNION ALL SELECT '3601010000000034', id_skill, 'Advanced' FROM skill WHERE nama_skill = 'Excel & Analytics'
UNION ALL SELECT '3601010000000034', id_skill, 'Advanced' FROM skill WHERE nama_skill = 'Machine Learning & PyTorch'
UNION ALL SELECT '3601010000000034', id_skill, 'Beginner' FROM skill WHERE nama_skill = 'Python'
UNION ALL SELECT '3601010000000035', id_skill, 'Intermediate' FROM skill WHERE nama_skill = 'Data Analysis & Tableau'
UNION ALL SELECT '3601010000000035', id_skill, 'Advanced' FROM skill WHERE nama_skill = 'Machine Learning & PyTorch'
UNION ALL SELECT '3601010000000035', id_skill, 'Beginner' FROM skill WHERE nama_skill = 'SQL'
UNION ALL SELECT '3601010000000035', id_skill, 'Advanced' FROM skill WHERE nama_skill = 'Python'
UNION ALL SELECT '3601010000000036', id_skill, 'Intermediate' FROM skill WHERE nama_skill = 'PHP & Laravel'
UNION ALL SELECT '3601010000000036', id_skill, 'Advanced' FROM skill WHERE nama_skill = 'JavaScript & TypeScript'
UNION ALL SELECT '3601010000000036', id_skill, 'Advanced' FROM skill WHERE nama_skill = 'SQL'
UNION ALL SELECT '3601010000000036', id_skill, 'Intermediate' FROM skill WHERE nama_skill = 'Git & Version Control'
UNION ALL SELECT '3601010000000037', id_skill, 'Intermediate' FROM skill WHERE nama_skill = 'Git & Version Control'
UNION ALL SELECT '3601010000000037', id_skill, 'Intermediate' FROM skill WHERE nama_skill = 'UI/UX Design & Figma'
UNION ALL SELECT '3601010000000037', id_skill, 'Intermediate' FROM skill WHERE nama_skill = 'React & Next.js'
UNION ALL SELECT '3601010000000038', id_skill, 'Advanced' FROM skill WHERE nama_skill = 'AWS / GCP Cloud Architecture'
UNION ALL SELECT '3601010000000038', id_skill, 'Beginner' FROM skill WHERE nama_skill = 'Docker & Kubernetes'
UNION ALL SELECT '3601010000000038', id_skill, 'Advanced' FROM skill WHERE nama_skill = 'Linux System Administration'
UNION ALL SELECT '3601010000000038', id_skill, 'Beginner' FROM skill WHERE nama_skill = 'Git & Version Control'
UNION ALL SELECT '3601010000000039', id_skill, 'Beginner' FROM skill WHERE nama_skill = 'Python'
UNION ALL SELECT '3601010000000039', id_skill, 'Intermediate' FROM skill WHERE nama_skill = 'Cybersecurity & Ethical Hacking'
UNION ALL SELECT '3601010000000039', id_skill, 'Intermediate' FROM skill WHERE nama_skill = 'SQL'
UNION ALL SELECT '3601010000000040', id_skill, 'Intermediate' FROM skill WHERE nama_skill = 'Public Speaking & Tech Pitch'
UNION ALL SELECT '3601010000000040', id_skill, 'Advanced' FROM skill WHERE nama_skill = 'UI/UX Design & Figma'
UNION ALL SELECT '3601010000000040', id_skill, 'Intermediate' FROM skill WHERE nama_skill = 'React & Next.js'
UNION ALL SELECT '3601010000000041', id_skill, 'Beginner' FROM skill WHERE nama_skill = 'JavaScript & TypeScript'
UNION ALL SELECT '3601010000000041', id_skill, 'Beginner' FROM skill WHERE nama_skill = 'SQL'
UNION ALL SELECT '3601010000000041', id_skill, 'Intermediate' FROM skill WHERE nama_skill = 'Git & Version Control'
UNION ALL SELECT '3601010000000041', id_skill, 'Intermediate' FROM skill WHERE nama_skill = 'Automated Testing (Selenium/Cypress)'
UNION ALL SELECT '3601010000000042', id_skill, 'Advanced' FROM skill WHERE nama_skill = 'Excel & Analytics'
UNION ALL SELECT '3601010000000042', id_skill, 'Intermediate' FROM skill WHERE nama_skill = 'Leadership & Agile/Scrum'
UNION ALL SELECT '3601010000000042', id_skill, 'Intermediate' FROM skill WHERE nama_skill = 'Public Speaking & Tech Pitch'
UNION ALL SELECT '3601010000000042', id_skill, 'Advanced' FROM skill WHERE nama_skill = 'Data Analysis & Tableau'
UNION ALL SELECT '3601010000000043', id_skill, 'Intermediate' FROM skill WHERE nama_skill = 'Excel & Analytics'
UNION ALL SELECT '3601010000000043', id_skill, 'Advanced' FROM skill WHERE nama_skill = 'SQL'
UNION ALL SELECT '3601010000000043', id_skill, 'Beginner' FROM skill WHERE nama_skill = 'Data Analysis & Tableau'
UNION ALL SELECT '3601010000000043', id_skill, 'Beginner' FROM skill WHERE nama_skill = 'Python'
UNION ALL SELECT '3601010000000044', id_skill, 'Beginner' FROM skill WHERE nama_skill = 'Python'
UNION ALL SELECT '3601010000000044', id_skill, 'Beginner' FROM skill WHERE nama_skill = 'Data Analysis & Tableau'
UNION ALL SELECT '3601010000000044', id_skill, 'Advanced' FROM skill WHERE nama_skill = 'SQL'
UNION ALL SELECT '3601010000000044', id_skill, 'Advanced' FROM skill WHERE nama_skill = 'Machine Learning & PyTorch'
UNION ALL SELECT '3601010000000045', id_skill, 'Intermediate' FROM skill WHERE nama_skill = 'MySQL & PostgreSQL'
UNION ALL SELECT '3601010000000045', id_skill, 'Intermediate' FROM skill WHERE nama_skill = 'Git & Version Control'
UNION ALL SELECT '3601010000000045', id_skill, 'Advanced' FROM skill WHERE nama_skill = 'JavaScript & TypeScript'
UNION ALL SELECT '3601010000000046', id_skill, 'Intermediate' FROM skill WHERE nama_skill = 'React & Next.js'
UNION ALL SELECT '3601010000000046', id_skill, 'Intermediate' FROM skill WHERE nama_skill = 'UI/UX Design & Figma'
UNION ALL SELECT '3601010000000046', id_skill, 'Beginner' FROM skill WHERE nama_skill = 'JavaScript & TypeScript'
UNION ALL SELECT '3601010000000047', id_skill, 'Intermediate' FROM skill WHERE nama_skill = 'AWS / GCP Cloud Architecture'
UNION ALL SELECT '3601010000000047', id_skill, 'Advanced' FROM skill WHERE nama_skill = 'Docker & Kubernetes'
UNION ALL SELECT '3601010000000047', id_skill, 'Beginner' FROM skill WHERE nama_skill = 'Git & Version Control'
UNION ALL SELECT '3601010000000048', id_skill, 'Beginner' FROM skill WHERE nama_skill = 'SQL'
UNION ALL SELECT '3601010000000048', id_skill, 'Intermediate' FROM skill WHERE nama_skill = 'Python'
UNION ALL SELECT '3601010000000048', id_skill, 'Intermediate' FROM skill WHERE nama_skill = 'Cybersecurity & Ethical Hacking'
UNION ALL SELECT '3601010000000049', id_skill, 'Intermediate' FROM skill WHERE nama_skill = 'React & Next.js'
UNION ALL SELECT '3601010000000049', id_skill, 'Intermediate' FROM skill WHERE nama_skill = 'UI/UX Design & Figma'
UNION ALL SELECT '3601010000000049', id_skill, 'Intermediate' FROM skill WHERE nama_skill = 'Public Speaking & Tech Pitch'
UNION ALL SELECT '3601010000000050', id_skill, 'Beginner' FROM skill WHERE nama_skill = 'JavaScript & TypeScript'
UNION ALL SELECT '3601010000000050', id_skill, 'Beginner' FROM skill WHERE nama_skill = 'SQL'
UNION ALL SELECT '3601010000000050', id_skill, 'Beginner' FROM skill WHERE nama_skill = 'Automated Testing (Selenium/Cypress)'
UNION ALL SELECT '3601010000000050', id_skill, 'Advanced' FROM skill WHERE nama_skill = 'Git & Version Control'
UNION ALL SELECT '3601010000000051', id_skill, 'Advanced' FROM skill WHERE nama_skill = 'Excel & Analytics'
UNION ALL SELECT '3601010000000051', id_skill, 'Intermediate' FROM skill WHERE nama_skill = 'Leadership & Agile/Scrum'
UNION ALL SELECT '3601010000000051', id_skill, 'Intermediate' FROM skill WHERE nama_skill = 'Public Speaking & Tech Pitch'
UNION ALL SELECT '3601010000000051', id_skill, 'Intermediate' FROM skill WHERE nama_skill = 'Data Analysis & Tableau'
UNION ALL SELECT '3601010000000052', id_skill, 'Intermediate' FROM skill WHERE nama_skill = 'Excel & Analytics'
UNION ALL SELECT '3601010000000052', id_skill, 'Intermediate' FROM skill WHERE nama_skill = 'Machine Learning & PyTorch'
UNION ALL SELECT '3601010000000052', id_skill, 'Intermediate' FROM skill WHERE nama_skill = 'Data Analysis & Tableau'
UNION ALL SELECT '3601010000000053', id_skill, 'Intermediate' FROM skill WHERE nama_skill = 'Machine Learning & PyTorch'
UNION ALL SELECT '3601010000000053', id_skill, 'Beginner' FROM skill WHERE nama_skill = 'SQL'
UNION ALL SELECT '3601010000000053', id_skill, 'Beginner' FROM skill WHERE nama_skill = 'Python'
UNION ALL SELECT '3601010000000054', id_skill, 'Beginner' FROM skill WHERE nama_skill = 'SQL'
UNION ALL SELECT '3601010000000054', id_skill, 'Intermediate' FROM skill WHERE nama_skill = 'JavaScript & TypeScript'
UNION ALL SELECT '3601010000000054', id_skill, 'Beginner' FROM skill WHERE nama_skill = 'PHP & Laravel'
UNION ALL SELECT '3601010000000055', id_skill, 'Intermediate' FROM skill WHERE nama_skill = 'UI/UX Design & Figma'
UNION ALL SELECT '3601010000000055', id_skill, 'Intermediate' FROM skill WHERE nama_skill = 'React & Next.js'
UNION ALL SELECT '3601010000000055', id_skill, 'Beginner' FROM skill WHERE nama_skill = 'Git & Version Control'
UNION ALL SELECT '3601010000000055', id_skill, 'Intermediate' FROM skill WHERE nama_skill = 'JavaScript & TypeScript'
UNION ALL SELECT '3601010000000056', id_skill, 'Beginner' FROM skill WHERE nama_skill = 'Docker & Kubernetes'
UNION ALL SELECT '3601010000000056', id_skill, 'Advanced' FROM skill WHERE nama_skill = 'Git & Version Control'
UNION ALL SELECT '3601010000000056', id_skill, 'Intermediate' FROM skill WHERE nama_skill = 'Linux System Administration'
UNION ALL SELECT '3601010000000056', id_skill, 'Intermediate' FROM skill WHERE nama_skill = 'AWS / GCP Cloud Architecture'
UNION ALL SELECT '3601010000000057', id_skill, 'Advanced' FROM skill WHERE nama_skill = 'Linux System Administration'
UNION ALL SELECT '3601010000000057', id_skill, 'Advanced' FROM skill WHERE nama_skill = 'Cybersecurity & Ethical Hacking'
UNION ALL SELECT '3601010000000057', id_skill, 'Intermediate' FROM skill WHERE nama_skill = 'SQL'
UNION ALL SELECT '3601010000000057', id_skill, 'Beginner' FROM skill WHERE nama_skill = 'Python'
UNION ALL SELECT '3601010000000058', id_skill, 'Beginner' FROM skill WHERE nama_skill = 'React & Next.js'
UNION ALL SELECT '3601010000000058', id_skill, 'Intermediate' FROM skill WHERE nama_skill = 'Public Speaking & Tech Pitch'
UNION ALL SELECT '3601010000000058', id_skill, 'Intermediate' FROM skill WHERE nama_skill = 'UI/UX Design & Figma'
UNION ALL SELECT '3601010000000059', id_skill, 'Intermediate' FROM skill WHERE nama_skill = 'JavaScript & TypeScript'
UNION ALL SELECT '3601010000000059', id_skill, 'Beginner' FROM skill WHERE nama_skill = 'SQL'
UNION ALL SELECT '3601010000000059', id_skill, 'Intermediate' FROM skill WHERE nama_skill = 'Automated Testing (Selenium/Cypress)'
UNION ALL SELECT '3601010000000060', id_skill, 'Advanced' FROM skill WHERE nama_skill = 'Public Speaking & Tech Pitch'
UNION ALL SELECT '3601010000000060', id_skill, 'Intermediate' FROM skill WHERE nama_skill = 'Data Analysis & Tableau'
UNION ALL SELECT '3601010000000060', id_skill, 'Advanced' FROM skill WHERE nama_skill = 'Excel & Analytics'
UNION ALL SELECT '3601010000000061', id_skill, 'Intermediate' FROM skill WHERE nama_skill = 'Excel & Analytics'
UNION ALL SELECT '3601010000000061', id_skill, 'Intermediate' FROM skill WHERE nama_skill = 'Data Analysis & Tableau'
UNION ALL SELECT '3601010000000061', id_skill, 'Beginner' FROM skill WHERE nama_skill = 'Machine Learning & PyTorch'
UNION ALL SELECT '3601010000000061', id_skill, 'Beginner' FROM skill WHERE nama_skill = 'SQL'
UNION ALL SELECT '3601010000000061', id_skill, 'Intermediate' FROM skill WHERE nama_skill = 'Python'
UNION ALL SELECT '3601010000000062', id_skill, 'Beginner' FROM skill WHERE nama_skill = 'Machine Learning & PyTorch'
UNION ALL SELECT '3601010000000062', id_skill, 'Intermediate' FROM skill WHERE nama_skill = 'Data Analysis & Tableau'
UNION ALL SELECT '3601010000000062', id_skill, 'Intermediate' FROM skill WHERE nama_skill = 'SQL'
UNION ALL SELECT '3601010000000062', id_skill, 'Advanced' FROM skill WHERE nama_skill = 'Python'
UNION ALL SELECT '3601010000000063', id_skill, 'Intermediate' FROM skill WHERE nama_skill = 'JavaScript & TypeScript'
UNION ALL SELECT '3601010000000063', id_skill, 'Intermediate' FROM skill WHERE nama_skill = 'PHP & Laravel'
UNION ALL SELECT '3601010000000063', id_skill, 'Intermediate' FROM skill WHERE nama_skill = 'Git & Version Control'
UNION ALL SELECT '3601010000000064', id_skill, 'Advanced' FROM skill WHERE nama_skill = 'JavaScript & TypeScript'
UNION ALL SELECT '3601010000000064', id_skill, 'Intermediate' FROM skill WHERE nama_skill = 'Git & Version Control'
UNION ALL SELECT '3601010000000064', id_skill, 'Beginner' FROM skill WHERE nama_skill = 'UI/UX Design & Figma'
UNION ALL SELECT '3601010000000065', id_skill, 'Beginner' FROM skill WHERE nama_skill = 'AWS / GCP Cloud Architecture'
UNION ALL SELECT '3601010000000065', id_skill, 'Intermediate' FROM skill WHERE nama_skill = 'Git & Version Control'
UNION ALL SELECT '3601010000000065', id_skill, 'Intermediate' FROM skill WHERE nama_skill = 'Docker & Kubernetes'
UNION ALL SELECT '3601010000000066', id_skill, 'Advanced' FROM skill WHERE nama_skill = 'Cybersecurity & Ethical Hacking'
UNION ALL SELECT '3601010000000066', id_skill, 'Intermediate' FROM skill WHERE nama_skill = 'SQL'
UNION ALL SELECT '3601010000000066', id_skill, 'Advanced' FROM skill WHERE nama_skill = 'Python'
UNION ALL SELECT '3601010000000066', id_skill, 'Intermediate' FROM skill WHERE nama_skill = 'Linux System Administration'
UNION ALL SELECT '3601010000000067', id_skill, 'Advanced' FROM skill WHERE nama_skill = 'UI/UX Design & Figma'
UNION ALL SELECT '3601010000000067', id_skill, 'Intermediate' FROM skill WHERE nama_skill = 'React & Next.js'
UNION ALL SELECT '3601010000000067', id_skill, 'Intermediate' FROM skill WHERE nama_skill = 'Public Speaking & Tech Pitch'
UNION ALL SELECT '3601010000000068', id_skill, 'Advanced' FROM skill WHERE nama_skill = 'SQL'
UNION ALL SELECT '3601010000000068', id_skill, 'Intermediate' FROM skill WHERE nama_skill = 'Automated Testing (Selenium/Cypress)'
UNION ALL SELECT '3601010000000068', id_skill, 'Beginner' FROM skill WHERE nama_skill = 'Git & Version Control'
UNION ALL SELECT '3601010000000068', id_skill, 'Advanced' FROM skill WHERE nama_skill = 'JavaScript & TypeScript'
UNION ALL SELECT '3601010000000069', id_skill, 'Intermediate' FROM skill WHERE nama_skill = 'Leadership & Agile/Scrum'
UNION ALL SELECT '3601010000000069', id_skill, 'Beginner' FROM skill WHERE nama_skill = 'Public Speaking & Tech Pitch'
UNION ALL SELECT '3601010000000069', id_skill, 'Intermediate' FROM skill WHERE nama_skill = 'Data Analysis & Tableau'
UNION ALL SELECT '3601010000000069', id_skill, 'Advanced' FROM skill WHERE nama_skill = 'Excel & Analytics'
UNION ALL SELECT '3601010000000070', id_skill, 'Advanced' FROM skill WHERE nama_skill = 'Data Analysis & Tableau'
UNION ALL SELECT '3601010000000070', id_skill, 'Intermediate' FROM skill WHERE nama_skill = 'Excel & Analytics'
UNION ALL SELECT '3601010000000070', id_skill, 'Advanced' FROM skill WHERE nama_skill = 'Machine Learning & PyTorch'
UNION ALL SELECT '3601010000000071', id_skill, 'Advanced' FROM skill WHERE nama_skill = 'Data Analysis & Tableau'
UNION ALL SELECT '3601010000000071', id_skill, 'Intermediate' FROM skill WHERE nama_skill = 'Machine Learning & PyTorch'
UNION ALL SELECT '3601010000000071', id_skill, 'Intermediate' FROM skill WHERE nama_skill = 'Python'
UNION ALL SELECT '3601010000000071', id_skill, 'Intermediate' FROM skill WHERE nama_skill = 'SQL'
UNION ALL SELECT '3601010000000072', id_skill, 'Intermediate' FROM skill WHERE nama_skill = 'MySQL & PostgreSQL'
UNION ALL SELECT '3601010000000072', id_skill, 'Beginner' FROM skill WHERE nama_skill = 'Git & Version Control'
UNION ALL SELECT '3601010000000072', id_skill, 'Beginner' FROM skill WHERE nama_skill = 'PHP & Laravel'
UNION ALL SELECT '3601010000000072', id_skill, 'Intermediate' FROM skill WHERE nama_skill = 'JavaScript & TypeScript'
UNION ALL SELECT '3601010000000073', id_skill, 'Advanced' FROM skill WHERE nama_skill = 'UI/UX Design & Figma'
UNION ALL SELECT '3601010000000073', id_skill, 'Intermediate' FROM skill WHERE nama_skill = 'React & Next.js'
UNION ALL SELECT '3601010000000073', id_skill, 'Intermediate' FROM skill WHERE nama_skill = 'JavaScript & TypeScript'
UNION ALL SELECT '3601010000000073', id_skill, 'Intermediate' FROM skill WHERE nama_skill = 'Git & Version Control'
UNION ALL SELECT '3601010000000074', id_skill, 'Beginner' FROM skill WHERE nama_skill = 'Docker & Kubernetes'
UNION ALL SELECT '3601010000000074', id_skill, 'Beginner' FROM skill WHERE nama_skill = 'AWS / GCP Cloud Architecture'
UNION ALL SELECT '3601010000000074', id_skill, 'Advanced' FROM skill WHERE nama_skill = 'Linux System Administration'
UNION ALL SELECT '3601010000000074', id_skill, 'Intermediate' FROM skill WHERE nama_skill = 'Git & Version Control'
UNION ALL SELECT '3601010000000075', id_skill, 'Beginner' FROM skill WHERE nama_skill = 'Python'
UNION ALL SELECT '3601010000000075', id_skill, 'Intermediate' FROM skill WHERE nama_skill = 'SQL'
UNION ALL SELECT '3601010000000075', id_skill, 'Intermediate' FROM skill WHERE nama_skill = 'Linux System Administration'
UNION ALL SELECT '3601010000000075', id_skill, 'Beginner' FROM skill WHERE nama_skill = 'Cybersecurity & Ethical Hacking'
UNION ALL SELECT '3601010000000076', id_skill, 'Intermediate' FROM skill WHERE nama_skill = 'Public Speaking & Tech Pitch'
UNION ALL SELECT '3601010000000076', id_skill, 'Advanced' FROM skill WHERE nama_skill = 'UI/UX Design & Figma'
UNION ALL SELECT '3601010000000076', id_skill, 'Intermediate' FROM skill WHERE nama_skill = 'React & Next.js'
UNION ALL SELECT '3601010000000077', id_skill, 'Beginner' FROM skill WHERE nama_skill = 'Automated Testing (Selenium/Cypress)'
UNION ALL SELECT '3601010000000077', id_skill, 'Advanced' FROM skill WHERE nama_skill = 'JavaScript & TypeScript'
UNION ALL SELECT '3601010000000077', id_skill, 'Intermediate' FROM skill WHERE nama_skill = 'Git & Version Control'
UNION ALL SELECT '3601010000000078', id_skill, 'Advanced' FROM skill WHERE nama_skill = 'Public Speaking & Tech Pitch'
UNION ALL SELECT '3601010000000078', id_skill, 'Intermediate' FROM skill WHERE nama_skill = 'Excel & Analytics'
UNION ALL SELECT '3601010000000078', id_skill, 'Intermediate' FROM skill WHERE nama_skill = 'Leadership & Agile/Scrum'
UNION ALL SELECT '3601010000000078', id_skill, 'Advanced' FROM skill WHERE nama_skill = 'Data Analysis & Tableau'
UNION ALL SELECT '3601010000000079', id_skill, 'Intermediate' FROM skill WHERE nama_skill = 'Excel & Analytics'
UNION ALL SELECT '3601010000000079', id_skill, 'Advanced' FROM skill WHERE nama_skill = 'Data Analysis & Tableau'
UNION ALL SELECT '3601010000000079', id_skill, 'Intermediate' FROM skill WHERE nama_skill = 'Python'
UNION ALL SELECT '3601010000000080', id_skill, 'Intermediate' FROM skill WHERE nama_skill = 'Data Analysis & Tableau'
UNION ALL SELECT '3601010000000080', id_skill, 'Intermediate' FROM skill WHERE nama_skill = 'Python'
UNION ALL SELECT '3601010000000080', id_skill, 'Intermediate' FROM skill WHERE nama_skill = 'SQL'
UNION ALL SELECT '3601010000000081', id_skill, 'Beginner' FROM skill WHERE nama_skill = 'JavaScript & TypeScript'
UNION ALL SELECT '3601010000000081', id_skill, 'Intermediate' FROM skill WHERE nama_skill = 'Git & Version Control'
UNION ALL SELECT '3601010000000081', id_skill, 'Advanced' FROM skill WHERE nama_skill = 'PHP & Laravel'
UNION ALL SELECT '3601010000000081', id_skill, 'Beginner' FROM skill WHERE nama_skill = 'SQL'
UNION ALL SELECT '3601010000000082', id_skill, 'Beginner' FROM skill WHERE nama_skill = 'React & Next.js'
UNION ALL SELECT '3601010000000082', id_skill, 'Intermediate' FROM skill WHERE nama_skill = 'UI/UX Design & Figma'
UNION ALL SELECT '3601010000000082', id_skill, 'Intermediate' FROM skill WHERE nama_skill = 'JavaScript & TypeScript'
UNION ALL SELECT '3601010000000082', id_skill, 'Intermediate' FROM skill WHERE nama_skill = 'Git & Version Control'
UNION ALL SELECT '3601010000000083', id_skill, 'Intermediate' FROM skill WHERE nama_skill = 'AWS / GCP Cloud Architecture'
UNION ALL SELECT '3601010000000083', id_skill, 'Advanced' FROM skill WHERE nama_skill = 'Linux System Administration'
UNION ALL SELECT '3601010000000083', id_skill, 'Intermediate' FROM skill WHERE nama_skill = 'Docker & Kubernetes'
UNION ALL SELECT '3601010000000084', id_skill, 'Intermediate' FROM skill WHERE nama_skill = 'Python'
UNION ALL SELECT '3601010000000084', id_skill, 'Intermediate' FROM skill WHERE nama_skill = 'SQL'
UNION ALL SELECT '3601010000000084', id_skill, 'Intermediate' FROM skill WHERE nama_skill = 'Cybersecurity & Ethical Hacking'
UNION ALL SELECT '3601010000000084', id_skill, 'Intermediate' FROM skill WHERE nama_skill = 'Linux System Administration'
UNION ALL SELECT '3601010000000085', id_skill, 'Advanced' FROM skill WHERE nama_skill = 'Public Speaking & Tech Pitch'
UNION ALL SELECT '3601010000000085', id_skill, 'Beginner' FROM skill WHERE nama_skill = 'React & Next.js'
UNION ALL SELECT '3601010000000085', id_skill, 'Intermediate' FROM skill WHERE nama_skill = 'UI/UX Design & Figma'
UNION ALL SELECT '3601010000000086', id_skill, 'Intermediate' FROM skill WHERE nama_skill = 'Git & Version Control'
UNION ALL SELECT '3601010000000086', id_skill, 'Intermediate' FROM skill WHERE nama_skill = 'JavaScript & TypeScript'
UNION ALL SELECT '3601010000000086', id_skill, 'Advanced' FROM skill WHERE nama_skill = 'Automated Testing (Selenium/Cypress)'
UNION ALL SELECT '3601010000000087', id_skill, 'Advanced' FROM skill WHERE nama_skill = 'Data Analysis & Tableau'
UNION ALL SELECT '3601010000000087', id_skill, 'Advanced' FROM skill WHERE nama_skill = 'Excel & Analytics'
UNION ALL SELECT '3601010000000087', id_skill, 'Intermediate' FROM skill WHERE nama_skill = 'Public Speaking & Tech Pitch'
UNION ALL SELECT '3601010000000088', id_skill, 'Intermediate' FROM skill WHERE nama_skill = 'SQL'
UNION ALL SELECT '3601010000000088', id_skill, 'Intermediate' FROM skill WHERE nama_skill = 'Machine Learning & PyTorch'
UNION ALL SELECT '3601010000000088', id_skill, 'Advanced' FROM skill WHERE nama_skill = 'Data Analysis & Tableau'
UNION ALL SELECT '3601010000000089', id_skill, 'Beginner' FROM skill WHERE nama_skill = 'Machine Learning & PyTorch'
UNION ALL SELECT '3601010000000089', id_skill, 'Beginner' FROM skill WHERE nama_skill = 'SQL'
UNION ALL SELECT '3601010000000089', id_skill, 'Beginner' FROM skill WHERE nama_skill = 'Python'
UNION ALL SELECT '3601010000000089', id_skill, 'Beginner' FROM skill WHERE nama_skill = 'Data Analysis & Tableau'
UNION ALL SELECT '3601010000000090', id_skill, 'Intermediate' FROM skill WHERE nama_skill = 'JavaScript & TypeScript'
UNION ALL SELECT '3601010000000090', id_skill, 'Beginner' FROM skill WHERE nama_skill = 'MySQL & PostgreSQL'
UNION ALL SELECT '3601010000000090', id_skill, 'Advanced' FROM skill WHERE nama_skill = 'PHP & Laravel'
UNION ALL SELECT '3601010000000090', id_skill, 'Intermediate' FROM skill WHERE nama_skill = 'Git & Version Control'
UNION ALL SELECT '3601010000000091', id_skill, 'Intermediate' FROM skill WHERE nama_skill = 'UI/UX Design & Figma'
UNION ALL SELECT '3601010000000091', id_skill, 'Intermediate' FROM skill WHERE nama_skill = 'JavaScript & TypeScript'
UNION ALL SELECT '3601010000000091', id_skill, 'Intermediate' FROM skill WHERE nama_skill = 'React & Next.js'
UNION ALL SELECT '3601010000000091', id_skill, 'Intermediate' FROM skill WHERE nama_skill = 'Git & Version Control'
UNION ALL SELECT '3601010000000092', id_skill, 'Advanced' FROM skill WHERE nama_skill = 'AWS / GCP Cloud Architecture'
UNION ALL SELECT '3601010000000092', id_skill, 'Beginner' FROM skill WHERE nama_skill = 'Linux System Administration'
UNION ALL SELECT '3601010000000092', id_skill, 'Beginner' FROM skill WHERE nama_skill = 'Docker & Kubernetes'
UNION ALL SELECT '3601010000000092', id_skill, 'Advanced' FROM skill WHERE nama_skill = 'Git & Version Control'
UNION ALL SELECT '3601010000000093', id_skill, 'Intermediate' FROM skill WHERE nama_skill = 'Python'
UNION ALL SELECT '3601010000000093', id_skill, 'Intermediate' FROM skill WHERE nama_skill = 'Linux System Administration'
UNION ALL SELECT '3601010000000093', id_skill, 'Intermediate' FROM skill WHERE nama_skill = 'SQL'
UNION ALL SELECT '3601010000000094', id_skill, 'Beginner' FROM skill WHERE nama_skill = 'React & Next.js'
UNION ALL SELECT '3601010000000094', id_skill, 'Intermediate' FROM skill WHERE nama_skill = 'UI/UX Design & Figma'
UNION ALL SELECT '3601010000000094', id_skill, 'Intermediate' FROM skill WHERE nama_skill = 'Public Speaking & Tech Pitch'
UNION ALL SELECT '3601010000000095', id_skill, 'Intermediate' FROM skill WHERE nama_skill = 'Automated Testing (Selenium/Cypress)'
UNION ALL SELECT '3601010000000095', id_skill, 'Intermediate' FROM skill WHERE nama_skill = 'SQL'
UNION ALL SELECT '3601010000000095', id_skill, 'Intermediate' FROM skill WHERE nama_skill = 'JavaScript & TypeScript'
UNION ALL SELECT '3601010000000095', id_skill, 'Advanced' FROM skill WHERE nama_skill = 'Git & Version Control'
UNION ALL SELECT '3601010000000096', id_skill, 'Intermediate' FROM skill WHERE nama_skill = 'Public Speaking & Tech Pitch'
UNION ALL SELECT '3601010000000096', id_skill, 'Intermediate' FROM skill WHERE nama_skill = 'Leadership & Agile/Scrum'
UNION ALL SELECT '3601010000000096', id_skill, 'Intermediate' FROM skill WHERE nama_skill = 'Data Analysis & Tableau'
UNION ALL SELECT '3601010000000096', id_skill, 'Advanced' FROM skill WHERE nama_skill = 'Excel & Analytics';

-- 3. Lamaran 2025-2026 (cv_file 'dummy/...' = penanda data dummy)
INSERT INTO application (nik, id_job, cv_file, cover_letter, applied_at, current_status) VALUES
('3601010000000091', (SELECT id_job FROM job WHERE nama_job = 'Internship People Analytics'), 'dummy/cv_001.pdf', 'Lamaran data dummy untuk analisis OLAP.', '2025-01-03 12:40:00', 'Rejected'),
('3601010000000025', (SELECT id_job FROM job WHERE nama_job = 'Internship People Analytics'), 'dummy/cv_002.pdf', 'Lamaran data dummy untuk analisis OLAP.', '2025-01-04 16:20:00', 'Rejected'),
('3601010000000072', (SELECT id_job FROM job WHERE nama_job = 'Internship Security Analyst'), 'dummy/cv_003.pdf', 'Lamaran data dummy untuk analisis OLAP.', '2025-01-10 12:45:00', 'Accepted'),
('3601010000000042', (SELECT id_job FROM job WHERE nama_job = 'Internship Web Developer'), 'dummy/cv_004.pdf', 'Lamaran data dummy untuk analisis OLAP.', '2025-01-13 09:50:00', 'Rejected'),
('3601010000000096', (SELECT id_job FROM job WHERE nama_job = 'Management Trainee - Data & AI'), 'dummy/cv_005.pdf', 'Lamaran data dummy untuk analisis OLAP.', '2025-01-16 09:40:00', 'Rejected'),
('3601010000000033', (SELECT id_job FROM job WHERE nama_job = 'Talent Acquisition Specialist'), 'dummy/cv_006.pdf', 'Lamaran data dummy untuk analisis OLAP.', '2025-01-19 10:50:00', 'Rejected'),
('3601010000000069', (SELECT id_job FROM job WHERE nama_job = 'Talent Acquisition Specialist'), 'dummy/cv_007.pdf', 'Lamaran data dummy untuk analisis OLAP.', '2025-01-22 09:40:00', 'Rejected'),
('3601010000000009', (SELECT id_job FROM job WHERE nama_job = 'PKL Desain Antarmuka'), 'dummy/cv_008.pdf', 'Lamaran data dummy untuk analisis OLAP.', '2025-01-23 15:10:00', 'Rejected'),
('3601010000000010', (SELECT id_job FROM job WHERE nama_job = 'PKL Administrasi People Ops'), 'dummy/cv_009.pdf', 'Lamaran data dummy untuk analisis OLAP.', '2025-01-30 15:50:00', 'Rejected'),
('3601010000000029', (SELECT id_job FROM job WHERE nama_job = 'Management Trainee - Quality Engineering'), 'dummy/cv_010.pdf', 'Lamaran data dummy untuk analisis OLAP.', '2025-01-31 12:15:00', 'Rejected'),
('3601010000000060', (SELECT id_job FROM job WHERE nama_job = 'Management Trainee - Cloud Operations'), 'dummy/cv_011.pdf', 'Lamaran data dummy untuk analisis OLAP.', '2025-01-31 13:00:00', 'Rejected'),
('3601010000000015', (SELECT id_job FROM job WHERE nama_job = 'PKL Keamanan Jaringan'), 'dummy/cv_012.pdf', 'Lamaran data dummy untuk analisis OLAP.', '2025-02-06 11:00:00', 'Rejected'),
('3601010000000076', (SELECT id_job FROM job WHERE nama_job = 'Internship UI/UX Designer'), 'dummy/cv_013.pdf', 'Lamaran data dummy untuk analisis OLAP.', '2025-02-07 09:50:00', 'Rejected'),
('3601010000000056', (SELECT id_job FROM job WHERE nama_job = 'Cyber Security Analyst'), 'dummy/cv_014.pdf', 'Lamaran data dummy untuk analisis OLAP.', '2025-02-08 16:00:00', 'Rejected'),
('3601010000000059', (SELECT id_job FROM job WHERE nama_job = 'Management Trainee - Product Management'), 'dummy/cv_015.pdf', 'Lamaran data dummy untuk analisis OLAP.', '2025-02-11 15:30:00', 'Rejected'),
('3601010000000052', (SELECT id_job FROM job WHERE nama_job = 'Management Trainee - IT Leadership'), 'dummy/cv_016.pdf', 'Lamaran data dummy untuk analisis OLAP.', '2025-02-18 10:20:00', 'Rejected'),
('3601010000000023', (SELECT id_job FROM job WHERE nama_job = 'PKL Software Tester'), 'dummy/cv_017.pdf', 'Lamaran data dummy untuk analisis OLAP.', '2025-02-22 14:20:00', 'Accepted'),
('3601010000000050', (SELECT id_job FROM job WHERE nama_job = 'QA Automation Engineer'), 'dummy/cv_018.pdf', 'Lamaran data dummy untuk analisis OLAP.', '2025-02-25 14:15:00', 'Rejected'),
('3601010000000018', (SELECT id_job FROM job WHERE nama_job = 'PKL Desain Antarmuka'), 'dummy/cv_019.pdf', 'Lamaran data dummy untuk analisis OLAP.', '2025-02-28 11:50:00', 'Rejected'),
('3601010000000055', (SELECT id_job FROM job WHERE nama_job = 'Management Trainee - People Operations'), 'dummy/cv_020.pdf', 'Lamaran data dummy untuk analisis OLAP.', '2025-03-02 16:40:00', 'Rejected'),
('3601010000000082', (SELECT id_job FROM job WHERE nama_job = 'Internship Cloud Engineer'), 'dummy/cv_021.pdf', 'Lamaran data dummy untuk analisis OLAP.', '2025-03-03 10:10:00', 'Rejected'),
('3601010000000074', (SELECT id_job FROM job WHERE nama_job = 'Cloud DevOps Specialist'), 'dummy/cv_022.pdf', 'Lamaran data dummy untuk analisis OLAP.', '2025-03-05 10:10:00', 'Rejected'),
('3601010000000056', (SELECT id_job FROM job WHERE nama_job = 'IT Support & System Administrator'), 'dummy/cv_023.pdf', 'Lamaran data dummy untuk analisis OLAP.', '2025-03-06 13:30:00', 'Rejected'),
('3601010000000091', (SELECT id_job FROM job WHERE nama_job = 'Mobile Application Developer'), 'dummy/cv_024.pdf', 'Lamaran data dummy untuk analisis OLAP.', '2025-03-12 13:45:00', 'Rejected'),
('3601010000000014', (SELECT id_job FROM job WHERE nama_job = 'PKL Data Entry & Analisis'), 'dummy/cv_025.pdf', 'Lamaran data dummy untuk analisis OLAP.', '2025-03-15 11:45:00', 'Rejected'),
('3601010000000068', (SELECT id_job FROM job WHERE nama_job = 'Internship QA Tester'), 'dummy/cv_026.pdf', 'Lamaran data dummy untuk analisis OLAP.', '2025-03-15 14:00:00', 'Rejected'),
('3601010000000038', (SELECT id_job FROM job WHERE nama_job = 'Management Trainee - Cyber Governance'), 'dummy/cv_027.pdf', 'Lamaran data dummy untuk analisis OLAP.', '2025-03-16 13:45:00', 'Rejected'),
('3601010000000005', (SELECT id_job FROM job WHERE nama_job = 'PKL Administrasi People Ops'), 'dummy/cv_028.pdf', 'Lamaran data dummy untuk analisis OLAP.', '2025-03-17 14:20:00', 'Rejected'),
('3601010000000043', (SELECT id_job FROM job WHERE nama_job = 'Data Analyst'), 'dummy/cv_029.pdf', 'Lamaran data dummy untuk analisis OLAP.', '2025-03-18 16:15:00', 'Accepted'),
('3601010000000076', (SELECT id_job FROM job WHERE nama_job = 'Internship Data Science & AI'), 'dummy/cv_030.pdf', 'Lamaran data dummy untuk analisis OLAP.', '2025-03-19 08:20:00', 'Rejected'),
('3601010000000004', (SELECT id_job FROM job WHERE nama_job = 'PKL Data Entry & Analisis'), 'dummy/cv_031.pdf', 'Lamaran data dummy untuk analisis OLAP.', '2025-03-20 16:45:00', 'Rejected'),
('3601010000000021', (SELECT id_job FROM job WHERE nama_job = 'PKL IT Support & Jaringan'), 'dummy/cv_032.pdf', 'Lamaran data dummy untuk analisis OLAP.', '2025-03-23 09:20:00', 'Rejected'),
('3601010000000067', (SELECT id_job FROM job WHERE nama_job = 'UI/UX Product Designer'), 'dummy/cv_033.pdf', 'Lamaran data dummy untuk analisis OLAP.', '2025-03-24 14:45:00', 'Accepted'),
('3601010000000046', (SELECT id_job FROM job WHERE nama_job = 'Mobile Application Developer'), 'dummy/cv_034.pdf', 'Lamaran data dummy untuk analisis OLAP.', '2025-03-26 09:20:00', 'Rejected'),
('3601010000000018', (SELECT id_job FROM job WHERE nama_job = 'PKL Web Developer Junior'), 'dummy/cv_035.pdf', 'Lamaran data dummy untuk analisis OLAP.', '2025-03-31 13:15:00', 'Rejected'),
('3601010000000052', (SELECT id_job FROM job WHERE nama_job = 'Mobile Application Developer'), 'dummy/cv_036.pdf', 'Lamaran data dummy untuk analisis OLAP.', '2025-04-02 08:30:00', 'Rejected'),
('3601010000000030', (SELECT id_job FROM job WHERE nama_job = 'Management Trainee - Cyber Governance'), 'dummy/cv_037.pdf', 'Lamaran data dummy untuk analisis OLAP.', '2025-04-04 16:45:00', 'Rejected'),
('3601010000000078', (SELECT id_job FROM job WHERE nama_job = 'Management Trainee - Data & AI'), 'dummy/cv_038.pdf', 'Lamaran data dummy untuk analisis OLAP.', '2025-04-06 14:50:00', 'Rejected'),
('3601010000000075', (SELECT id_job FROM job WHERE nama_job = 'Internship Cloud Engineer'), 'dummy/cv_039.pdf', 'Lamaran data dummy untuk analisis OLAP.', '2025-04-08 12:20:00', 'Rejected'),
('3601010000000058', (SELECT id_job FROM job WHERE nama_job = 'UI/UX Product Designer'), 'dummy/cv_040.pdf', 'Lamaran data dummy untuk analisis OLAP.', '2025-04-09 11:00:00', 'Rejected'),
('3601010000000001', (SELECT id_job FROM job WHERE nama_job = 'PKL IT Support & Jaringan'), 'dummy/cv_041.pdf', 'Lamaran data dummy untuk analisis OLAP.', '2025-04-10 13:30:00', 'Rejected'),
('3601010000000015', (SELECT id_job FROM job WHERE nama_job = 'PKL Web Developer Junior'), 'dummy/cv_042.pdf', 'Lamaran data dummy untuk analisis OLAP.', '2025-04-16 16:20:00', 'Rejected'),
('3601010000000076', (SELECT id_job FROM job WHERE nama_job = 'UI/UX Product Designer'), 'dummy/cv_043.pdf', 'Lamaran data dummy untuk analisis OLAP.', '2025-04-19 09:15:00', 'Rejected'),
('3601010000000086', (SELECT id_job FROM job WHERE nama_job = 'QA Automation Engineer'), 'dummy/cv_044.pdf', 'Lamaran data dummy untuk analisis OLAP.', '2025-04-21 10:30:00', 'Rejected'),
('3601010000000048', (SELECT id_job FROM job WHERE nama_job = 'Cyber Security Analyst'), 'dummy/cv_045.pdf', 'Lamaran data dummy untuk analisis OLAP.', '2025-04-25 12:15:00', 'Rejected'),
('3601010000000084', (SELECT id_job FROM job WHERE nama_job = 'Cyber Security Analyst'), 'dummy/cv_046.pdf', 'Lamaran data dummy untuk analisis OLAP.', '2025-04-28 15:10:00', 'Rejected'),
('3601010000000034', (SELECT id_job FROM job WHERE nama_job = 'Internship People Analytics'), 'dummy/cv_047.pdf', 'Lamaran data dummy untuk analisis OLAP.', '2025-05-04 09:45:00', 'Rejected'),
('3601010000000078', (SELECT id_job FROM job WHERE nama_job = 'Management Trainee - Product Management'), 'dummy/cv_048.pdf', 'Lamaran data dummy untuk analisis OLAP.', '2025-05-04 14:30:00', 'Rejected'),
('3601010000000063', (SELECT id_job FROM job WHERE nama_job = 'Senior Backend Engineer'), 'dummy/cv_049.pdf', 'Lamaran data dummy untuk analisis OLAP.', '2025-05-07 08:00:00', 'Rejected'),
('3601010000000082', (SELECT id_job FROM job WHERE nama_job = 'Management Trainee - IT Leadership'), 'dummy/cv_050.pdf', 'Lamaran data dummy untuk analisis OLAP.', '2025-05-08 12:30:00', 'Rejected'),
('3601010000000077', (SELECT id_job FROM job WHERE nama_job = 'QA Automation Engineer'), 'dummy/cv_051.pdf', 'Lamaran data dummy untuk analisis OLAP.', '2025-05-13 16:30:00', 'Rejected'),
('3601010000000060', (SELECT id_job FROM job WHERE nama_job = 'Management Trainee - People Operations'), 'dummy/cv_052.pdf', 'Lamaran data dummy untuk analisis OLAP.', '2025-05-15 14:40:00', 'Rejected'),
('3601010000000078', (SELECT id_job FROM job WHERE nama_job = 'Management Trainee - Cloud Operations'), 'dummy/cv_053.pdf', 'Lamaran data dummy untuk analisis OLAP.', '2025-05-21 08:20:00', 'Rejected'),
('3601010000000042', (SELECT id_job FROM job WHERE nama_job = 'Management Trainee - Data & AI'), 'dummy/cv_054.pdf', 'Lamaran data dummy untuk analisis OLAP.', '2025-05-22 10:40:00', 'Accepted'),
('3601010000000007', (SELECT id_job FROM job WHERE nama_job = 'PKL Keamanan Jaringan'), 'dummy/cv_055.pdf', 'Lamaran data dummy untuk analisis OLAP.', '2025-05-23 11:30:00', 'Rejected'),
('3601010000000051', (SELECT id_job FROM job WHERE nama_job = 'Talent Acquisition Specialist'), 'dummy/cv_056.pdf', 'Lamaran data dummy untuk analisis OLAP.', '2025-05-25 15:10:00', 'Rejected'),
('3601010000000078', (SELECT id_job FROM job WHERE nama_job = 'Talent Acquisition Specialist'), 'dummy/cv_057.pdf', 'Lamaran data dummy untuk analisis OLAP.', '2025-05-27 10:15:00', 'Rejected'),
('3601010000000012', (SELECT id_job FROM job WHERE nama_job = 'PKL Desain Antarmuka'), 'dummy/cv_058.pdf', 'Lamaran data dummy untuk analisis OLAP.', '2025-05-27 11:00:00', 'Rejected'),
('3601010000000090', (SELECT id_job FROM job WHERE nama_job = 'Internship Web Developer'), 'dummy/cv_059.pdf', 'Lamaran data dummy untuk analisis OLAP.', '2025-05-29 10:00:00', 'Rejected'),
('3601010000000031', (SELECT id_job FROM job WHERE nama_job = 'Internship UI/UX Designer'), 'dummy/cv_060.pdf', 'Lamaran data dummy untuk analisis OLAP.', '2025-05-29 14:45:00', 'Rejected'),
('3601010000000083', (SELECT id_job FROM job WHERE nama_job = 'IT Support & System Administrator'), 'dummy/cv_061.pdf', 'Lamaran data dummy untuk analisis OLAP.', '2025-06-04 15:00:00', 'Rejected'),
('3601010000000005', (SELECT id_job FROM job WHERE nama_job = 'PKL Keamanan Jaringan'), 'dummy/cv_062.pdf', 'Lamaran data dummy untuk analisis OLAP.', '2025-06-05 11:45:00', 'Rejected'),
('3601010000000034', (SELECT id_job FROM job WHERE nama_job = 'Data Analyst'), 'dummy/cv_063.pdf', 'Lamaran data dummy untuk analisis OLAP.', '2025-06-05 15:20:00', 'Rejected'),
('3601010000000060', (SELECT id_job FROM job WHERE nama_job = 'Management Trainee - Product Management'), 'dummy/cv_064.pdf', 'Lamaran data dummy untuk analisis OLAP.', '2025-06-06 16:40:00', 'Rejected'),
('3601010000000078', (SELECT id_job FROM job WHERE nama_job = 'Management Trainee - People Operations'), 'dummy/cv_065.pdf', 'Lamaran data dummy untuk analisis OLAP.', '2025-06-07 15:30:00', 'Rejected'),
('3601010000000078', (SELECT id_job FROM job WHERE nama_job = 'Management Trainee - Cyber Governance'), 'dummy/cv_066.pdf', 'Lamaran data dummy untuk analisis OLAP.', '2025-06-10 11:30:00', 'Rejected'),
('3601010000000066', (SELECT id_job FROM job WHERE nama_job = 'Internship Security Analyst'), 'dummy/cv_067.pdf', 'Lamaran data dummy untuk analisis OLAP.', '2025-06-10 16:30:00', 'Rejected'),
('3601010000000030', (SELECT id_job FROM job WHERE nama_job = 'Internship Security Analyst'), 'dummy/cv_068.pdf', 'Lamaran data dummy untuk analisis OLAP.', '2025-06-13 13:40:00', 'Rejected'),
('3601010000000008', (SELECT id_job FROM job WHERE nama_job = 'PKL Data Entry & Analisis'), 'dummy/cv_069.pdf', 'Lamaran data dummy untuk analisis OLAP.', '2025-06-14 12:45:00', 'Accepted'),
('3601010000000063', (SELECT id_job FROM job WHERE nama_job = 'Internship QA Tester'), 'dummy/cv_070.pdf', 'Lamaran data dummy untuk analisis OLAP.', '2025-06-14 14:30:00', 'Rejected'),
('3601010000000018', (SELECT id_job FROM job WHERE nama_job = 'PKL Administrasi People Ops'), 'dummy/cv_071.pdf', 'Lamaran data dummy untuk analisis OLAP.', '2025-06-15 12:30:00', 'Rejected'),
('3601010000000007', (SELECT id_job FROM job WHERE nama_job = 'PKL Web Developer Junior'), 'dummy/cv_072.pdf', 'Lamaran data dummy untuk analisis OLAP.', '2025-06-16 12:15:00', 'Rejected'),
('3601010000000078', (SELECT id_job FROM job WHERE nama_job = 'Management Trainee - Quality Engineering'), 'dummy/cv_073.pdf', 'Lamaran data dummy untuk analisis OLAP.', '2025-06-18 15:00:00', 'Rejected'),
('3601010000000062', (SELECT id_job FROM job WHERE nama_job = 'Internship Data Science & AI'), 'dummy/cv_074.pdf', 'Lamaran data dummy untuk analisis OLAP.', '2025-06-21 12:40:00', 'Rejected'),
('3601010000000092', (SELECT id_job FROM job WHERE nama_job = 'Cloud DevOps Specialist'), 'dummy/cv_075.pdf', 'Lamaran data dummy untuk analisis OLAP.', '2025-06-23 08:40:00', 'Accepted'),
('3601010000000052', (SELECT id_job FROM job WHERE nama_job = 'Data Analyst'), 'dummy/cv_076.pdf', 'Lamaran data dummy untuk analisis OLAP.', '2025-06-23 12:50:00', 'Rejected'),
('3601010000000019', (SELECT id_job FROM job WHERE nama_job = 'PKL Software Tester'), 'dummy/cv_077.pdf', 'Lamaran data dummy untuk analisis OLAP.', '2025-06-27 09:50:00', 'Rejected'),
('3601010000000001', (SELECT id_job FROM job WHERE nama_job = 'PKL Administrasi People Ops'), 'dummy/cv_078.pdf', 'Lamaran data dummy untuk analisis OLAP.', '2025-07-01 11:40:00', 'Rejected'),
('3601010000000085', (SELECT id_job FROM job WHERE nama_job = 'UI/UX Product Designer'), 'dummy/cv_079.pdf', 'Lamaran data dummy untuk analisis OLAP.', '2025-07-08 10:00:00', 'Rejected'),
('3601010000000057', (SELECT id_job FROM job WHERE nama_job = 'Cyber Security Analyst'), 'dummy/cv_080.pdf', 'Lamaran data dummy untuk analisis OLAP.', '2025-07-11 08:45:00', 'Rejected'),
('3601010000000054', (SELECT id_job FROM job WHERE nama_job = 'Internship Web Developer'), 'dummy/cv_081.pdf', 'Lamaran data dummy untuk analisis OLAP.', '2025-07-11 16:45:00', 'Rejected'),
('3601010000000009', (SELECT id_job FROM job WHERE nama_job = 'PKL Keamanan Jaringan'), 'dummy/cv_082.pdf', 'Lamaran data dummy untuk analisis OLAP.', '2025-07-13 16:50:00', 'Rejected'),
('3601010000000053', (SELECT id_job FROM job WHERE nama_job = 'Talent Acquisition Specialist'), 'dummy/cv_083.pdf', 'Lamaran data dummy untuk analisis OLAP.', '2025-07-20 15:15:00', 'Rejected'),
('3601010000000085', (SELECT id_job FROM job WHERE nama_job = 'Internship Security Analyst'), 'dummy/cv_084.pdf', 'Lamaran data dummy untuk analisis OLAP.', '2025-07-22 09:15:00', 'Rejected'),
('3601010000000066', (SELECT id_job FROM job WHERE nama_job = 'Cyber Security Analyst'), 'dummy/cv_085.pdf', 'Lamaran data dummy untuk analisis OLAP.', '2025-07-24 09:20:00', 'Accepted'),
('3601010000000061', (SELECT id_job FROM job WHERE nama_job = 'Data Analyst'), 'dummy/cv_086.pdf', 'Lamaran data dummy untuk analisis OLAP.', '2025-07-25 15:50:00', 'Rejected'),
('3601010000000096', (SELECT id_job FROM job WHERE nama_job = 'Management Trainee - Product Management'), 'dummy/cv_087.pdf', 'Lamaran data dummy untuk analisis OLAP.', '2025-07-28 08:15:00', 'Rejected'),
('3601010000000061', (SELECT id_job FROM job WHERE nama_job = 'Internship People Analytics'), 'dummy/cv_088.pdf', 'Lamaran data dummy untuk analisis OLAP.', '2025-07-30 08:50:00', 'Rejected'),
('3601010000000096', (SELECT id_job FROM job WHERE nama_job = 'Management Trainee - People Operations'), 'dummy/cv_089.pdf', 'Lamaran data dummy untuk analisis OLAP.', '2025-07-30 15:40:00', 'Rejected'),
('3601010000000079', (SELECT id_job FROM job WHERE nama_job = 'Data Analyst'), 'dummy/cv_090.pdf', 'Lamaran data dummy untuk analisis OLAP.', '2025-07-31 10:45:00', 'Accepted'),
('3601010000000060', (SELECT id_job FROM job WHERE nama_job = 'Management Trainee - Quality Engineering'), 'dummy/cv_091.pdf', 'Lamaran data dummy untuk analisis OLAP.', '2025-08-05 15:20:00', 'Rejected'),
('3601010000000065', (SELECT id_job FROM job WHERE nama_job = 'IT Support & System Administrator'), 'dummy/cv_092.pdf', 'Lamaran data dummy untuk analisis OLAP.', '2025-08-12 11:00:00', 'Rejected'),
('3601010000000025', (SELECT id_job FROM job WHERE nama_job = 'Internship Data Science & AI'), 'dummy/cv_093.pdf', 'Lamaran data dummy untuk analisis OLAP.', '2025-08-12 16:10:00', 'Accepted'),
('3601010000000055', (SELECT id_job FROM job WHERE nama_job = 'Mobile Application Developer'), 'dummy/cv_094.pdf', 'Lamaran data dummy untuk analisis OLAP.', '2025-08-13 16:10:00', 'Rejected'),
('3601010000000019', (SELECT id_job FROM job WHERE nama_job = 'PKL Data Entry & Analisis'), 'dummy/cv_095.pdf', 'Lamaran data dummy untuk analisis OLAP.', '2025-08-15 12:50:00', 'Rejected'),
('3601010000000004', (SELECT id_job FROM job WHERE nama_job = 'PKL Web Developer Junior'), 'dummy/cv_096.pdf', 'Lamaran data dummy untuk analisis OLAP.', '2025-08-17 10:30:00', 'Rejected'),
('3601010000000040', (SELECT id_job FROM job WHERE nama_job = 'Internship UI/UX Designer'), 'dummy/cv_097.pdf', 'Lamaran data dummy untuk analisis OLAP.', '2025-08-23 09:45:00', 'Rejected'),
('3601010000000022', (SELECT id_job FROM job WHERE nama_job = 'PKL Software Tester'), 'dummy/cv_098.pdf', 'Lamaran data dummy untuk analisis OLAP.', '2025-09-01 11:50:00', 'Rejected'),
('3601010000000062', (SELECT id_job FROM job WHERE nama_job = 'Internship QA Tester'), 'dummy/cv_099.pdf', 'Lamaran data dummy untuk analisis OLAP.', '2025-09-04 13:00:00', 'Rejected'),
('3601010000000044', (SELECT id_job FROM job WHERE nama_job = 'Management Trainee - Cloud Operations'), 'dummy/cv_100.pdf', 'Lamaran data dummy untuk analisis OLAP.', '2025-09-05 14:20:00', 'Accepted'),
('3601010000000095', (SELECT id_job FROM job WHERE nama_job = 'QA Automation Engineer'), 'dummy/cv_101.pdf', 'Lamaran data dummy untuk analisis OLAP.', '2025-09-07 11:45:00', 'Rejected'),
('3601010000000006', (SELECT id_job FROM job WHERE nama_job = 'PKL Data Entry & Analisis'), 'dummy/cv_102.pdf', 'Lamaran data dummy untuk analisis OLAP.', '2025-09-08 10:45:00', 'Rejected'),
('3601010000000017', (SELECT id_job FROM job WHERE nama_job = 'PKL Desain Antarmuka'), 'dummy/cv_103.pdf', 'Lamaran data dummy untuk analisis OLAP.', '2025-09-09 08:50:00', 'Accepted'),
('3601010000000090', (SELECT id_job FROM job WHERE nama_job = 'Management Trainee - Product Management'), 'dummy/cv_104.pdf', 'Lamaran data dummy untuk analisis OLAP.', '2025-09-10 12:40:00', 'Rejected'),
('3601010000000036', (SELECT id_job FROM job WHERE nama_job = 'Senior Backend Engineer'), 'dummy/cv_105.pdf', 'Lamaran data dummy untuk analisis OLAP.', '2025-09-20 13:00:00', 'Rejected'),
('3601010000000060', (SELECT id_job FROM job WHERE nama_job = 'Management Trainee - Data & AI'), 'dummy/cv_106.pdf', 'Lamaran data dummy untuk analisis OLAP.', '2025-09-21 10:00:00', 'Rejected'),
('3601010000000080', (SELECT id_job FROM job WHERE nama_job = 'Internship Data Science & AI'), 'dummy/cv_107.pdf', 'Lamaran data dummy untuk analisis OLAP.', '2025-09-21 10:30:00', 'Rejected'),
('3601010000000018', (SELECT id_job FROM job WHERE nama_job = 'PKL IT Support & Jaringan'), 'dummy/cv_108.pdf', 'Lamaran data dummy untuk analisis OLAP.', '2025-09-22 12:00:00', 'Accepted'),
('3601010000000096', (SELECT id_job FROM job WHERE nama_job = 'Management Trainee - Quality Engineering'), 'dummy/cv_109.pdf', 'Lamaran data dummy untuk analisis OLAP.', '2025-09-22 13:15:00', 'Rejected'),
('3601010000000061', (SELECT id_job FROM job WHERE nama_job = 'Management Trainee - Data & AI'), 'dummy/cv_110.pdf', 'Lamaran data dummy untuk analisis OLAP.', '2025-09-23 08:40:00', 'Accepted'),
('3601010000000026', (SELECT id_job FROM job WHERE nama_job = 'Management Trainee - People Operations'), 'dummy/cv_111.pdf', 'Lamaran data dummy untuk analisis OLAP.', '2025-09-25 13:40:00', 'Accepted'),
('3601010000000096', (SELECT id_job FROM job WHERE nama_job = 'Management Trainee - Cyber Governance'), 'dummy/cv_112.pdf', 'Lamaran data dummy untuk analisis OLAP.', '2025-09-26 08:50:00', 'Rejected'),
('3601010000000078', (SELECT id_job FROM job WHERE nama_job = 'Management Trainee - IT Leadership'), 'dummy/cv_113.pdf', 'Lamaran data dummy untuk analisis OLAP.', '2025-09-29 16:10:00', 'Rejected'),
('3601010000000054', (SELECT id_job FROM job WHERE nama_job = 'Internship Cloud Engineer'), 'dummy/cv_114.pdf', 'Lamaran data dummy untuk analisis OLAP.', '2025-09-30 12:10:00', 'Rejected'),
('3601010000000056', (SELECT id_job FROM job WHERE nama_job = 'Management Trainee - Product Management'), 'dummy/cv_115.pdf', 'Lamaran data dummy untuk analisis OLAP.', '2025-10-04 16:15:00', 'Rejected'),
('3601010000000015', (SELECT id_job FROM job WHERE nama_job = 'PKL IT Support & Jaringan'), 'dummy/cv_116.pdf', 'Lamaran data dummy untuk analisis OLAP.', '2025-10-05 10:15:00', 'Rejected'),
('3601010000000048', (SELECT id_job FROM job WHERE nama_job = 'Talent Acquisition Specialist'), 'dummy/cv_117.pdf', 'Lamaran data dummy untuk analisis OLAP.', '2025-10-06 13:30:00', 'Rejected'),
('3601010000000005', (SELECT id_job FROM job WHERE nama_job = 'PKL Data Entry & Analisis'), 'dummy/cv_118.pdf', 'Lamaran data dummy untuk analisis OLAP.', '2025-10-08 10:50:00', 'Rejected'),
('3601010000000033', (SELECT id_job FROM job WHERE nama_job = 'Internship Data Science & AI'), 'dummy/cv_119.pdf', 'Lamaran data dummy untuk analisis OLAP.', '2025-10-09 12:15:00', 'Rejected'),
('3601010000000094', (SELECT id_job FROM job WHERE nama_job = 'Internship Data Science & AI'), 'dummy/cv_120.pdf', 'Lamaran data dummy untuk analisis OLAP.', '2025-10-18 15:30:00', 'Rejected'),
('3601010000000073', (SELECT id_job FROM job WHERE nama_job = 'Mobile Application Developer'), 'dummy/cv_121.pdf', 'Lamaran data dummy untuk analisis OLAP.', '2025-10-22 10:45:00', 'Rejected'),
('3601010000000075', (SELECT id_job FROM job WHERE nama_job = 'Internship Security Analyst'), 'dummy/cv_122.pdf', 'Lamaran data dummy untuk analisis OLAP.', '2025-10-22 11:30:00', 'Rejected'),
('3601010000000015', (SELECT id_job FROM job WHERE nama_job = 'PKL Administrasi People Ops'), 'dummy/cv_123.pdf', 'Lamaran data dummy untuk analisis OLAP.', '2025-10-25 08:40:00', 'Rejected'),
('3601010000000071', (SELECT id_job FROM job WHERE nama_job = 'AI & Machine Learning Specialist'), 'dummy/cv_124.pdf', 'Lamaran data dummy untuk analisis OLAP.', '2025-10-25 12:10:00', 'Rejected'),
('3601010000000032', (SELECT id_job FROM job WHERE nama_job = 'Internship QA Tester'), 'dummy/cv_125.pdf', 'Lamaran data dummy untuk analisis OLAP.', '2025-10-27 09:30:00', 'Rejected'),
('3601010000000060', (SELECT id_job FROM job WHERE nama_job = 'Management Trainee - IT Leadership'), 'dummy/cv_126.pdf', 'Lamaran data dummy untuk analisis OLAP.', '2025-10-29 10:40:00', 'Accepted'),
('3601010000000040', (SELECT id_job FROM job WHERE nama_job = 'UI/UX Product Designer'), 'dummy/cv_127.pdf', 'Lamaran data dummy untuk analisis OLAP.', '2025-10-31 13:40:00', 'Rejected'),
('3601010000000085', (SELECT id_job FROM job WHERE nama_job = 'Management Trainee - Data & AI'), 'dummy/cv_128.pdf', 'Lamaran data dummy untuk analisis OLAP.', '2025-11-01 11:10:00', 'Rejected'),
('3601010000000068', (SELECT id_job FROM job WHERE nama_job = 'Management Trainee - Cyber Governance'), 'dummy/cv_129.pdf', 'Lamaran data dummy untuk analisis OLAP.', '2025-11-01 13:20:00', 'Rejected'),
('3601010000000056', (SELECT id_job FROM job WHERE nama_job = 'Internship Cloud Engineer'), 'dummy/cv_130.pdf', 'Lamaran data dummy untuk analisis OLAP.', '2025-11-01 15:15:00', 'Rejected'),
('3601010000000002', (SELECT id_job FROM job WHERE nama_job = 'PKL Desain Antarmuka'), 'dummy/cv_131.pdf', 'Lamaran data dummy untuk analisis OLAP.', '2025-11-18 16:00:00', 'Rejected'),
('3601010000000011', (SELECT id_job FROM job WHERE nama_job = 'PKL Web Developer Junior'), 'dummy/cv_132.pdf', 'Lamaran data dummy untuk analisis OLAP.', '2025-11-19 09:00:00', 'Rejected'),
('3601010000000058', (SELECT id_job FROM job WHERE nama_job = 'Management Trainee - IT Leadership'), 'dummy/cv_133.pdf', 'Lamaran data dummy untuk analisis OLAP.', '2025-11-21 08:40:00', 'Rejected'),
('3601010000000081', (SELECT id_job FROM job WHERE nama_job = 'Senior Backend Engineer'), 'dummy/cv_134.pdf', 'Lamaran data dummy untuk analisis OLAP.', '2025-11-25 10:00:00', 'Rejected'),
('3601010000000003', (SELECT id_job FROM job WHERE nama_job = 'PKL Keamanan Jaringan'), 'dummy/cv_135.pdf', 'Lamaran data dummy untuk analisis OLAP.', '2025-11-25 10:10:00', 'Rejected'),
('3601010000000020', (SELECT id_job FROM job WHERE nama_job = 'PKL Software Tester'), 'dummy/cv_136.pdf', 'Lamaran data dummy untuk analisis OLAP.', '2025-11-26 10:50:00', 'Rejected'),
('3601010000000096', (SELECT id_job FROM job WHERE nama_job = 'Management Trainee - Cloud Operations'), 'dummy/cv_137.pdf', 'Lamaran data dummy untuk analisis OLAP.', '2025-11-28 08:45:00', 'Rejected'),
('3601010000000081', (SELECT id_job FROM job WHERE nama_job = 'Internship UI/UX Designer'), 'dummy/cv_138.pdf', 'Lamaran data dummy untuk analisis OLAP.', '2025-11-29 10:45:00', 'Accepted'),
('3601010000000064', (SELECT id_job FROM job WHERE nama_job = 'Management Trainee - People Operations'), 'dummy/cv_139.pdf', 'Lamaran data dummy untuk analisis OLAP.', '2025-11-30 10:00:00', 'Accepted'),
('3601010000000077', (SELECT id_job FROM job WHERE nama_job = 'IT Support & System Administrator'), 'dummy/cv_140.pdf', 'Lamaran data dummy untuk analisis OLAP.', '2025-11-30 14:45:00', 'Rejected'),
('3601010000000028', (SELECT id_job FROM job WHERE nama_job = 'Data Analyst'), 'dummy/cv_141.pdf', 'Lamaran data dummy untuk analisis OLAP.', '2025-12-03 09:15:00', 'Rejected'),
('3601010000000052', (SELECT id_job FROM job WHERE nama_job = 'Internship People Analytics'), 'dummy/cv_142.pdf', 'Lamaran data dummy untuk analisis OLAP.', '2025-12-03 10:15:00', 'Rejected'),
('3601010000000041', (SELECT id_job FROM job WHERE nama_job = 'QA Automation Engineer'), 'dummy/cv_143.pdf', 'Lamaran data dummy untuk analisis OLAP.', '2025-12-03 10:50:00', 'Rejected'),
('3601010000000022', (SELECT id_job FROM job WHERE nama_job = 'PKL Desain Antarmuka'), 'dummy/cv_144.pdf', 'Lamaran data dummy untuk analisis OLAP.', '2025-12-04 09:10:00', 'Rejected'),
('3601010000000074', (SELECT id_job FROM job WHERE nama_job = 'Management Trainee - Product Management'), 'dummy/cv_145.pdf', 'Lamaran data dummy untuk analisis OLAP.', '2025-12-10 13:50:00', 'Rejected'),
('3601010000000050', (SELECT id_job FROM job WHERE nama_job = 'Internship QA Tester'), 'dummy/cv_146.pdf', 'Lamaran data dummy untuk analisis OLAP.', '2025-12-12 09:00:00', 'Rejected'),
('3601010000000038', (SELECT id_job FROM job WHERE nama_job = 'Cloud DevOps Specialist'), 'dummy/cv_147.pdf', 'Lamaran data dummy untuk analisis OLAP.', '2025-12-19 13:45:00', 'Rejected'),
('3601010000000036', (SELECT id_job FROM job WHERE nama_job = 'Internship Web Developer'), 'dummy/cv_148.pdf', 'Lamaran data dummy untuk analisis OLAP.', '2025-12-23 10:40:00', 'Rejected'),
('3601010000000085', (SELECT id_job FROM job WHERE nama_job = 'Management Trainee - Quality Engineering'), 'dummy/cv_149.pdf', 'Lamaran data dummy untuk analisis OLAP.', '2025-12-24 16:10:00', 'Rejected'),
('3601010000000093', (SELECT id_job FROM job WHERE nama_job = 'Cyber Security Analyst'), 'dummy/cv_150.pdf', 'Lamaran data dummy untuk analisis OLAP.', '2025-12-29 12:10:00', 'Rejected'),
('3601010000000052', (SELECT id_job FROM job WHERE nama_job = 'Management Trainee - Quality Engineering'), 'dummy/cv_151.pdf', 'Lamaran data dummy untuk analisis OLAP.', '2026-01-01 09:30:00', 'Rejected'),
('3601010000000049', (SELECT id_job FROM job WHERE nama_job = 'Talent Acquisition Specialist'), 'dummy/cv_152.pdf', 'Lamaran data dummy untuk analisis OLAP.', '2026-01-01 12:10:00', 'Rejected'),
('3601010000000032', (SELECT id_job FROM job WHERE nama_job = 'Internship People Analytics'), 'dummy/cv_153.pdf', 'Lamaran data dummy untuk analisis OLAP.', '2026-01-05 10:45:00', 'Rejected'),
('3601010000000037', (SELECT id_job FROM job WHERE nama_job = 'Internship UI/UX Designer'), 'dummy/cv_154.pdf', 'Lamaran data dummy untuk analisis OLAP.', '2026-01-07 09:30:00', 'Rejected'),
('3601010000000005', (SELECT id_job FROM job WHERE nama_job = 'PKL Desain Antarmuka'), 'dummy/cv_155.pdf', 'Lamaran data dummy untuk analisis OLAP.', '2026-01-07 09:40:00', 'Rejected'),
('3601010000000068', (SELECT id_job FROM job WHERE nama_job = 'Management Trainee - People Operations'), 'dummy/cv_156.pdf', 'Lamaran data dummy untuk analisis OLAP.', '2026-01-09 15:00:00', 'Accepted'),
('3601010000000002', (SELECT id_job FROM job WHERE nama_job = 'PKL Data Entry & Analisis'), 'dummy/cv_157.pdf', 'Lamaran data dummy untuk analisis OLAP.', '2026-01-11 10:15:00', 'Rejected'),
('3601010000000001', (SELECT id_job FROM job WHERE nama_job = 'PKL Software Tester'), 'dummy/cv_158.pdf', 'Lamaran data dummy untuk analisis OLAP.', '2026-01-11 15:45:00', 'Rejected'),
('3601010000000032', (SELECT id_job FROM job WHERE nama_job = 'QA Automation Engineer'), 'dummy/cv_159.pdf', 'Lamaran data dummy untuk analisis OLAP.', '2026-01-12 10:20:00', 'Rejected'),
('3601010000000094', (SELECT id_job FROM job WHERE nama_job = 'Management Trainee - Data & AI'), 'dummy/cv_160.pdf', 'Lamaran data dummy untuk analisis OLAP.', '2026-01-15 13:40:00', 'Rejected'),
('3601010000000002', (SELECT id_job FROM job WHERE nama_job = 'PKL Web Developer Junior'), 'dummy/cv_161.pdf', 'Lamaran data dummy untuk analisis OLAP.', '2026-01-24 09:40:00', 'Rejected'),
('3601010000000055', (SELECT id_job FROM job WHERE nama_job = 'Internship Cloud Engineer'), 'dummy/cv_162.pdf', 'Lamaran data dummy untuk analisis OLAP.', '2026-01-27 14:45:00', 'Rejected'),
('3601010000000005', (SELECT id_job FROM job WHERE nama_job = 'PKL Web Developer Junior'), 'dummy/cv_163.pdf', 'Lamaran data dummy untuk analisis OLAP.', '2026-01-28 15:45:00', 'Rejected'),
('3601010000000006', (SELECT id_job FROM job WHERE nama_job = 'PKL Keamanan Jaringan'), 'dummy/cv_164.pdf', 'Lamaran data dummy untuk analisis OLAP.', '2026-01-30 10:10:00', 'Rejected'),
('3601010000000028', (SELECT id_job FROM job WHERE nama_job = 'Mobile Application Developer'), 'dummy/cv_165.pdf', 'Lamaran data dummy untuk analisis OLAP.', '2026-02-04 08:00:00', 'Rejected'),
('3601010000000027', (SELECT id_job FROM job WHERE nama_job = 'Internship Web Developer'), 'dummy/cv_166.pdf', 'Lamaran data dummy untuk analisis OLAP.', '2026-02-04 09:15:00', 'Rejected'),
('3601010000000020', (SELECT id_job FROM job WHERE nama_job = 'PKL Administrasi People Ops'), 'dummy/cv_167.pdf', 'Lamaran data dummy untuk analisis OLAP.', '2026-02-06 08:45:00', 'Rejected'),
('3601010000000070', (SELECT id_job FROM job WHERE nama_job = 'Management Trainee - IT Leadership'), 'dummy/cv_168.pdf', 'Lamaran data dummy untuk analisis OLAP.', '2026-02-06 10:45:00', 'Rejected'),
('3601010000000056', (SELECT id_job FROM job WHERE nama_job = 'Management Trainee - IT Leadership'), 'dummy/cv_169.pdf', 'Lamaran data dummy untuk analisis OLAP.', '2026-02-06 14:00:00', 'Rejected'),
('3601010000000090', (SELECT id_job FROM job WHERE nama_job = 'Management Trainee - Cloud Operations'), 'dummy/cv_170.pdf', 'Lamaran data dummy untuk analisis OLAP.', '2026-02-08 16:15:00', 'Rejected'),
('3601010000000065', (SELECT id_job FROM job WHERE nama_job = 'Management Trainee - Data & AI'), 'dummy/cv_171.pdf', 'Lamaran data dummy untuk analisis OLAP.', '2026-02-08 16:45:00', 'Rejected'),
('3601010000000024', (SELECT id_job FROM job WHERE nama_job = 'PKL IT Support & Jaringan'), 'dummy/cv_172.pdf', 'Lamaran data dummy untuk analisis OLAP.', '2026-02-14 14:50:00', 'Rejected'),
('3601010000000015', (SELECT id_job FROM job WHERE nama_job = 'PKL Data Entry & Analisis'), 'dummy/cv_173.pdf', 'Lamaran data dummy untuk analisis OLAP.', '2026-02-16 11:15:00', 'Rejected'),
('3601010000000086', (SELECT id_job FROM job WHERE nama_job = 'Internship QA Tester'), 'dummy/cv_174.pdf', 'Lamaran data dummy untuk analisis OLAP.', '2026-02-16 14:50:00', 'Rejected'),
('3601010000000050', (SELECT id_job FROM job WHERE nama_job = 'Cyber Security Analyst'), 'dummy/cv_175.pdf', 'Lamaran data dummy untuk analisis OLAP.', '2026-02-24 11:30:00', 'Rejected'),
('3601010000000057', (SELECT id_job FROM job WHERE nama_job = 'Internship Security Analyst'), 'dummy/cv_176.pdf', 'Lamaran data dummy untuk analisis OLAP.', '2026-02-24 15:45:00', 'Rejected'),
('3601010000000087', (SELECT id_job FROM job WHERE nama_job = 'Internship People Analytics'), 'dummy/cv_177.pdf', 'Lamaran data dummy untuk analisis OLAP.', '2026-02-25 14:15:00', 'Accepted'),
('3601010000000082', (SELECT id_job FROM job WHERE nama_job = 'Mobile Application Developer'), 'dummy/cv_178.pdf', 'Lamaran data dummy untuk analisis OLAP.', '2026-02-28 13:10:00', 'Rejected'),
('3601010000000028', (SELECT id_job FROM job WHERE nama_job = 'Management Trainee - Cyber Governance'), 'dummy/cv_179.pdf', 'Lamaran data dummy untuk analisis OLAP.', '2026-03-04 10:20:00', 'Rejected'),
('3601010000000059', (SELECT id_job FROM job WHERE nama_job = 'QA Automation Engineer'), 'dummy/cv_180.pdf', 'Lamaran data dummy untuk analisis OLAP.', '2026-03-07 10:15:00', 'Accepted'),
('3601010000000085', (SELECT id_job FROM job WHERE nama_job = 'Internship UI/UX Designer'), 'dummy/cv_181.pdf', 'Lamaran data dummy untuk analisis OLAP.', '2026-03-08 12:30:00', 'Rejected'),
('3601010000000058', (SELECT id_job FROM job WHERE nama_job = 'Management Trainee - Product Management'), 'dummy/cv_182.pdf', 'Lamaran data dummy untuk analisis OLAP.', '2026-03-10 11:45:00', 'Rejected'),
('3601010000000056', (SELECT id_job FROM job WHERE nama_job = 'Management Trainee - Cloud Operations'), 'dummy/cv_183.pdf', 'Lamaran data dummy untuk analisis OLAP.', '2026-03-10 13:15:00', 'Rejected'),
('3601010000000085', (SELECT id_job FROM job WHERE nama_job = 'Internship Data Science & AI'), 'dummy/cv_184.pdf', 'Lamaran data dummy untuk analisis OLAP.', '2026-03-12 13:40:00', 'Rejected'),
('3601010000000070', (SELECT id_job FROM job WHERE nama_job = 'Data Analyst'), 'dummy/cv_185.pdf', 'Lamaran data dummy untuk analisis OLAP.', '2026-03-13 10:45:00', 'Rejected'),
('3601010000000031', (SELECT id_job FROM job WHERE nama_job = 'UI/UX Product Designer'), 'dummy/cv_186.pdf', 'Lamaran data dummy untuk analisis OLAP.', '2026-03-15 08:00:00', 'Rejected'),
('3601010000000088', (SELECT id_job FROM job WHERE nama_job = 'Data Analyst'), 'dummy/cv_187.pdf', 'Lamaran data dummy untuk analisis OLAP.', '2026-03-19 08:15:00', 'Accepted'),
('3601010000000076', (SELECT id_job FROM job WHERE nama_job = 'Management Trainee - Cyber Governance'), 'dummy/cv_188.pdf', 'Lamaran data dummy untuk analisis OLAP.', '2026-03-19 15:50:00', 'Rejected'),
('3601010000000029', (SELECT id_job FROM job WHERE nama_job = 'IT Support & System Administrator'), 'dummy/cv_189.pdf', 'Lamaran data dummy untuk analisis OLAP.', '2026-03-22 16:15:00', 'Rejected'),
('3601010000000093', (SELECT id_job FROM job WHERE nama_job = 'Internship Security Analyst'), 'dummy/cv_190.pdf', 'Lamaran data dummy untuk analisis OLAP.', '2026-03-24 09:45:00', 'Rejected'),
('3601010000000049', (SELECT id_job FROM job WHERE nama_job = 'UI/UX Product Designer'), 'dummy/cv_191.pdf', 'Lamaran data dummy untuk analisis OLAP.', '2026-03-30 14:30:00', 'Accepted'),
('3601010000000080', (SELECT id_job FROM job WHERE nama_job = 'Management Trainee - Product Management'), 'dummy/cv_192.pdf', 'Lamaran data dummy untuk analisis OLAP.', '2026-04-02 12:15:00', 'Rejected'),
('3601010000000036', (SELECT id_job FROM job WHERE nama_job = 'Management Trainee - Cyber Governance'), 'dummy/cv_193.pdf', 'Lamaran data dummy untuk analisis OLAP.', '2026-04-02 13:00:00', 'Rejected'),
('3601010000000090', (SELECT id_job FROM job WHERE nama_job = 'Senior Backend Engineer'), 'dummy/cv_194.pdf', 'Lamaran data dummy untuk analisis OLAP.', '2026-04-06 13:30:00', 'Accepted'),
('3601010000000094', (SELECT id_job FROM job WHERE nama_job = 'Internship UI/UX Designer'), 'dummy/cv_195.pdf', 'Lamaran data dummy untuk analisis OLAP.', '2026-04-06 14:10:00', 'Rejected'),
('3601010000000004', (SELECT id_job FROM job WHERE nama_job = 'PKL Administrasi People Ops'), 'dummy/cv_196.pdf', 'Lamaran data dummy untuk analisis OLAP.', '2026-04-07 15:30:00', 'Rejected'),
('3601010000000039', (SELECT id_job FROM job WHERE nama_job = 'Cyber Security Analyst'), 'dummy/cv_197.pdf', 'Lamaran data dummy untuk analisis OLAP.', '2026-04-09 09:00:00', 'Accepted'),
('3601010000000094', (SELECT id_job FROM job WHERE nama_job = 'Internship QA Tester'), 'dummy/cv_198.pdf', 'Lamaran data dummy untuk analisis OLAP.', '2026-04-10 10:00:00', 'Rejected'),
('3601010000000070', (SELECT id_job FROM job WHERE nama_job = 'Internship People Analytics'), 'dummy/cv_199.pdf', 'Lamaran data dummy untuk analisis OLAP.', '2026-04-11 15:45:00', 'Rejected'),
('3601010000000094', (SELECT id_job FROM job WHERE nama_job = 'UI/UX Product Designer'), 'dummy/cv_200.pdf', 'Lamaran data dummy untuk analisis OLAP.', '2026-04-14 13:30:00', 'Rejected'),
('3601010000000048', (SELECT id_job FROM job WHERE nama_job = 'Internship Security Analyst'), 'dummy/cv_201.pdf', 'Lamaran data dummy untuk analisis OLAP.', '2026-04-18 15:45:00', 'Accepted'),
('3601010000000054', (SELECT id_job FROM job WHERE nama_job = 'Senior Backend Engineer'), 'dummy/cv_202.pdf', 'Lamaran data dummy untuk analisis OLAP.', '2026-04-20 12:10:00', 'Accepted'),
('3601010000000058', (SELECT id_job FROM job WHERE nama_job = 'Internship Data Science & AI'), 'dummy/cv_203.pdf', 'Lamaran data dummy untuk analisis OLAP.', '2026-04-20 12:45:00', 'Rejected'),
('3601010000000014', (SELECT id_job FROM job WHERE nama_job = 'PKL Keamanan Jaringan'), 'dummy/cv_204.pdf', 'Lamaran data dummy untuk analisis OLAP.', '2026-04-28 13:20:00', 'Rejected'),
('3601010000000089', (SELECT id_job FROM job WHERE nama_job = 'IT Support & System Administrator'), 'dummy/cv_205.pdf', 'Lamaran data dummy untuk analisis OLAP.', '2026-04-28 16:50:00', 'Rejected'),
('3601010000000084', (SELECT id_job FROM job WHERE nama_job = 'QA Automation Engineer'), 'dummy/cv_206.pdf', 'Lamaran data dummy untuk analisis OLAP.', '2026-04-30 13:00:00', 'Rejected'),
('3601010000000006', (SELECT id_job FROM job WHERE nama_job = 'PKL Administrasi People Ops'), 'dummy/cv_207.pdf', 'Lamaran data dummy untuk analisis OLAP.', '2026-05-01 12:50:00', 'Accepted'),
('3601010000000019', (SELECT id_job FROM job WHERE nama_job = 'PKL Desain Antarmuka'), 'dummy/cv_208.pdf', 'Lamaran data dummy untuk analisis OLAP.', '2026-05-02 11:45:00', 'Accepted'),
('3601010000000075', (SELECT id_job FROM job WHERE nama_job = 'Cyber Security Analyst'), 'dummy/cv_209.pdf', 'Lamaran data dummy untuk analisis OLAP.', '2026-05-03 11:10:00', 'Rejected'),
('3601010000000047', (SELECT id_job FROM job WHERE nama_job = 'IT Support & System Administrator'), 'dummy/cv_210.pdf', 'Lamaran data dummy untuk analisis OLAP.', '2026-05-13 09:10:00', 'Rejected'),
('3601010000000036', (SELECT id_job FROM job WHERE nama_job = 'Management Trainee - People Operations'), 'dummy/cv_211.pdf', 'Lamaran data dummy untuk analisis OLAP.', '2026-05-13 13:30:00', 'Rejected'),
('3601010000000096', (SELECT id_job FROM job WHERE nama_job = 'Talent Acquisition Specialist'), 'dummy/cv_212.pdf', 'Lamaran data dummy untuk analisis OLAP.', '2026-05-13 14:00:00', 'Rejected'),
('3601010000000045', (SELECT id_job FROM job WHERE nama_job = 'Internship Web Developer'), 'dummy/cv_213.pdf', 'Lamaran data dummy untuk analisis OLAP.', '2026-05-20 15:15:00', 'Rejected'),
('3601010000000005', (SELECT id_job FROM job WHERE nama_job = 'PKL IT Support & Jaringan'), 'dummy/cv_214.pdf', 'Lamaran data dummy untuk analisis OLAP.', '2026-05-23 15:15:00', 'Rejected'),
('3601010000000070', (SELECT id_job FROM job WHERE nama_job = 'Management Trainee - Cloud Operations'), 'dummy/cv_215.pdf', 'Lamaran data dummy untuk analisis OLAP.', '2026-05-25 11:50:00', 'Accepted'),
('3601010000000040', (SELECT id_job FROM job WHERE nama_job = 'Management Trainee - Data & AI'), 'dummy/cv_216.pdf', 'Lamaran data dummy untuk analisis OLAP.', '2026-05-26 14:30:00', 'Rejected'),
('3601010000000056', (SELECT id_job FROM job WHERE nama_job = 'Internship Data Science & AI'), 'dummy/cv_217.pdf', 'Lamaran data dummy untuk analisis OLAP.', '2026-05-29 13:15:00', 'Rejected'),
('3601010000000035', (SELECT id_job FROM job WHERE nama_job = 'AI & Machine Learning Specialist'), 'dummy/cv_218.pdf', 'Lamaran data dummy untuk analisis OLAP.', '2026-05-29 16:50:00', 'Rejected'),
('3601010000000024', (SELECT id_job FROM job WHERE nama_job = 'PKL Software Tester'), 'dummy/cv_219.pdf', 'Lamaran data dummy untuk analisis OLAP.', '2026-06-02 13:40:00', 'Rejected'),
('3601010000000011', (SELECT id_job FROM job WHERE nama_job = 'PKL Software Tester'), 'dummy/cv_220.pdf', 'Lamaran data dummy untuk analisis OLAP.', '2026-06-04 15:40:00', 'Accepted'),
('3601010000000053', (SELECT id_job FROM job WHERE nama_job = 'Management Trainee - Product Management'), 'dummy/cv_221.pdf', 'Lamaran data dummy untuk analisis OLAP.', '2026-06-05 14:40:00', 'Rejected'),
('3601010000000084', (SELECT id_job FROM job WHERE nama_job = 'Internship Security Analyst'), 'dummy/cv_222.pdf', 'Lamaran data dummy untuk analisis OLAP.', '2026-06-07 11:10:00', 'Rejected'),
('3601010000000083', (SELECT id_job FROM job WHERE nama_job = 'Management Trainee - Data & AI'), 'dummy/cv_223.pdf', 'Lamaran data dummy untuk analisis OLAP.', '2026-06-07 15:30:00', 'Rejected'),
('3601010000000058', (SELECT id_job FROM job WHERE nama_job = 'Internship UI/UX Designer'), 'dummy/cv_224.pdf', 'Lamaran data dummy untuk analisis OLAP.', '2026-06-10 09:40:00', 'Rejected'),
('3601010000000074', (SELECT id_job FROM job WHERE nama_job = 'Internship Cloud Engineer'), 'dummy/cv_225.pdf', 'Lamaran data dummy untuk analisis OLAP.', '2026-06-11 10:20:00', 'Rejected'),
('3601010000000028', (SELECT id_job FROM job WHERE nama_job = 'UI/UX Product Designer'), 'dummy/cv_226.pdf', 'Lamaran data dummy untuk analisis OLAP.', '2026-06-12 16:10:00', 'Rejected'),
('3601010000000082', (SELECT id_job FROM job WHERE nama_job = 'Management Trainee - Quality Engineering'), 'dummy/cv_227.pdf', 'Lamaran data dummy untuk analisis OLAP.', '2026-06-14 13:30:00', 'Rejected'),
('3601010000000091', (SELECT id_job FROM job WHERE nama_job = 'Management Trainee - Cloud Operations'), 'dummy/cv_228.pdf', 'Lamaran data dummy untuk analisis OLAP.', '2026-06-17 11:00:00', 'Rejected'),
('3601010000000089', (SELECT id_job FROM job WHERE nama_job = 'Management Trainee - Quality Engineering'), 'dummy/cv_229.pdf', 'Lamaran data dummy untuk analisis OLAP.', '2026-06-17 13:30:00', 'Accepted'),
('3601010000000063', (SELECT id_job FROM job WHERE nama_job = 'Internship Web Developer'), 'dummy/cv_230.pdf', 'Lamaran data dummy untuk analisis OLAP.', '2026-06-18 10:20:00', 'Rejected'),
('3601010000000001', (SELECT id_job FROM job WHERE nama_job = 'PKL Data Entry & Analisis'), 'dummy/cv_231.pdf', 'Lamaran data dummy untuk analisis OLAP.', '2026-06-18 16:15:00', 'Accepted'),
('3601010000000033', (SELECT id_job FROM job WHERE nama_job = 'Internship QA Tester'), 'dummy/cv_232.pdf', 'Lamaran data dummy untuk analisis OLAP.', '2026-06-19 12:10:00', 'Accepted'),
('3601010000000012', (SELECT id_job FROM job WHERE nama_job = 'PKL Web Developer Junior'), 'dummy/cv_233.pdf', 'Lamaran data dummy untuk analisis OLAP.', '2026-06-22 12:15:00', 'Rejected'),
('3601010000000063', (SELECT id_job FROM job WHERE nama_job = 'Data Analyst'), 'dummy/cv_234.pdf', 'Lamaran data dummy untuk analisis OLAP.', '2026-06-24 11:00:00', 'Rejected'),
('3601010000000096', (SELECT id_job FROM job WHERE nama_job = 'Management Trainee - IT Leadership'), 'dummy/cv_235.pdf', 'Lamaran data dummy untuk analisis OLAP.', '2026-06-26 09:00:00', 'Accepted'),
('3601010000000038', (SELECT id_job FROM job WHERE nama_job = 'Internship Cloud Engineer'), 'dummy/cv_236.pdf', 'Lamaran data dummy untuk analisis OLAP.', '2026-06-26 15:50:00', 'Rejected'),
('3601010000000035', (SELECT id_job FROM job WHERE nama_job = 'Management Trainee - IT Leadership'), 'dummy/cv_237.pdf', 'Lamaran data dummy untuk analisis OLAP.', '2026-06-27 11:45:00', 'Accepted'),
('3601010000000013', (SELECT id_job FROM job WHERE nama_job = 'PKL Desain Antarmuka'), 'dummy/cv_238.pdf', 'Lamaran data dummy untuk analisis OLAP.', '2026-07-04 16:45:00', 'Rejected'),
('3601010000000046', (SELECT id_job FROM job WHERE nama_job = 'Internship People Analytics'), 'dummy/cv_239.pdf', 'Lamaran data dummy untuk analisis OLAP.', '2026-07-10 11:10:00', 'Rejected'),
('3601010000000012', (SELECT id_job FROM job WHERE nama_job = 'PKL IT Support & Jaringan'), 'dummy/cv_240.pdf', 'Lamaran data dummy untuk analisis OLAP.', '2026-07-12 09:15:00', 'Rejected'),
('3601010000000078', (SELECT id_job FROM job WHERE nama_job = 'Internship Cloud Engineer'), 'dummy/cv_241.pdf', 'Lamaran data dummy untuk analisis OLAP.', '2026-07-14 14:20:00', 'Rejected'),
('3601010000000045', (SELECT id_job FROM job WHERE nama_job = 'Senior Backend Engineer'), 'dummy/cv_242.pdf', 'Lamaran data dummy untuk analisis OLAP.', '2026-07-14 14:45:00', 'Rejected'),
('3601010000000062', (SELECT id_job FROM job WHERE nama_job = 'Management Trainee - Product Management'), 'dummy/cv_243.pdf', 'Lamaran data dummy untuk analisis OLAP.', '2026-07-17 08:30:00', 'Rejected'),
('3601010000000030', (SELECT id_job FROM job WHERE nama_job = 'Cyber Security Analyst'), 'dummy/cv_244.pdf', 'Lamaran data dummy untuk analisis OLAP.', '2026-07-18 16:20:00', 'Rejected'),
('3601010000000093', (SELECT id_job FROM job WHERE nama_job = 'Data Analyst'), 'dummy/cv_245.pdf', 'Lamaran data dummy untuk analisis OLAP.', '2026-07-22 10:00:00', 'Rejected'),
('3601010000000038', (SELECT id_job FROM job WHERE nama_job = 'IT Support & System Administrator'), 'dummy/cv_246.pdf', 'Lamaran data dummy untuk analisis OLAP.', '2026-07-27 11:20:00', 'Rejected'),
('3601010000000084', (SELECT id_job FROM job WHERE nama_job = 'Management Trainee - Cyber Governance'), 'dummy/cv_247.pdf', 'Lamaran data dummy untuk analisis OLAP.', '2026-07-30 08:40:00', 'Rejected'),
('3601010000000031', (SELECT id_job FROM job WHERE nama_job = 'Talent Acquisition Specialist'), 'dummy/cv_248.pdf', 'Lamaran data dummy untuk analisis OLAP.', '2026-07-30 14:15:00', 'Rejected'),
('3601010000000031', (SELECT id_job FROM job WHERE nama_job = 'AI & Machine Learning Specialist'), 'dummy/cv_249.pdf', 'Lamaran data dummy untuk analisis OLAP.', '2026-08-01 12:40:00', 'Rejected'),
('3601010000000046', (SELECT id_job FROM job WHERE nama_job = 'UI/UX Product Designer'), 'dummy/cv_250.pdf', 'Lamaran data dummy untuk analisis OLAP.', '2026-08-03 10:10:00', 'HR Review'),
('3601010000000053', (SELECT id_job FROM job WHERE nama_job = 'Management Trainee - Cloud Operations'), 'dummy/cv_251.pdf', 'Lamaran data dummy untuk analisis OLAP.', '2026-08-04 11:30:00', 'HR Review'),
('3601010000000014', (SELECT id_job FROM job WHERE nama_job = 'PKL Web Developer Junior'), 'dummy/cv_252.pdf', 'Lamaran data dummy untuk analisis OLAP.', '2026-08-04 15:30:00', 'Rejected'),
('3601010000000040', (SELECT id_job FROM job WHERE nama_job = 'Management Trainee - IT Leadership'), 'dummy/cv_253.pdf', 'Lamaran data dummy untuk analisis OLAP.', '2026-08-05 11:45:00', 'Rejected'),
('3601010000000028', (SELECT id_job FROM job WHERE nama_job = 'QA Automation Engineer'), 'dummy/cv_254.pdf', 'Lamaran data dummy untuk analisis OLAP.', '2026-08-07 10:10:00', 'Accepted'),
('3601010000000021', (SELECT id_job FROM job WHERE nama_job = 'PKL Keamanan Jaringan'), 'dummy/cv_255.pdf', 'Lamaran data dummy untuk analisis OLAP.', '2026-08-08 10:20:00', 'Interview'),
('3601010000000037', (SELECT id_job FROM job WHERE nama_job = 'Mobile Application Developer'), 'dummy/cv_256.pdf', 'Lamaran data dummy untuk analisis OLAP.', '2026-08-12 10:15:00', 'Interview'),
('3601010000000094', (SELECT id_job FROM job WHERE nama_job = 'Management Trainee - Quality Engineering'), 'dummy/cv_257.pdf', 'Lamaran data dummy untuk analisis OLAP.', '2026-08-13 08:40:00', 'Accepted'),
('3601010000000024', (SELECT id_job FROM job WHERE nama_job = 'PKL Data Entry & Analisis'), 'dummy/cv_258.pdf', 'Lamaran data dummy untuk analisis OLAP.', '2026-08-13 13:40:00', 'Interview'),
('3601010000000095', (SELECT id_job FROM job WHERE nama_job = 'UI/UX Product Designer'), 'dummy/cv_259.pdf', 'Lamaran data dummy untuk analisis OLAP.', '2026-08-17 08:10:00', 'Accepted'),
('3601010000000003', (SELECT id_job FROM job WHERE nama_job = 'PKL Administrasi People Ops'), 'dummy/cv_260.pdf', 'Lamaran data dummy untuk analisis OLAP.', '2026-08-17 16:45:00', 'Rejected'),
('3601010000000075', (SELECT id_job FROM job WHERE nama_job = 'QA Automation Engineer'), 'dummy/cv_261.pdf', 'Lamaran data dummy untuk analisis OLAP.', '2026-08-18 13:15:00', 'Final Decision'),
('3601010000000036', (SELECT id_job FROM job WHERE nama_job = 'Internship People Analytics'), 'dummy/cv_262.pdf', 'Lamaran data dummy untuk analisis OLAP.', '2026-08-22 13:10:00', 'Rejected'),
('3601010000000010', (SELECT id_job FROM job WHERE nama_job = 'PKL Keamanan Jaringan'), 'dummy/cv_263.pdf', 'Lamaran data dummy untuk analisis OLAP.', '2026-09-02 09:20:00', 'HR Review'),
('3601010000000051', (SELECT id_job FROM job WHERE nama_job = 'Internship Data Science & AI'), 'dummy/cv_264.pdf', 'Lamaran data dummy untuk analisis OLAP.', '2026-09-03 12:10:00', 'Rejected'),
('3601010000000031', (SELECT id_job FROM job WHERE nama_job = 'Internship Web Developer'), 'dummy/cv_265.pdf', 'Lamaran data dummy untuk analisis OLAP.', '2026-09-06 12:15:00', 'Final Decision'),
('3601010000000046', (SELECT id_job FROM job WHERE nama_job = 'Internship Web Developer'), 'dummy/cv_266.pdf', 'Lamaran data dummy untuk analisis OLAP.', '2026-09-07 12:45:00', 'Interview'),
('3601010000000003', (SELECT id_job FROM job WHERE nama_job = 'PKL Data Entry & Analisis'), 'dummy/cv_267.pdf', 'Lamaran data dummy untuk analisis OLAP.', '2026-09-07 15:10:00', 'HR Review'),
('3601010000000057', (SELECT id_job FROM job WHERE nama_job = 'Internship UI/UX Designer'), 'dummy/cv_268.pdf', 'Lamaran data dummy untuk analisis OLAP.', '2026-09-11 11:10:00', 'Rejected'),
('3601010000000036', (SELECT id_job FROM job WHERE nama_job = 'Internship UI/UX Designer'), 'dummy/cv_269.pdf', 'Lamaran data dummy untuk analisis OLAP.', '2026-09-12 08:10:00', 'Accepted'),
('3601010000000051', (SELECT id_job FROM job WHERE nama_job = 'Internship Cloud Engineer'), 'dummy/cv_270.pdf', 'Lamaran data dummy untuk analisis OLAP.', '2026-09-12 09:30:00', 'Accepted'),
('3601010000000058', (SELECT id_job FROM job WHERE nama_job = 'Internship Security Analyst'), 'dummy/cv_271.pdf', 'Lamaran data dummy untuk analisis OLAP.', '2026-09-12 13:30:00', 'Rejected'),
('3601010000000082', (SELECT id_job FROM job WHERE nama_job = 'Management Trainee - Data & AI'), 'dummy/cv_272.pdf', 'Lamaran data dummy untuk analisis OLAP.', '2026-09-18 10:15:00', 'Accepted'),
('3601010000000031', (SELECT id_job FROM job WHERE nama_job = 'Management Trainee - IT Leadership'), 'dummy/cv_273.pdf', 'Lamaran data dummy untuk analisis OLAP.', '2026-09-19 09:20:00', 'Interview'),
('3601010000000077', (SELECT id_job FROM job WHERE nama_job = 'Management Trainee - People Operations'), 'dummy/cv_274.pdf', 'Lamaran data dummy untuk analisis OLAP.', '2026-09-20 12:30:00', 'Interview'),
('3601010000000045', (SELECT id_job FROM job WHERE nama_job = 'Internship QA Tester'), 'dummy/cv_275.pdf', 'Lamaran data dummy untuk analisis OLAP.', '2026-09-24 15:00:00', 'Rejected'),
('3601010000000053', (SELECT id_job FROM job WHERE nama_job = 'Management Trainee - Quality Engineering'), 'dummy/cv_276.pdf', 'Lamaran data dummy untuk analisis OLAP.', '2026-09-27 14:30:00', 'Document Screening'),
('3601010000000004', (SELECT id_job FROM job WHERE nama_job = 'PKL Software Tester'), 'dummy/cv_277.pdf', 'Lamaran data dummy untuk analisis OLAP.', '2026-09-30 10:10:00', 'HR Review'),
('3601010000000062', (SELECT id_job FROM job WHERE nama_job = 'Cyber Security Analyst'), 'dummy/cv_278.pdf', 'Lamaran data dummy untuk analisis OLAP.', '2026-09-30 11:30:00', 'Rejected'),
('3601010000000045', (SELECT id_job FROM job WHERE nama_job = 'Internship People Analytics'), 'dummy/cv_279.pdf', 'Lamaran data dummy untuk analisis OLAP.', '2026-10-01 14:45:00', 'Applied'),
('3601010000000086', (SELECT id_job FROM job WHERE nama_job = 'Internship Security Analyst'), 'dummy/cv_280.pdf', 'Lamaran data dummy untuk analisis OLAP.', '2026-10-05 13:20:00', 'Interview'),
('3601010000000083', (SELECT id_job FROM job WHERE nama_job = 'Management Trainee - IT Leadership'), 'dummy/cv_281.pdf', 'Lamaran data dummy untuk analisis OLAP.', '2026-10-06 16:40:00', 'Rejected'),
('3601010000000022', (SELECT id_job FROM job WHERE nama_job = 'PKL Administrasi People Ops'), 'dummy/cv_282.pdf', 'Lamaran data dummy untuk analisis OLAP.', '2026-10-07 10:00:00', 'Applied'),
('3601010000000040', (SELECT id_job FROM job WHERE nama_job = 'Data Analyst'), 'dummy/cv_283.pdf', 'Lamaran data dummy untuk analisis OLAP.', '2026-10-07 11:00:00', 'Applied'),
('3601010000000077', (SELECT id_job FROM job WHERE nama_job = 'Management Trainee - Quality Engineering'), 'dummy/cv_284.pdf', 'Lamaran data dummy untuk analisis OLAP.', '2026-10-08 10:20:00', 'Applied'),
('3601010000000031', (SELECT id_job FROM job WHERE nama_job = 'Management Trainee - Data & AI'), 'dummy/cv_285.pdf', 'Lamaran data dummy untuk analisis OLAP.', '2026-10-09 11:50:00', 'Applied'),
('3601010000000084', (SELECT id_job FROM job WHERE nama_job = 'Internship QA Tester'), 'dummy/cv_286.pdf', 'Lamaran data dummy untuk analisis OLAP.', '2026-10-10 08:50:00', 'Interview'),
('3601010000000029', (SELECT id_job FROM job WHERE nama_job = 'Cloud DevOps Specialist'), 'dummy/cv_287.pdf', 'Lamaran data dummy untuk analisis OLAP.', '2026-10-11 11:30:00', 'HR Review'),
('3601010000000030', (SELECT id_job FROM job WHERE nama_job = 'Data Analyst'), 'dummy/cv_288.pdf', 'Lamaran data dummy untuk analisis OLAP.', '2026-10-12 14:15:00', 'HR Review'),
('3601010000000032', (SELECT id_job FROM job WHERE nama_job = 'Internship Cloud Engineer'), 'dummy/cv_289.pdf', 'Lamaran data dummy untuk analisis OLAP.', '2026-10-12 14:15:00', 'Applied'),
('3601010000000027', (SELECT id_job FROM job WHERE nama_job = 'Internship Data Science & AI'), 'dummy/cv_290.pdf', 'Lamaran data dummy untuk analisis OLAP.', '2026-10-12 16:00:00', 'Rejected'),
('3601010000000007', (SELECT id_job FROM job WHERE nama_job = 'PKL Data Entry & Analisis'), 'dummy/cv_291.pdf', 'Lamaran data dummy untuk analisis OLAP.', '2026-10-13 10:30:00', 'Applied'),
('3601010000000057', (SELECT id_job FROM job WHERE nama_job = 'UI/UX Product Designer'), 'dummy/cv_292.pdf', 'Lamaran data dummy untuk analisis OLAP.', '2026-10-13 13:00:00', 'Applied'),
('3601010000000034', (SELECT id_job FROM job WHERE nama_job = 'Management Trainee - Data & AI'), 'dummy/cv_293.pdf', 'Lamaran data dummy untuk analisis OLAP.', '2026-10-14 14:20:00', 'Interview Scheduling'),
('3601010000000052', (SELECT id_job FROM job WHERE nama_job = 'Internship Cloud Engineer'), 'dummy/cv_294.pdf', 'Lamaran data dummy untuk analisis OLAP.', '2026-10-16 08:50:00', 'Rejected'),
('3601010000000012', (SELECT id_job FROM job WHERE nama_job = 'PKL Keamanan Jaringan'), 'dummy/cv_295.pdf', 'Lamaran data dummy untuk analisis OLAP.', '2026-10-18 12:15:00', 'Applied'),
('3601010000000027', (SELECT id_job FROM job WHERE nama_job = 'Mobile Application Developer'), 'dummy/cv_296.pdf', 'Lamaran data dummy untuk analisis OLAP.', '2026-10-18 14:20:00', 'Accepted'),
('3601010000000034', (SELECT id_job FROM job WHERE nama_job = 'Internship Security Analyst'), 'dummy/cv_297.pdf', 'Lamaran data dummy untuk analisis OLAP.', '2026-10-18 16:00:00', 'Rejected'),
('3601010000000055', (SELECT id_job FROM job WHERE nama_job = 'Internship QA Tester'), 'dummy/cv_298.pdf', 'Lamaran data dummy untuk analisis OLAP.', '2026-10-19 10:10:00', 'Document Screening'),
('3601010000000037', (SELECT id_job FROM job WHERE nama_job = 'Management Trainee - Cloud Operations'), 'dummy/cv_299.pdf', 'Lamaran data dummy untuk analisis OLAP.', '2026-10-20 16:20:00', 'Rejected'),
('3601010000000062', (SELECT id_job FROM job WHERE nama_job = 'Talent Acquisition Specialist'), 'dummy/cv_300.pdf', 'Lamaran data dummy untuk analisis OLAP.', '2026-10-20 16:45:00', 'HR Review'),
('3601010000000086', (SELECT id_job FROM job WHERE nama_job = 'Senior Backend Engineer'), 'dummy/cv_301.pdf', 'Lamaran data dummy untuk analisis OLAP.', '2026-10-21 09:40:00', 'Interview'),
('3601010000000084', (SELECT id_job FROM job WHERE nama_job = 'Management Trainee - People Operations'), 'dummy/cv_302.pdf', 'Lamaran data dummy untuk analisis OLAP.', '2026-10-22 10:40:00', 'Rejected'),
('3601010000000034', (SELECT id_job FROM job WHERE nama_job = 'UI/UX Product Designer'), 'dummy/cv_303.pdf', 'Lamaran data dummy untuk analisis OLAP.', '2026-10-28 12:10:00', 'Rejected'),
('3601010000000037', (SELECT id_job FROM job WHERE nama_job = 'Internship People Analytics'), 'dummy/cv_304.pdf', 'Lamaran data dummy untuk analisis OLAP.', '2026-10-28 14:45:00', 'HR Review'),
('3601010000000014', (SELECT id_job FROM job WHERE nama_job = 'PKL IT Support & Jaringan'), 'dummy/cv_305.pdf', 'Lamaran data dummy untuk analisis OLAP.', '2026-11-03 15:50:00', 'Applied'),
('3601010000000052', (SELECT id_job FROM job WHERE nama_job = 'QA Automation Engineer'), 'dummy/cv_306.pdf', 'Lamaran data dummy untuk analisis OLAP.', '2026-11-06 14:45:00', 'Applied'),
('3601010000000038', (SELECT id_job FROM job WHERE nama_job = 'Internship Web Developer'), 'dummy/cv_307.pdf', 'Lamaran data dummy untuk analisis OLAP.', '2026-11-07 08:30:00', 'Applied'),
('3601010000000020', (SELECT id_job FROM job WHERE nama_job = 'PKL Desain Antarmuka'), 'dummy/cv_308.pdf', 'Lamaran data dummy untuk analisis OLAP.', '2026-11-07 12:50:00', 'Interview'),
('3601010000000016', (SELECT id_job FROM job WHERE nama_job = 'PKL Data Entry & Analisis'), 'dummy/cv_309.pdf', 'Lamaran data dummy untuk analisis OLAP.', '2026-11-07 15:30:00', 'Document Screening'),
('3601010000000073', (SELECT id_job FROM job WHERE nama_job = 'QA Automation Engineer'), 'dummy/cv_310.pdf', 'Lamaran data dummy untuk analisis OLAP.', '2026-11-07 16:40:00', 'Interview Scheduling'),
('3601010000000046', (SELECT id_job FROM job WHERE nama_job = 'Management Trainee - IT Leadership'), 'dummy/cv_311.pdf', 'Lamaran data dummy untuk analisis OLAP.', '2026-11-10 14:40:00', 'HR Review'),
('3601010000000052', (SELECT id_job FROM job WHERE nama_job = 'Management Trainee - Product Management'), 'dummy/cv_312.pdf', 'Lamaran data dummy untuk analisis OLAP.', '2026-11-11 10:20:00', 'Applied'),
('3601010000000056', (SELECT id_job FROM job WHERE nama_job = 'Internship UI/UX Designer'), 'dummy/cv_313.pdf', 'Lamaran data dummy untuk analisis OLAP.', '2026-11-12 09:10:00', 'HR Review'),
('3601010000000003', (SELECT id_job FROM job WHERE nama_job = 'PKL Web Developer Junior'), 'dummy/cv_314.pdf', 'Lamaran data dummy untuk analisis OLAP.', '2026-11-15 16:10:00', 'HR Review'),
('3601010000000085', (SELECT id_job FROM job WHERE nama_job = 'Internship Web Developer'), 'dummy/cv_315.pdf', 'Lamaran data dummy untuk analisis OLAP.', '2026-11-16 11:00:00', 'HR Review'),
('3601010000000050', (SELECT id_job FROM job WHERE nama_job = 'Management Trainee - Cyber Governance'), 'dummy/cv_316.pdf', 'Lamaran data dummy untuk analisis OLAP.', '2026-11-16 16:45:00', 'HR Review'),
('3601010000000009', (SELECT id_job FROM job WHERE nama_job = 'PKL IT Support & Jaringan'), 'dummy/cv_317.pdf', 'Lamaran data dummy untuk analisis OLAP.', '2026-11-17 10:10:00', 'HR Review'),
('3601010000000012', (SELECT id_job FROM job WHERE nama_job = 'PKL Software Tester'), 'dummy/cv_318.pdf', 'Lamaran data dummy untuk analisis OLAP.', '2026-11-17 10:40:00', 'Document Screening'),
('3601010000000034', (SELECT id_job FROM job WHERE nama_job = 'Cyber Security Analyst'), 'dummy/cv_319.pdf', 'Lamaran data dummy untuk analisis OLAP.', '2026-11-18 10:50:00', 'Document Screening'),
('3601010000000056', (SELECT id_job FROM job WHERE nama_job = 'Cloud DevOps Specialist'), 'dummy/cv_320.pdf', 'Lamaran data dummy untuk analisis OLAP.', '2026-11-18 16:15:00', 'Document Screening'),
('3601010000000046', (SELECT id_job FROM job WHERE nama_job = 'Management Trainee - Cloud Operations'), 'dummy/cv_321.pdf', 'Lamaran data dummy untuk analisis OLAP.', '2026-11-19 13:20:00', 'Applied'),
('3601010000000073', (SELECT id_job FROM job WHERE nama_job = 'Internship Data Science & AI'), 'dummy/cv_322.pdf', 'Lamaran data dummy untuk analisis OLAP.', '2026-11-19 15:30:00', 'Interview Scheduling'),
('3601010000000038', (SELECT id_job FROM job WHERE nama_job = 'Talent Acquisition Specialist'), 'dummy/cv_323.pdf', 'Lamaran data dummy untuk analisis OLAP.', '2026-11-21 09:45:00', 'HR Review'),
('3601010000000016', (SELECT id_job FROM job WHERE nama_job = 'PKL Web Developer Junior'), 'dummy/cv_324.pdf', 'Lamaran data dummy untuk analisis OLAP.', '2026-11-21 16:15:00', 'HR Review'),
('3601010000000084', (SELECT id_job FROM job WHERE nama_job = 'Internship UI/UX Designer'), 'dummy/cv_325.pdf', 'Lamaran data dummy untuk analisis OLAP.', '2026-11-22 14:00:00', 'HR Review'),
('3601010000000091', (SELECT id_job FROM job WHERE nama_job = 'Management Trainee - Product Management'), 'dummy/cv_326.pdf', 'Lamaran data dummy untuk analisis OLAP.', '2026-11-23 11:45:00', 'Applied');

-- Skor kecocokan = skill wajib yang dimiliki / total skill wajib
UPDATE application a JOIN (
    SELECT a2.id_application, ROUND(100 * SUM(us.nik IS NOT NULL) / COUNT(*), 2) AS skor
    FROM application a2
    JOIN job_skill js ON js.id_job = a2.id_job AND js.is_required = 1
    LEFT JOIN user_skill us ON us.nik = a2.nik AND us.id_skill = js.id_skill
    WHERE a2.cv_file LIKE 'dummy/%'
    GROUP BY a2.id_application
) x ON x.id_application = a.id_application
SET a.match_score = x.skor;

-- Riwayat tahap: Applied, lalu status terakhir
INSERT INTO candidate_stage_history (id_application, stage, status, notes, changed_by, changed_at)
SELECT id_application, 'Applied', IF(current_status = 'Applied', 'Current', 'Completed'), 'Lamaran dikirim.', NULL, applied_at FROM application WHERE cv_file LIKE 'dummy/%';
INSERT INTO candidate_stage_history (id_application, stage, status, notes, changed_by, changed_at)
SELECT id_application, 'Rejected', 'Current', 'Status diperbarui oleh HR.', '3171019999000006', '2025-01-17 12:40:00' FROM application WHERE cv_file = 'dummy/cv_001.pdf'
UNION ALL SELECT id_application, 'Rejected', 'Current', 'Status diperbarui oleh HR.', '3171012503880002', '2025-01-27 16:20:00' FROM application WHERE cv_file = 'dummy/cv_002.pdf'
UNION ALL SELECT id_application, 'Accepted', 'Current', 'Status diperbarui oleh HR.', '3171012301900001', '2025-02-03 12:45:00' FROM application WHERE cv_file = 'dummy/cv_003.pdf'
UNION ALL SELECT id_application, 'Rejected', 'Current', 'Status diperbarui oleh HR.', '3171012301900001', '2025-02-01 09:50:00' FROM application WHERE cv_file = 'dummy/cv_004.pdf'
UNION ALL SELECT id_application, 'Rejected', 'Current', 'Status diperbarui oleh HR.', '3171019999000006', '2025-01-31 09:40:00' FROM application WHERE cv_file = 'dummy/cv_005.pdf'
UNION ALL SELECT id_application, 'Rejected', 'Current', 'Status diperbarui oleh HR.', '3171012301900001', '2025-02-17 10:50:00' FROM application WHERE cv_file = 'dummy/cv_006.pdf'
UNION ALL SELECT id_application, 'Rejected', 'Current', 'Status diperbarui oleh HR.', '3171019999000006', '2025-02-14 09:40:00' FROM application WHERE cv_file = 'dummy/cv_007.pdf'
UNION ALL SELECT id_application, 'Rejected', 'Current', 'Status diperbarui oleh HR.', '3171019999000007', '2025-02-01 15:10:00' FROM application WHERE cv_file = 'dummy/cv_008.pdf'
UNION ALL SELECT id_application, 'Rejected', 'Current', 'Status diperbarui oleh HR.', '3171012301900001', '2025-02-25 15:50:00' FROM application WHERE cv_file = 'dummy/cv_009.pdf'
UNION ALL SELECT id_application, 'Rejected', 'Current', 'Status diperbarui oleh HR.', '3171019999000007', '2025-02-06 12:15:00' FROM application WHERE cv_file = 'dummy/cv_010.pdf'
UNION ALL SELECT id_application, 'Rejected', 'Current', 'Status diperbarui oleh HR.', '3171012301900001', '2025-02-13 13:00:00' FROM application WHERE cv_file = 'dummy/cv_011.pdf'
UNION ALL SELECT id_application, 'Rejected', 'Current', 'Status diperbarui oleh HR.', '3171012503880002', '2025-02-14 11:00:00' FROM application WHERE cv_file = 'dummy/cv_012.pdf'
UNION ALL SELECT id_application, 'Rejected', 'Current', 'Status diperbarui oleh HR.', '3171019999000006', '2025-02-15 09:50:00' FROM application WHERE cv_file = 'dummy/cv_013.pdf'
UNION ALL SELECT id_application, 'Rejected', 'Current', 'Status diperbarui oleh HR.', '3171012301900001', '2025-02-21 16:00:00' FROM application WHERE cv_file = 'dummy/cv_014.pdf'
UNION ALL SELECT id_application, 'Rejected', 'Current', 'Status diperbarui oleh HR.', '3171012301900001', '2025-03-05 15:30:00' FROM application WHERE cv_file = 'dummy/cv_015.pdf'
UNION ALL SELECT id_application, 'Rejected', 'Current', 'Status diperbarui oleh HR.', '3171012301900001', '2025-03-06 10:20:00' FROM application WHERE cv_file = 'dummy/cv_016.pdf'
UNION ALL SELECT id_application, 'Accepted', 'Current', 'Status diperbarui oleh HR.', '3171012301900001', '2025-03-09 14:20:00' FROM application WHERE cv_file = 'dummy/cv_017.pdf'
UNION ALL SELECT id_application, 'Rejected', 'Current', 'Status diperbarui oleh HR.', '3171019999000006', '2025-03-21 14:15:00' FROM application WHERE cv_file = 'dummy/cv_018.pdf'
UNION ALL SELECT id_application, 'Rejected', 'Current', 'Status diperbarui oleh HR.', '3171012503880002', '2025-03-09 11:50:00' FROM application WHERE cv_file = 'dummy/cv_019.pdf'
UNION ALL SELECT id_application, 'Rejected', 'Current', 'Status diperbarui oleh HR.', '3171012301900001', '2025-03-19 16:40:00' FROM application WHERE cv_file = 'dummy/cv_020.pdf'
UNION ALL SELECT id_application, 'Rejected', 'Current', 'Status diperbarui oleh HR.', '3171019999000007', '2025-03-22 10:10:00' FROM application WHERE cv_file = 'dummy/cv_021.pdf'
UNION ALL SELECT id_application, 'Rejected', 'Current', 'Status diperbarui oleh HR.', '3171019999000007', '2025-03-18 10:10:00' FROM application WHERE cv_file = 'dummy/cv_022.pdf'
UNION ALL SELECT id_application, 'Rejected', 'Current', 'Status diperbarui oleh HR.', '3171012301900001', '2025-04-01 13:30:00' FROM application WHERE cv_file = 'dummy/cv_023.pdf'
UNION ALL SELECT id_application, 'Rejected', 'Current', 'Status diperbarui oleh HR.', '3171019999000006', '2025-03-30 13:45:00' FROM application WHERE cv_file = 'dummy/cv_024.pdf'
UNION ALL SELECT id_application, 'Rejected', 'Current', 'Status diperbarui oleh HR.', '3171019999000006', '2025-03-23 11:45:00' FROM application WHERE cv_file = 'dummy/cv_025.pdf'
UNION ALL SELECT id_application, 'Rejected', 'Current', 'Status diperbarui oleh HR.', '3171019999000007', '2025-03-27 14:00:00' FROM application WHERE cv_file = 'dummy/cv_026.pdf'
UNION ALL SELECT id_application, 'Rejected', 'Current', 'Status diperbarui oleh HR.', '3171019999000007', '2025-04-12 13:45:00' FROM application WHERE cv_file = 'dummy/cv_027.pdf'
UNION ALL SELECT id_application, 'Rejected', 'Current', 'Status diperbarui oleh HR.', '3171012301900001', '2025-04-13 14:20:00' FROM application WHERE cv_file = 'dummy/cv_028.pdf'
UNION ALL SELECT id_application, 'Accepted', 'Current', 'Status diperbarui oleh HR.', '3171019999000007', '2025-04-14 16:15:00' FROM application WHERE cv_file = 'dummy/cv_029.pdf'
UNION ALL SELECT id_application, 'Rejected', 'Current', 'Status diperbarui oleh HR.', '3171019999000006', '2025-04-12 08:20:00' FROM application WHERE cv_file = 'dummy/cv_030.pdf'
UNION ALL SELECT id_application, 'Rejected', 'Current', 'Status diperbarui oleh HR.', '3171012503880002', '2025-03-26 16:45:00' FROM application WHERE cv_file = 'dummy/cv_031.pdf'
UNION ALL SELECT id_application, 'Rejected', 'Current', 'Status diperbarui oleh HR.', '3171019999000007', '2025-03-28 09:20:00' FROM application WHERE cv_file = 'dummy/cv_032.pdf'
UNION ALL SELECT id_application, 'Accepted', 'Current', 'Status diperbarui oleh HR.', '3171019999000007', '2025-04-23 14:45:00' FROM application WHERE cv_file = 'dummy/cv_033.pdf'
UNION ALL SELECT id_application, 'Rejected', 'Current', 'Status diperbarui oleh HR.', '3171019999000006', '2025-04-11 09:20:00' FROM application WHERE cv_file = 'dummy/cv_034.pdf'
UNION ALL SELECT id_application, 'Rejected', 'Current', 'Status diperbarui oleh HR.', '3171019999000006', '2025-04-08 13:15:00' FROM application WHERE cv_file = 'dummy/cv_035.pdf'
UNION ALL SELECT id_application, 'Rejected', 'Current', 'Status diperbarui oleh HR.', '3171019999000007', '2025-04-12 08:30:00' FROM application WHERE cv_file = 'dummy/cv_036.pdf'
UNION ALL SELECT id_application, 'Rejected', 'Current', 'Status diperbarui oleh HR.', '3171019999000006', '2025-04-23 16:45:00' FROM application WHERE cv_file = 'dummy/cv_037.pdf'
UNION ALL SELECT id_application, 'Rejected', 'Current', 'Status diperbarui oleh HR.', '3171012503880002', '2025-04-23 14:50:00' FROM application WHERE cv_file = 'dummy/cv_038.pdf'
UNION ALL SELECT id_application, 'Rejected', 'Current', 'Status diperbarui oleh HR.', '3171019999000006', '2025-04-30 12:20:00' FROM application WHERE cv_file = 'dummy/cv_039.pdf'
UNION ALL SELECT id_application, 'Rejected', 'Current', 'Status diperbarui oleh HR.', '3171019999000007', '2025-05-07 11:00:00' FROM application WHERE cv_file = 'dummy/cv_040.pdf'
UNION ALL SELECT id_application, 'Rejected', 'Current', 'Status diperbarui oleh HR.', '3171012503880002', '2025-04-24 13:30:00' FROM application WHERE cv_file = 'dummy/cv_041.pdf'
UNION ALL SELECT id_application, 'Rejected', 'Current', 'Status diperbarui oleh HR.', '3171019999000007', '2025-05-07 16:20:00' FROM application WHERE cv_file = 'dummy/cv_042.pdf'
UNION ALL SELECT id_application, 'Rejected', 'Current', 'Status diperbarui oleh HR.', '3171012301900001', '2025-05-14 09:15:00' FROM application WHERE cv_file = 'dummy/cv_043.pdf'
UNION ALL SELECT id_application, 'Rejected', 'Current', 'Status diperbarui oleh HR.', '3171012301900001', '2025-04-28 10:30:00' FROM application WHERE cv_file = 'dummy/cv_044.pdf'
UNION ALL SELECT id_application, 'Rejected', 'Current', 'Status diperbarui oleh HR.', '3171019999000007', '2025-05-02 12:15:00' FROM application WHERE cv_file = 'dummy/cv_045.pdf'
UNION ALL SELECT id_application, 'Rejected', 'Current', 'Status diperbarui oleh HR.', '3171012503880002', '2025-05-13 15:10:00' FROM application WHERE cv_file = 'dummy/cv_046.pdf'
UNION ALL SELECT id_application, 'Rejected', 'Current', 'Status diperbarui oleh HR.', '3171019999000006', '2025-05-25 09:45:00' FROM application WHERE cv_file = 'dummy/cv_047.pdf'
UNION ALL SELECT id_application, 'Rejected', 'Current', 'Status diperbarui oleh HR.', '3171019999000006', '2025-05-11 14:30:00' FROM application WHERE cv_file = 'dummy/cv_048.pdf'
UNION ALL SELECT id_application, 'Rejected', 'Current', 'Status diperbarui oleh HR.', '3171019999000006', '2025-06-01 08:00:00' FROM application WHERE cv_file = 'dummy/cv_049.pdf'
UNION ALL SELECT id_application, 'Rejected', 'Current', 'Status diperbarui oleh HR.', '3171012503880002', '2025-05-17 12:30:00' FROM application WHERE cv_file = 'dummy/cv_050.pdf'
UNION ALL SELECT id_application, 'Rejected', 'Current', 'Status diperbarui oleh HR.', '3171019999000006', '2025-05-27 16:30:00' FROM application WHERE cv_file = 'dummy/cv_051.pdf'
UNION ALL SELECT id_application, 'Rejected', 'Current', 'Status diperbarui oleh HR.', '3171019999000006', '2025-06-14 14:40:00' FROM application WHERE cv_file = 'dummy/cv_052.pdf'
UNION ALL SELECT id_application, 'Rejected', 'Current', 'Status diperbarui oleh HR.', '3171019999000006', '2025-05-30 08:20:00' FROM application WHERE cv_file = 'dummy/cv_053.pdf'
UNION ALL SELECT id_application, 'Accepted', 'Current', 'Status diperbarui oleh HR.', '3171012301900001', '2025-05-27 10:40:00' FROM application WHERE cv_file = 'dummy/cv_054.pdf'
UNION ALL SELECT id_application, 'Rejected', 'Current', 'Status diperbarui oleh HR.', '3171019999000007', '2025-06-14 11:30:00' FROM application WHERE cv_file = 'dummy/cv_055.pdf'
UNION ALL SELECT id_application, 'Rejected', 'Current', 'Status diperbarui oleh HR.', '3171019999000006', '2025-06-17 15:10:00' FROM application WHERE cv_file = 'dummy/cv_056.pdf'
UNION ALL SELECT id_application, 'Rejected', 'Current', 'Status diperbarui oleh HR.', '3171019999000007', '2025-06-14 10:15:00' FROM application WHERE cv_file = 'dummy/cv_057.pdf'
UNION ALL SELECT id_application, 'Rejected', 'Current', 'Status diperbarui oleh HR.', '3171012301900001', '2025-06-01 11:00:00' FROM application WHERE cv_file = 'dummy/cv_058.pdf'
UNION ALL SELECT id_application, 'Rejected', 'Current', 'Status diperbarui oleh HR.', '3171012503880002', '2025-06-12 10:00:00' FROM application WHERE cv_file = 'dummy/cv_059.pdf'
UNION ALL SELECT id_application, 'Rejected', 'Current', 'Status diperbarui oleh HR.', '3171019999000007', '2025-06-11 14:45:00' FROM application WHERE cv_file = 'dummy/cv_060.pdf'
UNION ALL SELECT id_application, 'Rejected', 'Current', 'Status diperbarui oleh HR.', '3171012503880002', '2025-06-15 15:00:00' FROM application WHERE cv_file = 'dummy/cv_061.pdf'
UNION ALL SELECT id_application, 'Rejected', 'Current', 'Status diperbarui oleh HR.', '3171012301900001', '2025-06-15 11:45:00' FROM application WHERE cv_file = 'dummy/cv_062.pdf'
UNION ALL SELECT id_application, 'Rejected', 'Current', 'Status diperbarui oleh HR.', '3171012301900001', '2025-06-13 15:20:00' FROM application WHERE cv_file = 'dummy/cv_063.pdf'
UNION ALL SELECT id_application, 'Rejected', 'Current', 'Status diperbarui oleh HR.', '3171012503880002', '2025-06-25 16:40:00' FROM application WHERE cv_file = 'dummy/cv_064.pdf'
UNION ALL SELECT id_application, 'Rejected', 'Current', 'Status diperbarui oleh HR.', '3171012503880002', '2025-06-22 15:30:00' FROM application WHERE cv_file = 'dummy/cv_065.pdf'
UNION ALL SELECT id_application, 'Rejected', 'Current', 'Status diperbarui oleh HR.', '3171012503880002', '2025-07-06 11:30:00' FROM application WHERE cv_file = 'dummy/cv_066.pdf'
UNION ALL SELECT id_application, 'Rejected', 'Current', 'Status diperbarui oleh HR.', '3171012503880002', '2025-06-26 16:30:00' FROM application WHERE cv_file = 'dummy/cv_067.pdf'
UNION ALL SELECT id_application, 'Rejected', 'Current', 'Status diperbarui oleh HR.', '3171012503880002', '2025-06-22 13:40:00' FROM application WHERE cv_file = 'dummy/cv_068.pdf'
UNION ALL SELECT id_application, 'Accepted', 'Current', 'Status diperbarui oleh HR.', '3171012503880002', '2025-06-25 12:45:00' FROM application WHERE cv_file = 'dummy/cv_069.pdf'
UNION ALL SELECT id_application, 'Rejected', 'Current', 'Status diperbarui oleh HR.', '3171019999000006', '2025-07-11 14:30:00' FROM application WHERE cv_file = 'dummy/cv_070.pdf'
UNION ALL SELECT id_application, 'Rejected', 'Current', 'Status diperbarui oleh HR.', '3171019999000006', '2025-06-23 12:30:00' FROM application WHERE cv_file = 'dummy/cv_071.pdf'
UNION ALL SELECT id_application, 'Rejected', 'Current', 'Status diperbarui oleh HR.', '3171019999000006', '2025-06-26 12:15:00' FROM application WHERE cv_file = 'dummy/cv_072.pdf'
UNION ALL SELECT id_application, 'Rejected', 'Current', 'Status diperbarui oleh HR.', '3171019999000007', '2025-06-26 15:00:00' FROM application WHERE cv_file = 'dummy/cv_073.pdf'
UNION ALL SELECT id_application, 'Rejected', 'Current', 'Status diperbarui oleh HR.', '3171012301900001', '2025-07-20 12:40:00' FROM application WHERE cv_file = 'dummy/cv_074.pdf'
UNION ALL SELECT id_application, 'Accepted', 'Current', 'Status diperbarui oleh HR.', '3171012503880002', '2025-07-09 08:40:00' FROM application WHERE cv_file = 'dummy/cv_075.pdf'
UNION ALL SELECT id_application, 'Rejected', 'Current', 'Status diperbarui oleh HR.', '3171012301900001', '2025-07-11 12:50:00' FROM application WHERE cv_file = 'dummy/cv_076.pdf'
UNION ALL SELECT id_application, 'Rejected', 'Current', 'Status diperbarui oleh HR.', '3171019999000007', '2025-07-04 09:50:00' FROM application WHERE cv_file = 'dummy/cv_077.pdf'
UNION ALL SELECT id_application, 'Rejected', 'Current', 'Status diperbarui oleh HR.', '3171019999000006', '2025-07-08 11:40:00' FROM application WHERE cv_file = 'dummy/cv_078.pdf'
UNION ALL SELECT id_application, 'Rejected', 'Current', 'Status diperbarui oleh HR.', '3171012301900001', '2025-07-21 10:00:00' FROM application WHERE cv_file = 'dummy/cv_079.pdf'
UNION ALL SELECT id_application, 'Rejected', 'Current', 'Status diperbarui oleh HR.', '3171012301900001', '2025-08-05 08:45:00' FROM application WHERE cv_file = 'dummy/cv_080.pdf'
UNION ALL SELECT id_application, 'Rejected', 'Current', 'Status diperbarui oleh HR.', '3171012301900001', '2025-08-08 16:45:00' FROM application WHERE cv_file = 'dummy/cv_081.pdf'
UNION ALL SELECT id_application, 'Rejected', 'Current', 'Status diperbarui oleh HR.', '3171012503880002', '2025-08-12 16:50:00' FROM application WHERE cv_file = 'dummy/cv_082.pdf'
UNION ALL SELECT id_application, 'Rejected', 'Current', 'Status diperbarui oleh HR.', '3171012301900001', '2025-08-13 15:15:00' FROM application WHERE cv_file = 'dummy/cv_083.pdf'
UNION ALL SELECT id_application, 'Rejected', 'Current', 'Status diperbarui oleh HR.', '3171012503880002', '2025-08-13 09:15:00' FROM application WHERE cv_file = 'dummy/cv_084.pdf'
UNION ALL SELECT id_application, 'Accepted', 'Current', 'Status diperbarui oleh HR.', '3171019999000007', '2025-08-08 09:20:00' FROM application WHERE cv_file = 'dummy/cv_085.pdf'
UNION ALL SELECT id_application, 'Rejected', 'Current', 'Status diperbarui oleh HR.', '3171019999000006', '2025-08-07 15:50:00' FROM application WHERE cv_file = 'dummy/cv_086.pdf'
UNION ALL SELECT id_application, 'Rejected', 'Current', 'Status diperbarui oleh HR.', '3171012301900001', '2025-08-13 08:15:00' FROM application WHERE cv_file = 'dummy/cv_087.pdf'
UNION ALL SELECT id_application, 'Rejected', 'Current', 'Status diperbarui oleh HR.', '3171019999000007', '2025-08-10 08:50:00' FROM application WHERE cv_file = 'dummy/cv_088.pdf'
UNION ALL SELECT id_application, 'Rejected', 'Current', 'Status diperbarui oleh HR.', '3171012503880002', '2025-08-11 15:40:00' FROM application WHERE cv_file = 'dummy/cv_089.pdf'
UNION ALL SELECT id_application, 'Accepted', 'Current', 'Status diperbarui oleh HR.', '3171012301900001', '2025-08-07 10:45:00' FROM application WHERE cv_file = 'dummy/cv_090.pdf'
UNION ALL SELECT id_application, 'Rejected', 'Current', 'Status diperbarui oleh HR.', '3171012503880002', '2025-08-10 15:20:00' FROM application WHERE cv_file = 'dummy/cv_091.pdf'
UNION ALL SELECT id_application, 'Rejected', 'Current', 'Status diperbarui oleh HR.', '3171019999000007', '2025-08-20 11:00:00' FROM application WHERE cv_file = 'dummy/cv_092.pdf'
UNION ALL SELECT id_application, 'Accepted', 'Current', 'Status diperbarui oleh HR.', '3171019999000007', '2025-09-05 16:10:00' FROM application WHERE cv_file = 'dummy/cv_093.pdf'
UNION ALL SELECT id_application, 'Rejected', 'Current', 'Status diperbarui oleh HR.', '3171012301900001', '2025-08-26 16:10:00' FROM application WHERE cv_file = 'dummy/cv_094.pdf'
UNION ALL SELECT id_application, 'Rejected', 'Current', 'Status diperbarui oleh HR.', '3171019999000006', '2025-08-20 12:50:00' FROM application WHERE cv_file = 'dummy/cv_095.pdf'
UNION ALL SELECT id_application, 'Rejected', 'Current', 'Status diperbarui oleh HR.', '3171019999000006', '2025-09-01 10:30:00' FROM application WHERE cv_file = 'dummy/cv_096.pdf'
UNION ALL SELECT id_application, 'Rejected', 'Current', 'Status diperbarui oleh HR.', '3171019999000006', '2025-09-21 09:45:00' FROM application WHERE cv_file = 'dummy/cv_097.pdf'
UNION ALL SELECT id_application, 'Rejected', 'Current', 'Status diperbarui oleh HR.', '3171012503880002', '2025-09-24 11:50:00' FROM application WHERE cv_file = 'dummy/cv_098.pdf'
UNION ALL SELECT id_application, 'Rejected', 'Current', 'Status diperbarui oleh HR.', '3171019999000006', '2025-09-09 13:00:00' FROM application WHERE cv_file = 'dummy/cv_099.pdf'
UNION ALL SELECT id_application, 'Accepted', 'Current', 'Status diperbarui oleh HR.', '3171019999000007', '2025-10-03 14:20:00' FROM application WHERE cv_file = 'dummy/cv_100.pdf'
UNION ALL SELECT id_application, 'Rejected', 'Current', 'Status diperbarui oleh HR.', '3171019999000006', '2025-10-02 11:45:00' FROM application WHERE cv_file = 'dummy/cv_101.pdf'
UNION ALL SELECT id_application, 'Rejected', 'Current', 'Status diperbarui oleh HR.', '3171012503880002', '2025-10-03 10:45:00' FROM application WHERE cv_file = 'dummy/cv_102.pdf'
UNION ALL SELECT id_application, 'Accepted', 'Current', 'Status diperbarui oleh HR.', '3171012301900001', '2025-09-15 08:50:00' FROM application WHERE cv_file = 'dummy/cv_103.pdf'
UNION ALL SELECT id_application, 'Rejected', 'Current', 'Status diperbarui oleh HR.', '3171012301900001', '2025-09-25 12:40:00' FROM application WHERE cv_file = 'dummy/cv_104.pdf'
UNION ALL SELECT id_application, 'Rejected', 'Current', 'Status diperbarui oleh HR.', '3171019999000007', '2025-10-09 13:00:00' FROM application WHERE cv_file = 'dummy/cv_105.pdf'
UNION ALL SELECT id_application, 'Rejected', 'Current', 'Status diperbarui oleh HR.', '3171019999000006', '2025-10-13 10:00:00' FROM application WHERE cv_file = 'dummy/cv_106.pdf'
UNION ALL SELECT id_application, 'Rejected', 'Current', 'Status diperbarui oleh HR.', '3171019999000007', '2025-10-11 10:30:00' FROM application WHERE cv_file = 'dummy/cv_107.pdf'
UNION ALL SELECT id_application, 'Accepted', 'Current', 'Status diperbarui oleh HR.', '3171019999000006', '2025-10-19 12:00:00' FROM application WHERE cv_file = 'dummy/cv_108.pdf'
UNION ALL SELECT id_application, 'Rejected', 'Current', 'Status diperbarui oleh HR.', '3171019999000006', '2025-10-22 13:15:00' FROM application WHERE cv_file = 'dummy/cv_109.pdf'
UNION ALL SELECT id_application, 'Accepted', 'Current', 'Status diperbarui oleh HR.', '3171012301900001', '2025-10-04 08:40:00' FROM application WHERE cv_file = 'dummy/cv_110.pdf'
UNION ALL SELECT id_application, 'Accepted', 'Current', 'Status diperbarui oleh HR.', '3171012503880002', '2025-10-06 13:40:00' FROM application WHERE cv_file = 'dummy/cv_111.pdf'
UNION ALL SELECT id_application, 'Rejected', 'Current', 'Status diperbarui oleh HR.', '3171019999000006', '2025-10-14 08:50:00' FROM application WHERE cv_file = 'dummy/cv_112.pdf'
UNION ALL SELECT id_application, 'Rejected', 'Current', 'Status diperbarui oleh HR.', '3171019999000007', '2025-10-12 16:10:00' FROM application WHERE cv_file = 'dummy/cv_113.pdf'
UNION ALL SELECT id_application, 'Rejected', 'Current', 'Status diperbarui oleh HR.', '3171012301900001', '2025-10-08 12:10:00' FROM application WHERE cv_file = 'dummy/cv_114.pdf'
UNION ALL SELECT id_application, 'Rejected', 'Current', 'Status diperbarui oleh HR.', '3171019999000006', '2025-10-26 16:15:00' FROM application WHERE cv_file = 'dummy/cv_115.pdf'
UNION ALL SELECT id_application, 'Rejected', 'Current', 'Status diperbarui oleh HR.', '3171012503880002', '2025-10-25 10:15:00' FROM application WHERE cv_file = 'dummy/cv_116.pdf'
UNION ALL SELECT id_application, 'Rejected', 'Current', 'Status diperbarui oleh HR.', '3171012301900001', '2025-10-23 13:30:00' FROM application WHERE cv_file = 'dummy/cv_117.pdf'
UNION ALL SELECT id_application, 'Rejected', 'Current', 'Status diperbarui oleh HR.', '3171012503880002', '2025-10-30 10:50:00' FROM application WHERE cv_file = 'dummy/cv_118.pdf'
UNION ALL SELECT id_application, 'Rejected', 'Current', 'Status diperbarui oleh HR.', '3171012301900001', '2025-10-24 12:15:00' FROM application WHERE cv_file = 'dummy/cv_119.pdf'
UNION ALL SELECT id_application, 'Rejected', 'Current', 'Status diperbarui oleh HR.', '3171012301900001', '2025-10-30 15:30:00' FROM application WHERE cv_file = 'dummy/cv_120.pdf'
UNION ALL SELECT id_application, 'Rejected', 'Current', 'Status diperbarui oleh HR.', '3171012301900001', '2025-11-14 10:45:00' FROM application WHERE cv_file = 'dummy/cv_121.pdf'
UNION ALL SELECT id_application, 'Rejected', 'Current', 'Status diperbarui oleh HR.', '3171012503880002', '2025-11-16 11:30:00' FROM application WHERE cv_file = 'dummy/cv_122.pdf'
UNION ALL SELECT id_application, 'Rejected', 'Current', 'Status diperbarui oleh HR.', '3171019999000007', '2025-11-12 08:40:00' FROM application WHERE cv_file = 'dummy/cv_123.pdf'
UNION ALL SELECT id_application, 'Rejected', 'Current', 'Status diperbarui oleh HR.', '3171019999000006', '2025-11-22 12:10:00' FROM application WHERE cv_file = 'dummy/cv_124.pdf'
UNION ALL SELECT id_application, 'Rejected', 'Current', 'Status diperbarui oleh HR.', '3171012301900001', '2025-11-02 09:30:00' FROM application WHERE cv_file = 'dummy/cv_125.pdf'
UNION ALL SELECT id_application, 'Accepted', 'Current', 'Status diperbarui oleh HR.', '3171012503880002', '2025-11-18 10:40:00' FROM application WHERE cv_file = 'dummy/cv_126.pdf'
UNION ALL SELECT id_application, 'Rejected', 'Current', 'Status diperbarui oleh HR.', '3171012301900001', '2025-11-16 13:40:00' FROM application WHERE cv_file = 'dummy/cv_127.pdf'
UNION ALL SELECT id_application, 'Rejected', 'Current', 'Status diperbarui oleh HR.', '3171012301900001', '2025-11-27 11:10:00' FROM application WHERE cv_file = 'dummy/cv_128.pdf'
UNION ALL SELECT id_application, 'Rejected', 'Current', 'Status diperbarui oleh HR.', '3171019999000007', '2025-11-22 13:20:00' FROM application WHERE cv_file = 'dummy/cv_129.pdf'
UNION ALL SELECT id_application, 'Rejected', 'Current', 'Status diperbarui oleh HR.', '3171012301900001', '2025-11-19 15:15:00' FROM application WHERE cv_file = 'dummy/cv_130.pdf'
UNION ALL SELECT id_application, 'Rejected', 'Current', 'Status diperbarui oleh HR.', '3171012301900001', '2025-11-30 16:00:00' FROM application WHERE cv_file = 'dummy/cv_131.pdf'
UNION ALL SELECT id_application, 'Rejected', 'Current', 'Status diperbarui oleh HR.', '3171019999000006', '2025-12-16 09:00:00' FROM application WHERE cv_file = 'dummy/cv_132.pdf'
UNION ALL SELECT id_application, 'Rejected', 'Current', 'Status diperbarui oleh HR.', '3171012301900001', '2025-12-13 08:40:00' FROM application WHERE cv_file = 'dummy/cv_133.pdf'
UNION ALL SELECT id_application, 'Rejected', 'Current', 'Status diperbarui oleh HR.', '3171012503880002', '2025-12-25 10:00:00' FROM application WHERE cv_file = 'dummy/cv_134.pdf'
UNION ALL SELECT id_application, 'Rejected', 'Current', 'Status diperbarui oleh HR.', '3171019999000007', '2025-12-20 10:10:00' FROM application WHERE cv_file = 'dummy/cv_135.pdf'
UNION ALL SELECT id_application, 'Rejected', 'Current', 'Status diperbarui oleh HR.', '3171012301900001', '2025-12-22 10:50:00' FROM application WHERE cv_file = 'dummy/cv_136.pdf'
UNION ALL SELECT id_application, 'Rejected', 'Current', 'Status diperbarui oleh HR.', '3171012301900001', '2025-12-03 08:45:00' FROM application WHERE cv_file = 'dummy/cv_137.pdf'
UNION ALL SELECT id_application, 'Accepted', 'Current', 'Status diperbarui oleh HR.', '3171012301900001', '2025-12-18 10:45:00' FROM application WHERE cv_file = 'dummy/cv_138.pdf'
UNION ALL SELECT id_application, 'Accepted', 'Current', 'Status diperbarui oleh HR.', '3171012301900001', '2025-12-13 10:00:00' FROM application WHERE cv_file = 'dummy/cv_139.pdf'
UNION ALL SELECT id_application, 'Rejected', 'Current', 'Status diperbarui oleh HR.', '3171019999000006', '2025-12-10 14:45:00' FROM application WHERE cv_file = 'dummy/cv_140.pdf'
UNION ALL SELECT id_application, 'Rejected', 'Current', 'Status diperbarui oleh HR.', '3171019999000007', '2025-12-24 09:15:00' FROM application WHERE cv_file = 'dummy/cv_141.pdf'
UNION ALL SELECT id_application, 'Rejected', 'Current', 'Status diperbarui oleh HR.', '3171019999000006', '2025-12-13 10:15:00' FROM application WHERE cv_file = 'dummy/cv_142.pdf'
UNION ALL SELECT id_application, 'Rejected', 'Current', 'Status diperbarui oleh HR.', '3171012503880002', '2025-12-17 10:50:00' FROM application WHERE cv_file = 'dummy/cv_143.pdf'
UNION ALL SELECT id_application, 'Rejected', 'Current', 'Status diperbarui oleh HR.', '3171012301900001', '2025-12-21 09:10:00' FROM application WHERE cv_file = 'dummy/cv_144.pdf'
UNION ALL SELECT id_application, 'Rejected', 'Current', 'Status diperbarui oleh HR.', '3171012301900001', '2026-01-05 13:50:00' FROM application WHERE cv_file = 'dummy/cv_145.pdf'
UNION ALL SELECT id_application, 'Rejected', 'Current', 'Status diperbarui oleh HR.', '3171019999000006', '2025-12-29 09:00:00' FROM application WHERE cv_file = 'dummy/cv_146.pdf'
UNION ALL SELECT id_application, 'Rejected', 'Current', 'Status diperbarui oleh HR.', '3171012503880002', '2026-01-13 13:45:00' FROM application WHERE cv_file = 'dummy/cv_147.pdf'
UNION ALL SELECT id_application, 'Rejected', 'Current', 'Status diperbarui oleh HR.', '3171019999000007', '2026-01-18 10:40:00' FROM application WHERE cv_file = 'dummy/cv_148.pdf'
UNION ALL SELECT id_application, 'Rejected', 'Current', 'Status diperbarui oleh HR.', '3171019999000006', '2026-01-21 16:10:00' FROM application WHERE cv_file = 'dummy/cv_149.pdf'
UNION ALL SELECT id_application, 'Rejected', 'Current', 'Status diperbarui oleh HR.', '3171019999000006', '2026-01-16 12:10:00' FROM application WHERE cv_file = 'dummy/cv_150.pdf'
UNION ALL SELECT id_application, 'Rejected', 'Current', 'Status diperbarui oleh HR.', '3171012503880002', '2026-01-07 09:30:00' FROM application WHERE cv_file = 'dummy/cv_151.pdf'
UNION ALL SELECT id_application, 'Rejected', 'Current', 'Status diperbarui oleh HR.', '3171019999000007', '2026-01-22 12:10:00' FROM application WHERE cv_file = 'dummy/cv_152.pdf'
UNION ALL SELECT id_application, 'Rejected', 'Current', 'Status diperbarui oleh HR.', '3171012301900001', '2026-01-21 10:45:00' FROM application WHERE cv_file = 'dummy/cv_153.pdf'
UNION ALL SELECT id_application, 'Rejected', 'Current', 'Status diperbarui oleh HR.', '3171012301900001', '2026-01-27 09:30:00' FROM application WHERE cv_file = 'dummy/cv_154.pdf'
UNION ALL SELECT id_application, 'Rejected', 'Current', 'Status diperbarui oleh HR.', '3171019999000006', '2026-01-29 09:40:00' FROM application WHERE cv_file = 'dummy/cv_155.pdf'
UNION ALL SELECT id_application, 'Accepted', 'Current', 'Status diperbarui oleh HR.', '3171012301900001', '2026-02-08 15:00:00' FROM application WHERE cv_file = 'dummy/cv_156.pdf'
UNION ALL SELECT id_application, 'Rejected', 'Current', 'Status diperbarui oleh HR.', '3171019999000007', '2026-01-19 10:15:00' FROM application WHERE cv_file = 'dummy/cv_157.pdf'
UNION ALL SELECT id_application, 'Rejected', 'Current', 'Status diperbarui oleh HR.', '3171012503880002', '2026-01-22 15:45:00' FROM application WHERE cv_file = 'dummy/cv_158.pdf'
UNION ALL SELECT id_application, 'Rejected', 'Current', 'Status diperbarui oleh HR.', '3171012301900001', '2026-01-18 10:20:00' FROM application WHERE cv_file = 'dummy/cv_159.pdf'
UNION ALL SELECT id_application, 'Rejected', 'Current', 'Status diperbarui oleh HR.', '3171019999000007', '2026-02-09 13:40:00' FROM application WHERE cv_file = 'dummy/cv_160.pdf'
UNION ALL SELECT id_application, 'Rejected', 'Current', 'Status diperbarui oleh HR.', '3171019999000006', '2026-02-11 09:40:00' FROM application WHERE cv_file = 'dummy/cv_161.pdf'
UNION ALL SELECT id_application, 'Rejected', 'Current', 'Status diperbarui oleh HR.', '3171019999000007', '2026-02-06 14:45:00' FROM application WHERE cv_file = 'dummy/cv_162.pdf'
UNION ALL SELECT id_application, 'Rejected', 'Current', 'Status diperbarui oleh HR.', '3171012503880002', '2026-02-12 15:45:00' FROM application WHERE cv_file = 'dummy/cv_163.pdf'
UNION ALL SELECT id_application, 'Rejected', 'Current', 'Status diperbarui oleh HR.', '3171012301900001', '2026-02-21 10:10:00' FROM application WHERE cv_file = 'dummy/cv_164.pdf'
UNION ALL SELECT id_application, 'Rejected', 'Current', 'Status diperbarui oleh HR.', '3171012301900001', '2026-02-16 08:00:00' FROM application WHERE cv_file = 'dummy/cv_165.pdf'
UNION ALL SELECT id_application, 'Rejected', 'Current', 'Status diperbarui oleh HR.', '3171012301900001', '2026-02-19 09:15:00' FROM application WHERE cv_file = 'dummy/cv_166.pdf'
UNION ALL SELECT id_application, 'Rejected', 'Current', 'Status diperbarui oleh HR.', '3171012503880002', '2026-02-21 08:45:00' FROM application WHERE cv_file = 'dummy/cv_167.pdf'
UNION ALL SELECT id_application, 'Rejected', 'Current', 'Status diperbarui oleh HR.', '3171019999000007', '2026-03-05 10:45:00' FROM application WHERE cv_file = 'dummy/cv_168.pdf'
UNION ALL SELECT id_application, 'Rejected', 'Current', 'Status diperbarui oleh HR.', '3171019999000006', '2026-02-14 14:00:00' FROM application WHERE cv_file = 'dummy/cv_169.pdf'
UNION ALL SELECT id_application, 'Rejected', 'Current', 'Status diperbarui oleh HR.', '3171019999000007', '2026-02-28 16:15:00' FROM application WHERE cv_file = 'dummy/cv_170.pdf'
UNION ALL SELECT id_application, 'Rejected', 'Current', 'Status diperbarui oleh HR.', '3171012301900001', '2026-02-22 16:45:00' FROM application WHERE cv_file = 'dummy/cv_171.pdf'
UNION ALL SELECT id_application, 'Rejected', 'Current', 'Status diperbarui oleh HR.', '3171012301900001', '2026-03-14 14:50:00' FROM application WHERE cv_file = 'dummy/cv_172.pdf'
UNION ALL SELECT id_application, 'Rejected', 'Current', 'Status diperbarui oleh HR.', '3171019999000006', '2026-03-17 11:15:00' FROM application WHERE cv_file = 'dummy/cv_173.pdf'
UNION ALL SELECT id_application, 'Rejected', 'Current', 'Status diperbarui oleh HR.', '3171012301900001', '2026-03-03 14:50:00' FROM application WHERE cv_file = 'dummy/cv_174.pdf'
UNION ALL SELECT id_application, 'Rejected', 'Current', 'Status diperbarui oleh HR.', '3171012301900001', '2026-03-09 11:30:00' FROM application WHERE cv_file = 'dummy/cv_175.pdf'
UNION ALL SELECT id_application, 'Rejected', 'Current', 'Status diperbarui oleh HR.', '3171012503880002', '2026-03-22 15:45:00' FROM application WHERE cv_file = 'dummy/cv_176.pdf'
UNION ALL SELECT id_application, 'Accepted', 'Current', 'Status diperbarui oleh HR.', '3171012503880002', '2026-03-07 14:15:00' FROM application WHERE cv_file = 'dummy/cv_177.pdf'
UNION ALL SELECT id_application, 'Rejected', 'Current', 'Status diperbarui oleh HR.', '3171012503880002', '2026-03-23 13:10:00' FROM application WHERE cv_file = 'dummy/cv_178.pdf'
UNION ALL SELECT id_application, 'Rejected', 'Current', 'Status diperbarui oleh HR.', '3171012301900001', '2026-03-10 10:20:00' FROM application WHERE cv_file = 'dummy/cv_179.pdf'
UNION ALL SELECT id_application, 'Accepted', 'Current', 'Status diperbarui oleh HR.', '3171012301900001', '2026-04-06 10:15:00' FROM application WHERE cv_file = 'dummy/cv_180.pdf'
UNION ALL SELECT id_application, 'Rejected', 'Current', 'Status diperbarui oleh HR.', '3171012301900001', '2026-03-20 12:30:00' FROM application WHERE cv_file = 'dummy/cv_181.pdf'
UNION ALL SELECT id_application, 'Rejected', 'Current', 'Status diperbarui oleh HR.', '3171012301900001', '2026-03-31 11:45:00' FROM application WHERE cv_file = 'dummy/cv_182.pdf'
UNION ALL SELECT id_application, 'Rejected', 'Current', 'Status diperbarui oleh HR.', '3171012301900001', '2026-03-20 13:15:00' FROM application WHERE cv_file = 'dummy/cv_183.pdf'
UNION ALL SELECT id_application, 'Rejected', 'Current', 'Status diperbarui oleh HR.', '3171019999000006', '2026-03-22 13:40:00' FROM application WHERE cv_file = 'dummy/cv_184.pdf'
UNION ALL SELECT id_application, 'Rejected', 'Current', 'Status diperbarui oleh HR.', '3171012503880002', '2026-04-02 10:45:00' FROM application WHERE cv_file = 'dummy/cv_185.pdf'
UNION ALL SELECT id_application, 'Rejected', 'Current', 'Status diperbarui oleh HR.', '3171012503880002', '2026-03-31 08:00:00' FROM application WHERE cv_file = 'dummy/cv_186.pdf'
UNION ALL SELECT id_application, 'Accepted', 'Current', 'Status diperbarui oleh HR.', '3171012503880002', '2026-04-10 08:15:00' FROM application WHERE cv_file = 'dummy/cv_187.pdf'
UNION ALL SELECT id_application, 'Rejected', 'Current', 'Status diperbarui oleh HR.', '3171019999000007', '2026-04-04 15:50:00' FROM application WHERE cv_file = 'dummy/cv_188.pdf'
UNION ALL SELECT id_application, 'Rejected', 'Current', 'Status diperbarui oleh HR.', '3171012503880002', '2026-04-10 16:15:00' FROM application WHERE cv_file = 'dummy/cv_189.pdf'
UNION ALL SELECT id_application, 'Rejected', 'Current', 'Status diperbarui oleh HR.', '3171012301900001', '2026-04-20 09:45:00' FROM application WHERE cv_file = 'dummy/cv_190.pdf'
UNION ALL SELECT id_application, 'Accepted', 'Current', 'Status diperbarui oleh HR.', '3171012301900001', '2026-04-25 14:30:00' FROM application WHERE cv_file = 'dummy/cv_191.pdf'
UNION ALL SELECT id_application, 'Rejected', 'Current', 'Status diperbarui oleh HR.', '3171019999000006', '2026-04-18 12:15:00' FROM application WHERE cv_file = 'dummy/cv_192.pdf'
UNION ALL SELECT id_application, 'Rejected', 'Current', 'Status diperbarui oleh HR.', '3171019999000007', '2026-04-11 13:00:00' FROM application WHERE cv_file = 'dummy/cv_193.pdf'
UNION ALL SELECT id_application, 'Accepted', 'Current', 'Status diperbarui oleh HR.', '3171012503880002', '2026-04-26 13:30:00' FROM application WHERE cv_file = 'dummy/cv_194.pdf'
UNION ALL SELECT id_application, 'Rejected', 'Current', 'Status diperbarui oleh HR.', '3171012503880002', '2026-05-02 14:10:00' FROM application WHERE cv_file = 'dummy/cv_195.pdf'
UNION ALL SELECT id_application, 'Rejected', 'Current', 'Status diperbarui oleh HR.', '3171012301900001', '2026-04-26 15:30:00' FROM application WHERE cv_file = 'dummy/cv_196.pdf'
UNION ALL SELECT id_application, 'Accepted', 'Current', 'Status diperbarui oleh HR.', '3171012503880002', '2026-04-28 09:00:00' FROM application WHERE cv_file = 'dummy/cv_197.pdf'
UNION ALL SELECT id_application, 'Rejected', 'Current', 'Status diperbarui oleh HR.', '3171012301900001', '2026-05-03 10:00:00' FROM application WHERE cv_file = 'dummy/cv_198.pdf'
UNION ALL SELECT id_application, 'Rejected', 'Current', 'Status diperbarui oleh HR.', '3171019999000006', '2026-04-25 15:45:00' FROM application WHERE cv_file = 'dummy/cv_199.pdf'
UNION ALL SELECT id_application, 'Rejected', 'Current', 'Status diperbarui oleh HR.', '3171012503880002', '2026-04-24 13:30:00' FROM application WHERE cv_file = 'dummy/cv_200.pdf'
UNION ALL SELECT id_application, 'Accepted', 'Current', 'Status diperbarui oleh HR.', '3171012503880002', '2026-05-07 15:45:00' FROM application WHERE cv_file = 'dummy/cv_201.pdf'
UNION ALL SELECT id_application, 'Accepted', 'Current', 'Status diperbarui oleh HR.', '3171019999000006', '2026-05-16 12:10:00' FROM application WHERE cv_file = 'dummy/cv_202.pdf'
UNION ALL SELECT id_application, 'Rejected', 'Current', 'Status diperbarui oleh HR.', '3171019999000006', '2026-04-28 12:45:00' FROM application WHERE cv_file = 'dummy/cv_203.pdf'
UNION ALL SELECT id_application, 'Rejected', 'Current', 'Status diperbarui oleh HR.', '3171012503880002', '2026-05-04 13:20:00' FROM application WHERE cv_file = 'dummy/cv_204.pdf'
UNION ALL SELECT id_application, 'Rejected', 'Current', 'Status diperbarui oleh HR.', '3171019999000006', '2026-05-25 16:50:00' FROM application WHERE cv_file = 'dummy/cv_205.pdf'
UNION ALL SELECT id_application, 'Rejected', 'Current', 'Status diperbarui oleh HR.', '3171012503880002', '2026-05-06 13:00:00' FROM application WHERE cv_file = 'dummy/cv_206.pdf'
UNION ALL SELECT id_application, 'Accepted', 'Current', 'Status diperbarui oleh HR.', '3171019999000006', '2026-05-27 12:50:00' FROM application WHERE cv_file = 'dummy/cv_207.pdf'
UNION ALL SELECT id_application, 'Accepted', 'Current', 'Status diperbarui oleh HR.', '3171019999000007', '2026-05-26 11:45:00' FROM application WHERE cv_file = 'dummy/cv_208.pdf'
UNION ALL SELECT id_application, 'Rejected', 'Current', 'Status diperbarui oleh HR.', '3171019999000007', '2026-05-08 11:10:00' FROM application WHERE cv_file = 'dummy/cv_209.pdf'
UNION ALL SELECT id_application, 'Rejected', 'Current', 'Status diperbarui oleh HR.', '3171019999000006', '2026-05-21 09:10:00' FROM application WHERE cv_file = 'dummy/cv_210.pdf'
UNION ALL SELECT id_application, 'Rejected', 'Current', 'Status diperbarui oleh HR.', '3171019999000006', '2026-05-25 13:30:00' FROM application WHERE cv_file = 'dummy/cv_211.pdf'
UNION ALL SELECT id_application, 'Rejected', 'Current', 'Status diperbarui oleh HR.', '3171012503880002', '2026-05-25 14:00:00' FROM application WHERE cv_file = 'dummy/cv_212.pdf'
UNION ALL SELECT id_application, 'Rejected', 'Current', 'Status diperbarui oleh HR.', '3171019999000006', '2026-06-02 15:15:00' FROM application WHERE cv_file = 'dummy/cv_213.pdf'
UNION ALL SELECT id_application, 'Rejected', 'Current', 'Status diperbarui oleh HR.', '3171019999000007', '2026-05-31 15:15:00' FROM application WHERE cv_file = 'dummy/cv_214.pdf'
UNION ALL SELECT id_application, 'Accepted', 'Current', 'Status diperbarui oleh HR.', '3171012503880002', '2026-06-10 11:50:00' FROM application WHERE cv_file = 'dummy/cv_215.pdf'
UNION ALL SELECT id_application, 'Rejected', 'Current', 'Status diperbarui oleh HR.', '3171019999000006', '2026-06-06 14:30:00' FROM application WHERE cv_file = 'dummy/cv_216.pdf'
UNION ALL SELECT id_application, 'Rejected', 'Current', 'Status diperbarui oleh HR.', '3171019999000007', '2026-06-09 13:15:00' FROM application WHERE cv_file = 'dummy/cv_217.pdf'
UNION ALL SELECT id_application, 'Rejected', 'Current', 'Status diperbarui oleh HR.', '3171019999000007', '2026-06-17 16:50:00' FROM application WHERE cv_file = 'dummy/cv_218.pdf'
UNION ALL SELECT id_application, 'Rejected', 'Current', 'Status diperbarui oleh HR.', '3171019999000006', '2026-06-19 13:40:00' FROM application WHERE cv_file = 'dummy/cv_219.pdf'
UNION ALL SELECT id_application, 'Accepted', 'Current', 'Status diperbarui oleh HR.', '3171019999000006', '2026-07-03 15:40:00' FROM application WHERE cv_file = 'dummy/cv_220.pdf'
UNION ALL SELECT id_application, 'Rejected', 'Current', 'Status diperbarui oleh HR.', '3171012503880002', '2026-06-12 14:40:00' FROM application WHERE cv_file = 'dummy/cv_221.pdf'
UNION ALL SELECT id_application, 'Rejected', 'Current', 'Status diperbarui oleh HR.', '3171012503880002', '2026-06-24 11:10:00' FROM application WHERE cv_file = 'dummy/cv_222.pdf'
UNION ALL SELECT id_application, 'Rejected', 'Current', 'Status diperbarui oleh HR.', '3171012301900001', '2026-06-20 15:30:00' FROM application WHERE cv_file = 'dummy/cv_223.pdf'
UNION ALL SELECT id_application, 'Rejected', 'Current', 'Status diperbarui oleh HR.', '3171019999000007', '2026-06-28 09:40:00' FROM application WHERE cv_file = 'dummy/cv_224.pdf'
UNION ALL SELECT id_application, 'Rejected', 'Current', 'Status diperbarui oleh HR.', '3171012301900001', '2026-07-11 10:20:00' FROM application WHERE cv_file = 'dummy/cv_225.pdf'
UNION ALL SELECT id_application, 'Rejected', 'Current', 'Status diperbarui oleh HR.', '3171019999000006', '2026-06-27 16:10:00' FROM application WHERE cv_file = 'dummy/cv_226.pdf'
UNION ALL SELECT id_application, 'Rejected', 'Current', 'Status diperbarui oleh HR.', '3171012503880002', '2026-06-24 13:30:00' FROM application WHERE cv_file = 'dummy/cv_227.pdf'
UNION ALL SELECT id_application, 'Rejected', 'Current', 'Status diperbarui oleh HR.', '3171012503880002', '2026-06-27 11:00:00' FROM application WHERE cv_file = 'dummy/cv_228.pdf'
UNION ALL SELECT id_application, 'Accepted', 'Current', 'Status diperbarui oleh HR.', '3171012503880002', '2026-07-12 13:30:00' FROM application WHERE cv_file = 'dummy/cv_229.pdf'
UNION ALL SELECT id_application, 'Rejected', 'Current', 'Status diperbarui oleh HR.', '3171012301900001', '2026-07-05 10:20:00' FROM application WHERE cv_file = 'dummy/cv_230.pdf'
UNION ALL SELECT id_application, 'Accepted', 'Current', 'Status diperbarui oleh HR.', '3171019999000007', '2026-06-24 16:15:00' FROM application WHERE cv_file = 'dummy/cv_231.pdf'
UNION ALL SELECT id_application, 'Accepted', 'Current', 'Status diperbarui oleh HR.', '3171019999000006', '2026-06-25 12:10:00' FROM application WHERE cv_file = 'dummy/cv_232.pdf'
UNION ALL SELECT id_application, 'Rejected', 'Current', 'Status diperbarui oleh HR.', '3171019999000007', '2026-07-05 12:15:00' FROM application WHERE cv_file = 'dummy/cv_233.pdf'
UNION ALL SELECT id_application, 'Rejected', 'Current', 'Status diperbarui oleh HR.', '3171019999000006', '2026-07-02 11:00:00' FROM application WHERE cv_file = 'dummy/cv_234.pdf'
UNION ALL SELECT id_application, 'Accepted', 'Current', 'Status diperbarui oleh HR.', '3171012301900001', '2026-07-02 09:00:00' FROM application WHERE cv_file = 'dummy/cv_235.pdf'
UNION ALL SELECT id_application, 'Rejected', 'Current', 'Status diperbarui oleh HR.', '3171012503880002', '2026-07-07 15:50:00' FROM application WHERE cv_file = 'dummy/cv_236.pdf'
UNION ALL SELECT id_application, 'Accepted', 'Current', 'Status diperbarui oleh HR.', '3171019999000006', '2026-07-10 11:45:00' FROM application WHERE cv_file = 'dummy/cv_237.pdf'
UNION ALL SELECT id_application, 'Rejected', 'Current', 'Status diperbarui oleh HR.', '3171019999000006', '2026-07-14 16:45:00' FROM application WHERE cv_file = 'dummy/cv_238.pdf'
UNION ALL SELECT id_application, 'Rejected', 'Current', 'Status diperbarui oleh HR.', '3171019999000007', '2026-08-09 11:10:00' FROM application WHERE cv_file = 'dummy/cv_239.pdf'
UNION ALL SELECT id_application, 'Rejected', 'Current', 'Status diperbarui oleh HR.', '3171019999000006', '2026-07-23 09:15:00' FROM application WHERE cv_file = 'dummy/cv_240.pdf'
UNION ALL SELECT id_application, 'Rejected', 'Current', 'Status diperbarui oleh HR.', '3171012301900001', '2026-07-28 14:20:00' FROM application WHERE cv_file = 'dummy/cv_241.pdf'
UNION ALL SELECT id_application, 'Rejected', 'Current', 'Status diperbarui oleh HR.', '3171019999000007', '2026-08-12 14:45:00' FROM application WHERE cv_file = 'dummy/cv_242.pdf'
UNION ALL SELECT id_application, 'Rejected', 'Current', 'Status diperbarui oleh HR.', '3171012301900001', '2026-08-06 08:30:00' FROM application WHERE cv_file = 'dummy/cv_243.pdf'
UNION ALL SELECT id_application, 'Rejected', 'Current', 'Status diperbarui oleh HR.', '3171012503880002', '2026-08-05 16:20:00' FROM application WHERE cv_file = 'dummy/cv_244.pdf'
UNION ALL SELECT id_application, 'Rejected', 'Current', 'Status diperbarui oleh HR.', '3171012503880002', '2026-08-16 10:00:00' FROM application WHERE cv_file = 'dummy/cv_245.pdf'
UNION ALL SELECT id_application, 'Rejected', 'Current', 'Status diperbarui oleh HR.', '3171012301900001', '2026-08-16 11:20:00' FROM application WHERE cv_file = 'dummy/cv_246.pdf'
UNION ALL SELECT id_application, 'Rejected', 'Current', 'Status diperbarui oleh HR.', '3171019999000007', '2026-08-25 08:40:00' FROM application WHERE cv_file = 'dummy/cv_247.pdf'
UNION ALL SELECT id_application, 'Rejected', 'Current', 'Status diperbarui oleh HR.', '3171012301900001', '2026-08-29 14:15:00' FROM application WHERE cv_file = 'dummy/cv_248.pdf'
UNION ALL SELECT id_application, 'Rejected', 'Current', 'Status diperbarui oleh HR.', '3171019999000006', '2026-08-07 12:40:00' FROM application WHERE cv_file = 'dummy/cv_249.pdf'
UNION ALL SELECT id_application, 'HR Review', 'Current', 'Status diperbarui oleh HR.', '3171019999000007', '2026-08-26 10:10:00' FROM application WHERE cv_file = 'dummy/cv_250.pdf'
UNION ALL SELECT id_application, 'HR Review', 'Current', 'Status diperbarui oleh HR.', '3171012301900001', '2026-08-11 11:30:00' FROM application WHERE cv_file = 'dummy/cv_251.pdf'
UNION ALL SELECT id_application, 'Rejected', 'Current', 'Status diperbarui oleh HR.', '3171012301900001', '2026-08-12 15:30:00' FROM application WHERE cv_file = 'dummy/cv_252.pdf'
UNION ALL SELECT id_application, 'Rejected', 'Current', 'Status diperbarui oleh HR.', '3171012503880002', '2026-08-14 11:45:00' FROM application WHERE cv_file = 'dummy/cv_253.pdf'
UNION ALL SELECT id_application, 'Accepted', 'Current', 'Status diperbarui oleh HR.', '3171019999000006', '2026-08-27 10:10:00' FROM application WHERE cv_file = 'dummy/cv_254.pdf'
UNION ALL SELECT id_application, 'Interview', 'Current', 'Status diperbarui oleh HR.', '3171012301900001', '2026-09-01 10:20:00' FROM application WHERE cv_file = 'dummy/cv_255.pdf'
UNION ALL SELECT id_application, 'Interview', 'Current', 'Status diperbarui oleh HR.', '3171012503880002', '2026-08-19 10:15:00' FROM application WHERE cv_file = 'dummy/cv_256.pdf'
UNION ALL SELECT id_application, 'Accepted', 'Current', 'Status diperbarui oleh HR.', '3171019999000006', '2026-09-06 08:40:00' FROM application WHERE cv_file = 'dummy/cv_257.pdf'
UNION ALL SELECT id_application, 'Interview', 'Current', 'Status diperbarui oleh HR.', '3171012503880002', '2026-08-21 13:40:00' FROM application WHERE cv_file = 'dummy/cv_258.pdf'
UNION ALL SELECT id_application, 'Accepted', 'Current', 'Status diperbarui oleh HR.', '3171019999000007', '2026-08-22 08:10:00' FROM application WHERE cv_file = 'dummy/cv_259.pdf'
UNION ALL SELECT id_application, 'Rejected', 'Current', 'Status diperbarui oleh HR.', '3171019999000007', '2026-09-08 16:45:00' FROM application WHERE cv_file = 'dummy/cv_260.pdf'
UNION ALL SELECT id_application, 'Final Decision', 'Current', 'Status diperbarui oleh HR.', '3171019999000007', '2026-09-01 13:15:00' FROM application WHERE cv_file = 'dummy/cv_261.pdf'
UNION ALL SELECT id_application, 'Rejected', 'Current', 'Status diperbarui oleh HR.', '3171019999000006', '2026-09-13 13:10:00' FROM application WHERE cv_file = 'dummy/cv_262.pdf'
UNION ALL SELECT id_application, 'HR Review', 'Current', 'Status diperbarui oleh HR.', '3171012503880002', '2026-09-19 09:20:00' FROM application WHERE cv_file = 'dummy/cv_263.pdf'
UNION ALL SELECT id_application, 'Rejected', 'Current', 'Status diperbarui oleh HR.', '3171012503880002', '2026-09-30 12:10:00' FROM application WHERE cv_file = 'dummy/cv_264.pdf'
UNION ALL SELECT id_application, 'Final Decision', 'Current', 'Status diperbarui oleh HR.', '3171019999000007', '2026-09-25 12:15:00' FROM application WHERE cv_file = 'dummy/cv_265.pdf'
UNION ALL SELECT id_application, 'Interview', 'Current', 'Status diperbarui oleh HR.', '3171012301900001', '2026-09-17 12:45:00' FROM application WHERE cv_file = 'dummy/cv_266.pdf'
UNION ALL SELECT id_application, 'HR Review', 'Current', 'Status diperbarui oleh HR.', '3171012301900001', '2026-10-04 15:10:00' FROM application WHERE cv_file = 'dummy/cv_267.pdf'
UNION ALL SELECT id_application, 'Rejected', 'Current', 'Status diperbarui oleh HR.', '3171012301900001', '2026-09-18 11:10:00' FROM application WHERE cv_file = 'dummy/cv_268.pdf'
UNION ALL SELECT id_application, 'Accepted', 'Current', 'Status diperbarui oleh HR.', '3171019999000007', '2026-10-10 08:10:00' FROM application WHERE cv_file = 'dummy/cv_269.pdf'
UNION ALL SELECT id_application, 'Accepted', 'Current', 'Status diperbarui oleh HR.', '3171012503880002', '2026-09-19 09:30:00' FROM application WHERE cv_file = 'dummy/cv_270.pdf'
UNION ALL SELECT id_application, 'Rejected', 'Current', 'Status diperbarui oleh HR.', '3171012301900001', '2026-09-23 13:30:00' FROM application WHERE cv_file = 'dummy/cv_271.pdf'
UNION ALL SELECT id_application, 'Accepted', 'Current', 'Status diperbarui oleh HR.', '3171012301900001', '2026-10-04 10:15:00' FROM application WHERE cv_file = 'dummy/cv_272.pdf'
UNION ALL SELECT id_application, 'Interview', 'Current', 'Status diperbarui oleh HR.', '3171012301900001', '2026-10-10 09:20:00' FROM application WHERE cv_file = 'dummy/cv_273.pdf'
UNION ALL SELECT id_application, 'Interview', 'Current', 'Status diperbarui oleh HR.', '3171019999000006', '2026-09-30 12:30:00' FROM application WHERE cv_file = 'dummy/cv_274.pdf'
UNION ALL SELECT id_application, 'Rejected', 'Current', 'Status diperbarui oleh HR.', '3171019999000007', '2026-10-11 15:00:00' FROM application WHERE cv_file = 'dummy/cv_275.pdf'
UNION ALL SELECT id_application, 'Document Screening', 'Current', 'Status diperbarui oleh HR.', '3171012301900001', '2026-10-18 14:30:00' FROM application WHERE cv_file = 'dummy/cv_276.pdf'
UNION ALL SELECT id_application, 'HR Review', 'Current', 'Status diperbarui oleh HR.', '3171012503880002', '2026-10-08 10:10:00' FROM application WHERE cv_file = 'dummy/cv_277.pdf'
UNION ALL SELECT id_application, 'Rejected', 'Current', 'Status diperbarui oleh HR.', '3171012503880002', '2026-10-16 11:30:00' FROM application WHERE cv_file = 'dummy/cv_278.pdf'
UNION ALL SELECT id_application, 'Interview', 'Current', 'Status diperbarui oleh HR.', '3171012503880002', '2026-10-10 13:20:00' FROM application WHERE cv_file = 'dummy/cv_280.pdf'
UNION ALL SELECT id_application, 'Rejected', 'Current', 'Status diperbarui oleh HR.', '3171012503880002', '2026-10-19 16:40:00' FROM application WHERE cv_file = 'dummy/cv_281.pdf'
UNION ALL SELECT id_application, 'Interview', 'Current', 'Status diperbarui oleh HR.', '3171012503880002', '2026-11-03 08:50:00' FROM application WHERE cv_file = 'dummy/cv_286.pdf'
UNION ALL SELECT id_application, 'HR Review', 'Current', 'Status diperbarui oleh HR.', '3171012503880002', '2026-11-08 11:30:00' FROM application WHERE cv_file = 'dummy/cv_287.pdf'
UNION ALL SELECT id_application, 'HR Review', 'Current', 'Status diperbarui oleh HR.', '3171012301900001', '2026-10-27 14:15:00' FROM application WHERE cv_file = 'dummy/cv_288.pdf'
UNION ALL SELECT id_application, 'Rejected', 'Current', 'Status diperbarui oleh HR.', '3171019999000007', '2026-10-18 16:00:00' FROM application WHERE cv_file = 'dummy/cv_290.pdf'
UNION ALL SELECT id_application, 'Interview Scheduling', 'Current', 'Status diperbarui oleh HR.', '3171012503880002', '2026-11-01 14:20:00' FROM application WHERE cv_file = 'dummy/cv_293.pdf'
UNION ALL SELECT id_application, 'Rejected', 'Current', 'Status diperbarui oleh HR.', '3171019999000006', '2026-11-02 08:50:00' FROM application WHERE cv_file = 'dummy/cv_294.pdf'
UNION ALL SELECT id_application, 'Accepted', 'Current', 'Status diperbarui oleh HR.', '3171019999000006', '2026-10-27 14:20:00' FROM application WHERE cv_file = 'dummy/cv_296.pdf'
UNION ALL SELECT id_application, 'Rejected', 'Current', 'Status diperbarui oleh HR.', '3171019999000006', '2026-10-25 16:00:00' FROM application WHERE cv_file = 'dummy/cv_297.pdf'
UNION ALL SELECT id_application, 'Document Screening', 'Current', 'Status diperbarui oleh HR.', '3171019999000007', '2026-11-18 10:10:00' FROM application WHERE cv_file = 'dummy/cv_298.pdf'
UNION ALL SELECT id_application, 'Rejected', 'Current', 'Status diperbarui oleh HR.', '3171012503880002', '2026-11-09 16:20:00' FROM application WHERE cv_file = 'dummy/cv_299.pdf'
UNION ALL SELECT id_application, 'HR Review', 'Current', 'Status diperbarui oleh HR.', '3171019999000007', '2026-10-25 16:45:00' FROM application WHERE cv_file = 'dummy/cv_300.pdf'
UNION ALL SELECT id_application, 'Interview', 'Current', 'Status diperbarui oleh HR.', '3171012301900001', '2026-11-08 09:40:00' FROM application WHERE cv_file = 'dummy/cv_301.pdf'
UNION ALL SELECT id_application, 'Rejected', 'Current', 'Status diperbarui oleh HR.', '3171012503880002', '2026-11-19 10:40:00' FROM application WHERE cv_file = 'dummy/cv_302.pdf'
UNION ALL SELECT id_application, 'Rejected', 'Current', 'Status diperbarui oleh HR.', '3171012301900001', '2026-11-16 12:10:00' FROM application WHERE cv_file = 'dummy/cv_303.pdf'
UNION ALL SELECT id_application, 'HR Review', 'Current', 'Status diperbarui oleh HR.', '3171019999000006', '2026-11-10 14:45:00' FROM application WHERE cv_file = 'dummy/cv_304.pdf'
UNION ALL SELECT id_application, 'Interview', 'Current', 'Status diperbarui oleh HR.', '3171012301900001', '2026-11-20 12:50:00' FROM application WHERE cv_file = 'dummy/cv_308.pdf'
UNION ALL SELECT id_application, 'Document Screening', 'Current', 'Status diperbarui oleh HR.', '3171019999000007', '2026-12-01 17:00:00' FROM application WHERE cv_file = 'dummy/cv_309.pdf'
UNION ALL SELECT id_application, 'Interview Scheduling', 'Current', 'Status diperbarui oleh HR.', '3171012301900001', '2026-12-01 17:00:00' FROM application WHERE cv_file = 'dummy/cv_310.pdf'
UNION ALL SELECT id_application, 'HR Review', 'Current', 'Status diperbarui oleh HR.', '3171019999000007', '2026-11-23 14:40:00' FROM application WHERE cv_file = 'dummy/cv_311.pdf'
UNION ALL SELECT id_application, 'HR Review', 'Current', 'Status diperbarui oleh HR.', '3171019999000007', '2026-12-01 17:00:00' FROM application WHERE cv_file = 'dummy/cv_313.pdf'
UNION ALL SELECT id_application, 'HR Review', 'Current', 'Status diperbarui oleh HR.', '3171012301900001', '2026-12-01 17:00:00' FROM application WHERE cv_file = 'dummy/cv_314.pdf'
UNION ALL SELECT id_application, 'HR Review', 'Current', 'Status diperbarui oleh HR.', '3171019999000007', '2026-11-25 11:00:00' FROM application WHERE cv_file = 'dummy/cv_315.pdf'
UNION ALL SELECT id_application, 'HR Review', 'Current', 'Status diperbarui oleh HR.', '3171019999000007', '2026-11-26 16:45:00' FROM application WHERE cv_file = 'dummy/cv_316.pdf'
UNION ALL SELECT id_application, 'HR Review', 'Current', 'Status diperbarui oleh HR.', '3171019999000007', '2026-11-22 10:10:00' FROM application WHERE cv_file = 'dummy/cv_317.pdf'
UNION ALL SELECT id_application, 'Document Screening', 'Current', 'Status diperbarui oleh HR.', '3171019999000006', '2026-11-22 10:40:00' FROM application WHERE cv_file = 'dummy/cv_318.pdf'
UNION ALL SELECT id_application, 'Document Screening', 'Current', 'Status diperbarui oleh HR.', '3171019999000007', '2026-12-01 17:00:00' FROM application WHERE cv_file = 'dummy/cv_319.pdf'
UNION ALL SELECT id_application, 'Document Screening', 'Current', 'Status diperbarui oleh HR.', '3171012503880002', '2026-12-01 17:00:00' FROM application WHERE cv_file = 'dummy/cv_320.pdf'
UNION ALL SELECT id_application, 'Interview Scheduling', 'Current', 'Status diperbarui oleh HR.', '3171012301900001', '2026-12-01 17:00:00' FROM application WHERE cv_file = 'dummy/cv_322.pdf'
UNION ALL SELECT id_application, 'HR Review', 'Current', 'Status diperbarui oleh HR.', '3171012301900001', '2026-12-01 17:00:00' FROM application WHERE cv_file = 'dummy/cv_323.pdf'
UNION ALL SELECT id_application, 'HR Review', 'Current', 'Status diperbarui oleh HR.', '3171012301900001', '2026-12-01 17:00:00' FROM application WHERE cv_file = 'dummy/cv_324.pdf'
UNION ALL SELECT id_application, 'HR Review', 'Current', 'Status diperbarui oleh HR.', '3171019999000007', '2026-12-01 17:00:00' FROM application WHERE cv_file = 'dummy/cv_325.pdf';

-- 4. Talent pool
INSERT INTO talent_pool (nik, source_application, reason, status, added_by, added_at)
SELECT nik, id_application, 'Portofolio kuat, perlu sedikit pengalaman tambahan. Cocok untuk batch berikutnya.', 'Considered', '3171012301900001', '2025-02-23 15:30:00' FROM application WHERE cv_file = 'dummy/cv_015.pdf'
UNION ALL SELECT nik, id_application, 'Skill teknis sesuai, tetapi kuota posisi sudah terisi. Diprioritaskan untuk bukaan berikutnya.', 'Inactive', '3171012503880002', '2025-03-10 10:10:00' FROM application WHERE cv_file = 'dummy/cv_022.pdf'
UNION ALL SELECT nik, id_application, 'Hasil interview baik, kalah tipis dengan kandidat lain. Disimpan untuk lowongan serupa.', 'Available', '3171019999000007', '2025-03-24 13:45:00' FROM application WHERE cv_file = 'dummy/cv_027.pdf'
UNION ALL SELECT nik, id_application, 'Portofolio kuat, perlu sedikit pengalaman tambahan. Cocok untuk batch berikutnya.', 'Available', '3171019999000006', '2025-06-23 12:30:00' FROM application WHERE cv_file = 'dummy/cv_071.pdf'
UNION ALL SELECT nik, id_application, 'Portofolio kuat, perlu sedikit pengalaman tambahan. Cocok untuk batch berikutnya.', 'Available', '3171012301900001', '2025-06-24 13:40:00' FROM application WHERE cv_file = 'dummy/cv_068.pdf'
UNION ALL SELECT nik, id_application, 'Portofolio kuat, perlu sedikit pengalaman tambahan. Cocok untuk batch berikutnya.', 'Available', '3171019999000006', '2025-09-30 11:59:59' FROM application WHERE cv_file = 'dummy/cv_112.pdf'
UNION ALL SELECT nik, id_application, 'Hasil interview baik, kalah tipis dengan kandidat lain. Disimpan untuk lowongan serupa.', 'Inactive', '3171019999000006', '2025-07-22 16:45:00' FROM application WHERE cv_file = 'dummy/cv_081.pdf'
UNION ALL SELECT nik, id_application, 'Skill teknis sesuai, tetapi kuota posisi sudah terisi. Diprioritaskan untuk bukaan berikutnya.', 'Inactive', '3171019999000007', '2025-08-04 15:50:00' FROM application WHERE cv_file = 'dummy/cv_086.pdf'
UNION ALL SELECT nik, id_application, 'Kandidat potensial dengan komunikasi baik, disimpan untuk ekspansi tim.', 'Available', '3171019999000007', '2025-12-08 10:50:00' FROM application WHERE cv_file = 'dummy/cv_136.pdf'
UNION ALL SELECT nik, id_application, 'Skill teknis sesuai, tetapi kuota posisi sudah terisi. Diprioritaskan untuk bukaan berikutnya.', 'Considered', '3171019999000006', '2025-12-10 09:10:00' FROM application WHERE cv_file = 'dummy/cv_144.pdf'
UNION ALL SELECT nik, id_application, 'Skill teknis sesuai, tetapi kuota posisi sudah terisi. Diprioritaskan untuk bukaan berikutnya.', 'Considered', '3171012301900001', '2026-01-16 10:15:00' FROM application WHERE cv_file = 'dummy/cv_157.pdf'
UNION ALL SELECT nik, id_application, 'Hasil interview baik, kalah tipis dengan kandidat lain. Disimpan untuk lowongan serupa.', 'Available', '3171019999000006', '2026-03-18 13:15:00' FROM application WHERE cv_file = 'dummy/cv_183.pdf'
UNION ALL SELECT nik, id_application, 'Hasil interview baik, kalah tipis dengan kandidat lain. Disimpan untuk lowongan serupa.', 'Available', '3171019999000007', '2026-02-21 14:50:00' FROM application WHERE cv_file = 'dummy/cv_174.pdf'
UNION ALL SELECT nik, id_application, 'Skill teknis sesuai, tetapi kuota posisi sudah terisi. Diprioritaskan untuk bukaan berikutnya.', 'Available', '3171012503880002', '2026-06-28 11:00:00' FROM application WHERE cv_file = 'dummy/cv_228.pdf'
UNION ALL SELECT nik, id_application, 'Hasil interview baik, kalah tipis dengan kandidat lain. Disimpan untuk lowongan serupa.', 'Inactive', '3171012503880002', '2026-06-15 09:40:00' FROM application WHERE cv_file = 'dummy/cv_224.pdf'
UNION ALL SELECT nik, id_application, 'Portofolio kuat, perlu sedikit pengalaman tambahan. Cocok untuk batch berikutnya.', 'Inactive', '3171012503880002', '2026-08-05 14:15:00' FROM application WHERE cv_file = 'dummy/cv_248.pdf'
UNION ALL SELECT nik, id_application, 'Portofolio kuat, perlu sedikit pengalaman tambahan. Cocok untuk batch berikutnya.', 'Considered', '3171019999000007', '2026-09-21 11:10:00' FROM application WHERE cv_file = 'dummy/cv_268.pdf'
UNION ALL SELECT nik, id_application, 'Hasil interview baik, kalah tipis dengan kandidat lain. Disimpan untuk lowongan serupa.', 'Considered', '3171019999000006', '2026-07-25 14:20:00' FROM application WHERE cv_file = 'dummy/cv_241.pdf'
UNION ALL SELECT nik, id_application, 'Portofolio kuat, perlu sedikit pengalaman tambahan. Cocok untuk batch berikutnya.', 'Available', '3171019999000007', '2026-11-02 16:00:00' FROM application WHERE cv_file = 'dummy/cv_297.pdf'
UNION ALL SELECT nik, id_application, 'Kandidat potensial dengan komunikasi baik, disimpan untuk ekspansi tim.', 'Available', '3171019999000007', '2026-10-27 16:00:00' FROM application WHERE cv_file = 'dummy/cv_290.pdf';

-- 5. Keluhan (Submitted / In Review = belum selesai)
INSERT INTO complaint (nik, subject, category, description, status, admin_response, responded_by, created_at, resolved_at) VALUES
('3601010000000015', 'Jadwal interview diubah mendadak', 'Interview Schedule', 'Jadwal interview dipindah satu jam sebelum mulai tanpa pemberitahuan sebelumnya.', 'Closed', 'Mohon maaf atas perubahan mendadak. Jadwal pengganti sudah kami kirim.', '3171012503880002', '2025-02-28 11:49:12', '2025-03-02 11:49:12'),
('3601010000000052', 'Jadwal interview bentrok dengan jadwal kuliah', 'Interview Schedule', 'Jadwal interview saya bentrok dengan jadwal kuliah. Apakah jadwal interview bisa dipindah ke hari lain?', 'Resolved', 'Jadwal interview sudah kami pindahkan. Silakan cek email untuk jadwal yang baru.', '3171012503880002', '2025-03-15 12:12:23', '2025-03-16 12:12:23'),
('3601010000000056', 'Email notifikasi masuk ke spam', 'Website & Teknis', 'Semua email notifikasi dari SIREKA masuk ke folder spam sehingga saya hampir melewatkan jadwal.', 'Closed', 'Pengaturan email sudah diperbaiki agar tidak masuk spam.', '3171012503880002', '2025-03-15 18:23:03', '2025-03-18 18:23:03'),
('3601010000000010', 'Upload CV gagal terus', 'Website & Teknis', 'Setiap upload CV format PDF muncul pesan error. Sudah dicoba di dua browser.', 'Closed', 'Batas ukuran file upload sudah dinaikkan. Silakan upload ulang CV Anda.', '3171012503880002', '2025-03-17 18:30:06', '2025-03-20 18:30:06'),
('3601010000000014', 'Meminta feedback penolakan', 'Proses Seleksi', 'Saya ingin tahu alasan penolakan agar bisa memperbaiki berkas saat melamar lagi.', 'Resolved', 'Feedback dari reviewer sudah kami kirim melalui email.', '3171019999000007', '2025-03-19 14:28:00', '2025-03-22 14:28:00'),
('3601010000000029', 'Tidak bisa melamar lowongan', 'Pendaftaran', 'Tombol lamar tidak muncul di halaman lowongan yang saya pilih.', 'Resolved', 'Lowongan tersebut sudah melewati deadline sehingga tidak bisa dilamar.', '3171019999000007', '2025-03-24 07:00:36', '2025-03-25 07:00:36'),
('3601010000000067', 'Kapan proses seleksi selesai?', 'Proses Seleksi', 'Lamaran saya sudah lama di tahap HR Review. Kapan proses seleksi selesai?', 'Resolved', 'Proses seleksi tahap HR Review selesai minggu ini.', '3171019999000006', '2025-03-25 08:44:28', '2025-03-27 08:44:28'),
('3601010000000058', 'Link Google Meet interview tidak bisa dibuka', 'Interview Schedule', 'Link Google Meet di email undangan interview tidak bisa dibuka, muncul pesan meeting tidak ditemukan.', 'Resolved', 'Link interview yang baru sudah dikirim ulang dan sudah kami uji.', '3171012503880002', '2025-05-31 17:43:15', '2025-06-01 17:43:15'),
('3601010000000042', 'Link Google Meet interview tidak bisa dibuka', 'Interview Schedule', 'Link Google Meet di email undangan interview tidak bisa dibuka, muncul pesan meeting tidak ditemukan.', 'Resolved', 'Link interview yang baru sudah dikirim ulang dan sudah kami uji.', '3171012301900001', '2025-06-05 02:39:16', '2025-06-06 02:39:16'),
('3601010000000078', 'Konfirmasi format upload berkas', 'Pendaftaran', 'Apakah berkas lamaran boleh diupload dalam format selain PDF?', 'Resolved', 'Berkas lamaran wajib dalam format PDF dengan ukuran maksimal 5 MB.', '3171019999000007', '2025-06-09 14:40:13', '2025-06-11 14:40:13'),
('3601010000000015', 'Pertanyaan status talent pool', 'Lainnya', 'Saya masuk talent pool. Apakah saya otomatis dipertimbangkan untuk lowongan berikutnya?', 'Resolved', 'Kandidat talent pool akan dihubungi lebih dulu saat ada lowongan yang sesuai.', '3171012301900001', '2025-06-18 04:39:22', '2025-06-21 04:39:22'),
('3601010000000086', 'Berkas sertifikat tidak terbaca', 'Proses Seleksi', 'Reviewer meminta sertifikat ulang padahal berkas sudah saya upload. Mohon dicek.', 'Resolved', 'Berkas sertifikat sudah kami terima dan sudah diteruskan ke reviewer.', '3171012301900001', '2025-06-20 06:21:19', '2025-06-23 06:21:19'),
('3601010000000005', 'Halaman lowongan lambat dibuka', 'Website & Teknis', 'Halaman detail lowongan butuh waktu lama untuk terbuka di jaringan seluler.', 'In Review', NULL, NULL, '2025-06-23 07:27:38', NULL),
('3601010000000075', 'Kapan proses seleksi selesai?', 'Proses Seleksi', 'Lamaran saya sudah lama di tahap HR Review. Kapan proses seleksi selesai?', 'Resolved', 'Proses seleksi tahap HR Review selesai minggu ini.', '3171019999000006', '2025-06-25 23:21:18', '2025-06-28 23:21:18'),
('3601010000000061', 'Pertanyaan status talent pool', 'Lainnya', 'Saya masuk talent pool. Apakah saya otomatis dipertimbangkan untuk lowongan berikutnya?', 'Resolved', 'Kandidat talent pool akan dihubungi lebih dulu saat ada lowongan yang sesuai.', '3171012301900001', '2025-07-29 10:28:03', '2025-08-01 10:28:03'),
('3601010000000060', 'Jadwal interview bentrok dengan jadwal kuliah', 'Interview Schedule', 'Jadwal interview saya bentrok dengan jadwal kuliah. Apakah jadwal interview bisa dipindah ke hari lain?', 'Closed', 'Jadwal interview sudah kami pindahkan. Silakan cek email untuk jadwal yang baru.', '3171019999000006', '2025-08-23 11:16:04', '2025-08-26 11:16:04'),
('3601010000000001', 'Berkas sertifikat tidak terbaca', 'Proses Seleksi', 'Reviewer meminta sertifikat ulang padahal berkas sudah saya upload. Mohon dicek.', 'Closed', 'Berkas sertifikat sudah kami terima dan sudah diteruskan ke reviewer.', '3171012503880002', '2025-08-27 10:03:23', '2025-08-28 10:03:23'),
('3601010000000090', 'Email notifikasi masuk ke spam', 'Website & Teknis', 'Semua email notifikasi dari SIREKA masuk ke folder spam sehingga saya hampir melewatkan jadwal.', 'Closed', 'Pengaturan email sudah diperbaiki agar tidak masuk spam.', '3171012301900001', '2025-09-15 22:19:39', '2025-09-17 22:19:39'),
('3601010000000060', 'Pertanyaan program magang', 'Lainnya', 'Apakah program magang terbuka untuk mahasiswa tingkat akhir dari jurusan non-IT?', 'In Review', NULL, NULL, '2025-09-16 06:30:32', NULL),
('3601010000000004', 'Halaman lowongan lambat dibuka', 'Website & Teknis', 'Halaman detail lowongan butuh waktu lama untuk terbuka di jaringan seluler.', 'Resolved', 'Halaman lowongan sudah dioptimasi sehingga lebih cepat dibuka.', '3171019999000007', '2025-09-18 14:31:02', '2025-09-21 14:31:02'),
('3601010000000018', 'Jadwal interview bentrok dengan jadwal kuliah', 'Interview Schedule', 'Jadwal interview saya bentrok dengan jadwal kuliah. Apakah jadwal interview bisa dipindah ke hari lain?', 'Resolved', 'Jadwal interview sudah kami pindahkan. Silakan cek email untuk jadwal yang baru.', '3171012301900001', '2025-09-26 23:52:16', '2025-09-29 23:52:16'),
('3601010000000096', 'Berkas sertifikat tidak terbaca', 'Proses Seleksi', 'Reviewer meminta sertifikat ulang padahal berkas sudah saya upload. Mohon dicek.', 'Resolved', 'Berkas sertifikat sudah kami terima dan sudah diteruskan ke reviewer.', '3171012503880002', '2025-09-27 06:38:08', '2025-09-28 06:38:08'),
('3601010000000094', 'Email notifikasi masuk ke spam', 'Website & Teknis', 'Semua email notifikasi dari SIREKA masuk ke folder spam sehingga saya hampir melewatkan jadwal.', 'Resolved', 'Pengaturan email sudah diperbaiki agar tidak masuk spam.', '3171019999000006', '2025-11-26 20:46:15', '2025-11-27 20:46:15'),
('3601010000000064', 'Link Google Meet interview tidak bisa dibuka', 'Interview Schedule', 'Link Google Meet di email undangan interview tidak bisa dibuka, muncul pesan meeting tidak ditemukan.', 'Resolved', 'Link interview yang baru sudah dikirim ulang dan sudah kami uji.', '3171012503880002', '2025-12-01 01:58:19', '2025-12-04 01:58:19'),
('3601010000000011', 'Konfirmasi format upload berkas', 'Pendaftaran', 'Apakah berkas lamaran boleh diupload dalam format selain PDF?', 'Closed', 'Berkas lamaran wajib dalam format PDF dengan ukuran maksimal 5 MB.', '3171019999000006', '2025-12-06 12:42:27', '2025-12-09 12:42:27'),
('3601010000000020', 'Akun terkunci setelah salah password', 'Website & Teknis', 'Akun saya terkunci setelah tiga kali salah memasukkan password.', 'Resolved', 'Akun sudah kami buka kembali. Silakan login ulang.', '3171012503880002', '2025-12-09 00:29:06', '2025-12-10 00:29:06'),
('3601010000000096', 'Pertanyaan status talent pool', 'Lainnya', 'Saya masuk talent pool. Apakah saya otomatis dipertimbangkan untuk lowongan berikutnya?', 'Submitted', NULL, NULL, '2025-12-12 11:40:32', NULL),
('3601010000000074', 'Meminta feedback penolakan', 'Proses Seleksi', 'Saya ingin tahu alasan penolakan agar bisa memperbaiki berkas saat melamar lagi.', 'Resolved', 'Feedback dari reviewer sudah kami kirim melalui email.', '3171012301900001', '2025-12-16 15:40:09', '2025-12-19 15:40:09'),
('3601010000000041', 'Tidak bisa melamar lowongan', 'Pendaftaran', 'Tombol lamar tidak muncul di halaman lowongan yang saya pilih.', 'Closed', 'Lowongan tersebut sudah melewati deadline sehingga tidak bisa dilamar.', '3171019999000007', '2025-12-29 15:30:31', '2025-12-30 15:30:31'),
('3601010000000093', 'Permintaan reschedule interview', 'Interview Schedule', 'Saya sakit pada hari interview. Mohon jadwal interview dijadwalkan ulang.', 'Resolved', 'Interview sudah dijadwalkan ulang. Detail jadwal ada di dashboard.', '3171019999000006', '2025-12-31 10:34:29', '2026-01-02 10:34:29'),
('3601010000000093', 'Link Google Meet interview tidak bisa dibuka', 'Interview Schedule', 'Link Google Meet di email undangan interview tidak bisa dibuka, muncul pesan meeting tidak ditemukan.', 'Resolved', 'Link interview yang baru sudah dikirim ulang dan sudah kami uji.', '3171012503880002', '2025-12-31 18:58:51', '2026-01-01 18:58:51'),
('3601010000000002', 'Tidak bisa melamar lowongan', 'Pendaftaran', 'Tombol lamar tidak muncul di halaman lowongan yang saya pilih.', 'Resolved', 'Lowongan tersebut sudah melewati deadline sehingga tidak bisa dilamar.', '3171012301900001', '2026-01-12 08:17:20', '2026-01-14 08:17:20'),
('3601010000000006', 'Pertanyaan program magang', 'Lainnya', 'Apakah program magang terbuka untuk mahasiswa tingkat akhir dari jurusan non-IT?', 'Resolved', 'Program magang terbuka untuk semua jurusan selama memenuhi skill wajib.', '3171019999000007', '2026-02-21 01:19:35', '2026-02-24 01:19:35'),
('3601010000000056', 'Meminta feedback penolakan', 'Proses Seleksi', 'Saya ingin tahu alasan penolakan agar bisa memperbaiki berkas saat melamar lagi.', 'Submitted', NULL, NULL, '2026-03-09 18:56:19', NULL),
('3601010000000068', 'Upload CV gagal terus', 'Website & Teknis', 'Setiap upload CV format PDF muncul pesan error. Sudah dicoba di dua browser.', 'Resolved', 'Batas ukuran file upload sudah dinaikkan. Silakan upload ulang CV Anda.', '3171012503880002', '2026-03-11 12:09:46', '2026-03-14 12:09:46'),
('3601010000000059', 'Kapan proses seleksi selesai?', 'Proses Seleksi', 'Lamaran saya sudah lama di tahap HR Review. Kapan proses seleksi selesai?', 'Resolved', 'Proses seleksi tahap HR Review selesai minggu ini.', '3171012503880002', '2026-03-23 04:26:53', '2026-03-26 04:26:53'),
('3601010000000056', 'Email notifikasi masuk ke spam', 'Website & Teknis', 'Semua email notifikasi dari SIREKA masuk ke folder spam sehingga saya hampir melewatkan jadwal.', 'Resolved', 'Pengaturan email sudah diperbaiki agar tidak masuk spam.', '3171019999000006', '2026-03-24 23:14:00', '2026-03-25 23:14:00'),
('3601010000000058', 'Permintaan reschedule interview', 'Interview Schedule', 'Saya sakit pada hari interview. Mohon jadwal interview dijadwalkan ulang.', 'Resolved', 'Interview sudah dijadwalkan ulang. Detail jadwal ada di dashboard.', '3171019999000006', '2026-03-27 15:34:41', '2026-03-29 15:34:41'),
('3601010000000006', 'Email notifikasi masuk ke spam', 'Website & Teknis', 'Semua email notifikasi dari SIREKA masuk ke folder spam sehingga saya hampir melewatkan jadwal.', 'Closed', 'Pengaturan email sudah diperbaiki agar tidak masuk spam.', '3171012503880002', '2026-05-08 16:55:12', '2026-05-11 16:55:12'),
('3601010000000014', 'Email notifikasi masuk ke spam', 'Website & Teknis', 'Semua email notifikasi dari SIREKA masuk ke folder spam sehingga saya hampir melewatkan jadwal.', 'Resolved', 'Pengaturan email sudah diperbaiki agar tidak masuk spam.', '3171012301900001', '2026-05-12 07:56:55', '2026-05-15 07:56:55'),
('3601010000000004', 'Meminta feedback penolakan', 'Proses Seleksi', 'Saya ingin tahu alasan penolakan agar bisa memperbaiki berkas saat melamar lagi.', 'Resolved', 'Feedback dari reviewer sudah kami kirim melalui email.', '3171012301900001', '2026-05-28 04:20:24', '2026-05-31 04:20:24'),
('3601010000000058', 'Berkas sertifikat tidak terbaca', 'Proses Seleksi', 'Reviewer meminta sertifikat ulang padahal berkas sudah saya upload. Mohon dicek.', 'Resolved', 'Berkas sertifikat sudah kami terima dan sudah diteruskan ke reviewer.', '3171019999000006', '2026-05-31 22:12:55', '2026-06-02 22:12:55'),
('3601010000000074', 'Permintaan reschedule interview', 'Interview Schedule', 'Saya sakit pada hari interview. Mohon jadwal interview dijadwalkan ulang.', 'Resolved', 'Interview sudah dijadwalkan ulang. Detail jadwal ada di dashboard.', '3171012503880002', '2026-06-16 00:59:06', '2026-06-17 00:59:06'),
('3601010000000054', 'Jadwal interview bentrok dengan jadwal kuliah', 'Interview Schedule', 'Jadwal interview saya bentrok dengan jadwal kuliah. Apakah jadwal interview bisa dipindah ke hari lain?', 'Resolved', 'Jadwal interview sudah kami pindahkan. Silakan cek email untuk jadwal yang baru.', '3171012301900001', '2026-06-18 21:06:52', '2026-06-20 21:06:52'),
('3601010000000058', 'Pertanyaan status talent pool', 'Lainnya', 'Saya masuk talent pool. Apakah saya otomatis dipertimbangkan untuk lowongan berikutnya?', 'Submitted', NULL, NULL, '2026-06-19 03:52:10', NULL),
('3601010000000028', 'Belum menerima jadwal interview', 'Interview Schedule', 'Status lamaran saya Interview Scheduling, tetapi sampai sekarang belum menerima jadwal interview.', 'Resolved', 'Jadwal interview sudah dikirim melalui email dan dashboard pelamar.', '3171019999000006', '2026-06-21 04:05:17', '2026-06-22 04:05:17'),
('3601010000000091', 'Tidak bisa melamar lowongan', 'Pendaftaran', 'Tombol lamar tidak muncul di halaman lowongan yang saya pilih.', 'Resolved', 'Lowongan tersebut sudah melewati deadline sehingga tidak bisa dilamar.', '3171019999000006', '2026-06-24 01:38:54', '2026-06-25 01:38:54'),
('3601010000000033', 'Jadwal interview bentrok dengan jadwal kuliah', 'Interview Schedule', 'Jadwal interview saya bentrok dengan jadwal kuliah. Apakah jadwal interview bisa dipindah ke hari lain?', 'In Review', NULL, NULL, '2026-06-25 06:16:29', NULL),
('3601010000000045', 'Meminta feedback penolakan', 'Proses Seleksi', 'Saya ingin tahu alasan penolakan agar bisa memperbaiki berkas saat melamar lagi.', 'Resolved', 'Feedback dari reviewer sudah kami kirim melalui email.', '3171019999000007', '2026-06-30 14:24:00', '2026-07-01 14:24:00'),
('3601010000000013', 'Akun terkunci setelah salah password', 'Website & Teknis', 'Akun saya terkunci setelah tiga kali salah memasukkan password.', 'Submitted', NULL, NULL, '2026-07-12 06:14:26', NULL),
('3601010000000031', 'Tidak bisa melamar lowongan', 'Pendaftaran', 'Tombol lamar tidak muncul di halaman lowongan yang saya pilih.', 'Closed', 'Lowongan tersebut sudah melewati deadline sehingga tidak bisa dilamar.', '3171012301900001', '2026-08-01 04:23:19', '2026-08-04 04:23:19'),
('3601010000000031', 'Jadwal interview bentrok dengan jadwal kuliah', 'Interview Schedule', 'Jadwal interview saya bentrok dengan jadwal kuliah. Apakah jadwal interview bisa dipindah ke hari lain?', 'Resolved', 'Jadwal interview sudah kami pindahkan. Silakan cek email untuk jadwal yang baru.', '3171019999000006', '2026-08-01 06:36:38', '2026-08-03 06:36:38'),
('3601010000000031', 'Belum menerima jadwal interview', 'Interview Schedule', 'Status lamaran saya Interview Scheduling, tetapi sampai sekarang belum menerima jadwal interview.', 'Resolved', 'Jadwal interview sudah dikirim melalui email dan dashboard pelamar.', '3171019999000006', '2026-09-05 00:55:22', '2026-09-07 00:55:22'),
('3601010000000075', 'Pertanyaan program magang', 'Lainnya', 'Apakah program magang terbuka untuk mahasiswa tingkat akhir dari jurusan non-IT?', 'Submitted', NULL, NULL, '2026-09-12 00:22:19', NULL),
('3601010000000051', 'Kapan proses seleksi selesai?', 'Proses Seleksi', 'Lamaran saya sudah lama di tahap HR Review. Kapan proses seleksi selesai?', 'In Review', NULL, NULL, '2026-09-16 01:36:56', NULL),
('3601010000000021', 'Konfirmasi format upload berkas', 'Pendaftaran', 'Apakah berkas lamaran boleh diupload dalam format selain PDF?', 'Resolved', 'Berkas lamaran wajib dalam format PDF dengan ukuran maksimal 5 MB.', '3171019999000007', '2026-09-18 14:54:23', '2026-09-19 14:54:23'),
('3601010000000046', 'Tidak bisa reset password akun', 'Website & Teknis', 'Link reset password akun yang dikirim ke email selalu kedaluwarsa saat dibuka.', 'Resolved', 'Masa berlaku link reset password sudah diperpanjang.', '3171012503880002', '2026-09-19 06:03:48', '2026-09-22 06:03:48'),
('3601010000000078', 'Tidak ada kabar hasil interview', 'Proses Seleksi', 'Interview sudah dua minggu lalu, tetapi belum ada pengumuman hasil seleksi.', 'In Review', NULL, NULL, '2026-09-20 13:33:47', NULL),
('3601010000000021', 'Meminta feedback penolakan', 'Proses Seleksi', 'Saya ingin tahu alasan penolakan agar bisa memperbaiki berkas saat melamar lagi.', 'Resolved', 'Feedback dari reviewer sudah kami kirim melalui email.', '3171019999000007', '2026-09-21 12:19:25', '2026-09-22 12:19:25'),
('3601010000000034', 'Upload CV gagal terus', 'Website & Teknis', 'Setiap upload CV format PDF muncul pesan error. Sudah dicoba di dua browser.', 'Closed', 'Batas ukuran file upload sudah dinaikkan. Silakan upload ulang CV Anda.', '3171019999000007', '2026-10-23 18:09:38', '2026-10-26 18:09:38'),
('3601010000000037', 'Jadwal interview diubah mendadak', 'Interview Schedule', 'Jadwal interview dipindah satu jam sebelum mulai tanpa pemberitahuan sebelumnya.', 'In Review', NULL, NULL, '2026-10-26 00:35:06', NULL),
('3601010000000045', 'Pertanyaan status talent pool', 'Lainnya', 'Saya masuk talent pool. Apakah saya otomatis dipertimbangkan untuk lowongan berikutnya?', 'Resolved', 'Kandidat talent pool akan dihubungi lebih dulu saat ada lowongan yang sesuai.', '3171019999000006', '2026-11-04 05:59:18', '2026-11-05 05:59:18'),
('3601010000000083', 'Kapan proses seleksi selesai?', 'Proses Seleksi', 'Lamaran saya sudah lama di tahap HR Review. Kapan proses seleksi selesai?', 'Submitted', NULL, NULL, '2026-11-04 21:50:13', NULL),
('3601010000000016', 'Upload CV gagal terus', 'Website & Teknis', 'Setiap upload CV format PDF muncul pesan error. Sudah dicoba di dua browser.', 'Submitted', NULL, NULL, '2026-11-15 07:07:01', NULL),
('3601010000000073', 'Upload CV gagal terus', 'Website & Teknis', 'Setiap upload CV format PDF muncul pesan error. Sudah dicoba di dua browser.', 'Resolved', 'Batas ukuran file upload sudah dinaikkan. Silakan upload ulang CV Anda.', '3171012503880002', '2026-11-16 20:17:48', '2026-11-17 20:17:48'),
('3601010000000034', 'Tidak ada kabar hasil interview', 'Proses Seleksi', 'Interview sudah dua minggu lalu, tetapi belum ada pengumuman hasil seleksi.', 'Resolved', 'Hasil seleksi sudah diumumkan melalui email dan dashboard pelamar.', '3171019999000007', '2026-11-20 23:40:06', '2026-11-22 23:40:06'),
('3601010000000056', 'Akun terkunci setelah salah password', 'Website & Teknis', 'Akun saya terkunci setelah tiga kali salah memasukkan password.', 'Submitted', NULL, NULL, '2026-11-24 00:44:06', NULL),
('3601010000000029', 'Berkas sertifikat tidak terbaca', 'Proses Seleksi', 'Reviewer meminta sertifikat ulang padahal berkas sudah saya upload. Mohon dicek.', 'In Review', NULL, NULL, '2026-11-26 15:13:38', NULL),
('3601010000000084', 'Link Google Meet interview tidak bisa dibuka', 'Interview Schedule', 'Link Google Meet di email undangan interview tidak bisa dibuka, muncul pesan meeting tidak ditemukan.', 'Resolved', 'Link interview yang baru sudah dikirim ulang dan sudah kami uji.', '3171019999000007', '2026-11-29 08:18:46', '2026-12-01 08:18:46'),
('3601010000000052', 'Konfirmasi format upload berkas', 'Pendaftaran', 'Apakah berkas lamaran boleh diupload dalam format selain PDF?', 'Submitted', NULL, NULL, '2026-12-01 10:46:00', NULL);

-- =====================================================================
-- ATURAN TALENT POOL
-- Talent pool hanya berisi pelamar lowongan tipe Kerja yang ditolak
-- setelah interview: kuotanya sudah penuh padahal orangnya bagus, atau
-- belum cocok di posisi itu tetapi berpotensi di divisi lain.
-- Isi talent pool disusun ulang, maksimal 3 orang per kuartal.
-- =====================================================================
DELETE FROM talent_pool;

DROP TEMPORARY TABLE IF EXISTS tmp_talent;
CREATE TEMPORARY TABLE tmp_talent AS
SELECT x.*
FROM (
    SELECT a.id_application, a.nik, a.applied_at, j.pic_nik,
           ROW_NUMBER() OVER (PARTITION BY YEAR(a.applied_at), QUARTER(a.applied_at) ORDER BY a.id_application) AS urut
    FROM application a
    JOIN job j ON j.id_job = a.id_job
    WHERE a.id_application IN (
        -- satu lamaran Kerja yang ditolak per orang, dan orangnya belum diterima di mana pun
        SELECT MAX(b.id_application)
        FROM application b
        JOIN job k ON k.id_job = b.id_job
        WHERE k.job_type = 'Kerja' AND b.current_status = 'Rejected'
          AND NOT EXISTS (SELECT 1 FROM application c WHERE c.nik = b.nik AND c.current_status = 'Accepted')
        GROUP BY b.nik
    )
) x
WHERE x.urut <= 3;

INSERT INTO interview (id_application, interviewer_nik, tanggal, waktu, type, meeting_link, notes, status, nilai, rekomendasi, created_at)
SELECT t.id_application, t.pic_nik, DATE(t.applied_at + INTERVAL 4 DAY), '10:00:00', 'Online',
       'https://meet.google.com/sireka-interview', 'Interview pertama.', 'Completed',
       IF(t.urut = 2, 74, 82), 'Talent Pool', t.applied_at + INTERVAL 2 DAY
FROM tmp_talent t
WHERE NOT EXISTS (SELECT 1 FROM interview i WHERE i.id_application = t.id_application);

INSERT INTO candidate_stage_history (id_application, stage, status, notes, changed_by, changed_at)
SELECT t.id_application, 'Interview', 'Completed', 'Interview pertama selesai.', t.pic_nik, t.applied_at + INTERVAL 4 DAY
FROM tmp_talent t
WHERE NOT EXISTS (SELECT 1 FROM candidate_stage_history h WHERE h.id_application = t.id_application AND h.stage = 'Interview');

INSERT INTO talent_pool (nik, source_application, reason, status, added_by, added_at)
SELECT t.nik, t.id_application,
       IF(t.urut = 2,
          'Belum cocok di posisi yang dilamar, tetapi berpotensi bagus di divisi lain.',
          'Hasil interview bagus, tetapi kuota posisi sudah penuh.'),
       'Available', t.pic_nik,
       -- masuk talent pool 6 hari setelah melamar, tetap di kuartal yang sama
       LEAST(t.applied_at + INTERVAL 6 DAY,
             TIMESTAMP(LAST_DAY(MAKEDATE(YEAR(t.applied_at), 1) + INTERVAL (QUARTER(t.applied_at) * 3 - 1) MONTH), '17:00:00'))
FROM tmp_talent t;

DROP TEMPORARY TABLE tmp_talent;
