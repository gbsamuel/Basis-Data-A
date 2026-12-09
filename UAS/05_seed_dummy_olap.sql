-- =====================================================================
-- Data dummy untuk analisis OLAP SIREKA (sireka_db, struktur 14 tabel)
-- Jalankan SETELAH database.sql. Setelah itu jalankan SIREKA_DW_Main.kjb.
--
-- Isi: 2 lowongan Tech Talent, 24 pelamar (email @dummy.sireka.id, password user123),
--      81 lamaran tahun 2025-2026, 11 kandidat talent pool, 35 keluhan.
-- Aman dijalankan ulang: data dummy lama dihapus dulu.
-- File ini dibuat otomatis dengan seed acak tetap, jadi isinya selalu sama.
-- =====================================================================
USE `sireka_db`;

DELETE FROM user_all WHERE email LIKE '%@dummy.sireka.id';
DELETE FROM job WHERE nama_job IN ('Talent Acquisition Specialist', 'Internship People Analytics');

-- 1. Lowongan divisi Tech Talent & People Operations
SET @div_tt = (SELECT id_division FROM division WHERE nama_divisi = 'Tech Talent & People Operations');
INSERT INTO job (id_division, pic_nik, nama_job, job_type, durasi_bulan, deskripsi, requirements, responsibilities, min_pendidikan, experience_requirement, salary_min, salary_max, sistem_kerja, deadline, status) VALUES
(@div_tt, '3171012301900001', 'Talent Acquisition Specialist', 'Kerja', NULL, 'Mengelola rekrutmen talenta teknologi dari sourcing sampai offering.', 'Pengalaman rekrutmen IT, komunikasi baik, terbiasa mengolah data kandidat.', 'Sourcing kandidat, screening awal, koordinasi jadwal interview, employer branding.', 'S1', '1-2 Tahun', 8000000, 12000000, 'Hybrid', '2026-12-20', 'Open'),
(@div_tt, '3171019999000006', 'Internship People Analytics', 'Magang', 6, 'Program magang untuk membantu analisis data karyawan dan rekrutmen.', 'Mahasiswa tingkat akhir, menguasai Excel dan dasar SQL.', 'Menyusun laporan rekrutmen, membersihkan data karyawan, membuat dashboard HR.', 'D3', 'Fresh Graduate', 3000000, 4000000, 'Onsite', '2026-12-15', 'Open');
INSERT INTO job_skill (id_job, id_skill, is_required)
SELECT j.id_job, s.id_skill, 1 FROM job j JOIN skill s ON s.nama_skill IN ('Public Speaking & Tech Pitch', 'Excel & Analytics', 'Leadership & Agile/Scrum') WHERE j.nama_job = 'Talent Acquisition Specialist'
UNION ALL
SELECT j.id_job, s.id_skill, 1 FROM job j JOIN skill s ON s.nama_skill IN ('Excel & Analytics', 'Data Analysis & Tableau', 'SQL') WHERE j.nama_job = 'Internship People Analytics';

-- 2. Pelamar dummy
INSERT INTO user_all (nik, nama, email, password, no_telepon, role) VALUES
('3601010000000001', 'Rina Marlina', 'rina.marlina@dummy.sireka.id', '$2y$12$Fr70W3R5fPZqOdTmGC1NPOCdgM2QjK7qnh6QhiwcXKe2CVGdgxhQi', '081230000000', 'user'),
('3601010000000002', 'Yoga Pratama', 'yoga.pratama@dummy.sireka.id', '$2y$12$Fr70W3R5fPZqOdTmGC1NPOCdgM2QjK7qnh6QhiwcXKe2CVGdgxhQi', '081230000001', 'user'),
('3601010000000003', 'Dimas Aditya', 'dimas.aditya@dummy.sireka.id', '$2y$12$Fr70W3R5fPZqOdTmGC1NPOCdgM2QjK7qnh6QhiwcXKe2CVGdgxhQi', '081230000002', 'user'),
('3601010000000004', 'Putri Ayu Lestari', 'putri.ayu.lestari@dummy.sireka.id', '$2y$12$Fr70W3R5fPZqOdTmGC1NPOCdgM2QjK7qnh6QhiwcXKe2CVGdgxhQi', '081230000003', 'user'),
('3601010000000005', 'Fajar Nugroho', 'fajar.nugroho@dummy.sireka.id', '$2y$12$Fr70W3R5fPZqOdTmGC1NPOCdgM2QjK7qnh6QhiwcXKe2CVGdgxhQi', '081230000004', 'user'),
('3601010000000006', 'Intan Permatasari', 'intan.permatasari@dummy.sireka.id', '$2y$12$Fr70W3R5fPZqOdTmGC1NPOCdgM2QjK7qnh6QhiwcXKe2CVGdgxhQi', '081230000005', 'user'),
('3601010000000007', 'Arif Hidayat', 'arif.hidayat@dummy.sireka.id', '$2y$12$Fr70W3R5fPZqOdTmGC1NPOCdgM2QjK7qnh6QhiwcXKe2CVGdgxhQi', '081230000006', 'user'),
('3601010000000008', 'Melati Kusuma', 'melati.kusuma@dummy.sireka.id', '$2y$12$Fr70W3R5fPZqOdTmGC1NPOCdgM2QjK7qnh6QhiwcXKe2CVGdgxhQi', '081230000007', 'user'),
('3601010000000009', 'Bagas Saputra', 'bagas.saputra@dummy.sireka.id', '$2y$12$Fr70W3R5fPZqOdTmGC1NPOCdgM2QjK7qnh6QhiwcXKe2CVGdgxhQi', '081230000008', 'user'),
('3601010000000010', 'Sarah Amelia', 'sarah.amelia@dummy.sireka.id', '$2y$12$Fr70W3R5fPZqOdTmGC1NPOCdgM2QjK7qnh6QhiwcXKe2CVGdgxhQi', '081230000009', 'user'),
('3601010000000011', 'Hendra Wijaya', 'hendra.wijaya@dummy.sireka.id', '$2y$12$Fr70W3R5fPZqOdTmGC1NPOCdgM2QjK7qnh6QhiwcXKe2CVGdgxhQi', '081230000010', 'user'),
('3601010000000012', 'Laila Fitriani', 'laila.fitriani@dummy.sireka.id', '$2y$12$Fr70W3R5fPZqOdTmGC1NPOCdgM2QjK7qnh6QhiwcXKe2CVGdgxhQi', '081230000011', 'user'),
('3601010000000013', 'Galih Ramadhan', 'galih.ramadhan@dummy.sireka.id', '$2y$12$Fr70W3R5fPZqOdTmGC1NPOCdgM2QjK7qnh6QhiwcXKe2CVGdgxhQi', '081230000012', 'user'),
('3601010000000014', 'Nabila Khairunnisa', 'nabila.khairunnisa@dummy.sireka.id', '$2y$12$Fr70W3R5fPZqOdTmGC1NPOCdgM2QjK7qnh6QhiwcXKe2CVGdgxhQi', '081230000013', 'user'),
('3601010000000015', 'Teguh Santoso', 'teguh.santoso@dummy.sireka.id', '$2y$12$Fr70W3R5fPZqOdTmGC1NPOCdgM2QjK7qnh6QhiwcXKe2CVGdgxhQi', '081230000014', 'user'),
('3601010000000016', 'Vania Larasati', 'vania.larasati@dummy.sireka.id', '$2y$12$Fr70W3R5fPZqOdTmGC1NPOCdgM2QjK7qnh6QhiwcXKe2CVGdgxhQi', '081230000015', 'user'),
('3601010000000017', 'Rangga Saputra', 'rangga.saputra@dummy.sireka.id', '$2y$12$Fr70W3R5fPZqOdTmGC1NPOCdgM2QjK7qnh6QhiwcXKe2CVGdgxhQi', '081230000016', 'user'),
('3601010000000018', 'Citra Maharani', 'citra.maharani@dummy.sireka.id', '$2y$12$Fr70W3R5fPZqOdTmGC1NPOCdgM2QjK7qnh6QhiwcXKe2CVGdgxhQi', '081230000017', 'user'),
('3601010000000019', 'Bima Aryasatya', 'bima.aryasatya@dummy.sireka.id', '$2y$12$Fr70W3R5fPZqOdTmGC1NPOCdgM2QjK7qnh6QhiwcXKe2CVGdgxhQi', '081230000018', 'user'),
('3601010000000020', 'Dewi Anggraini', 'dewi.anggraini@dummy.sireka.id', '$2y$12$Fr70W3R5fPZqOdTmGC1NPOCdgM2QjK7qnh6QhiwcXKe2CVGdgxhQi', '081230000019', 'user'),
('3601010000000021', 'Eko Prasetyo', 'eko.prasetyo@dummy.sireka.id', '$2y$12$Fr70W3R5fPZqOdTmGC1NPOCdgM2QjK7qnh6QhiwcXKe2CVGdgxhQi', '081230000020', 'user'),
('3601010000000022', 'Farhan Maulana', 'farhan.maulana@dummy.sireka.id', '$2y$12$Fr70W3R5fPZqOdTmGC1NPOCdgM2QjK7qnh6QhiwcXKe2CVGdgxhQi', '081230000021', 'user'),
('3601010000000023', 'Gita Savitri', 'gita.savitri@dummy.sireka.id', '$2y$12$Fr70W3R5fPZqOdTmGC1NPOCdgM2QjK7qnh6QhiwcXKe2CVGdgxhQi', '081230000022', 'user'),
('3601010000000024', 'Hafiz Ramadhan', 'hafiz.ramadhan@dummy.sireka.id', '$2y$12$Fr70W3R5fPZqOdTmGC1NPOCdgM2QjK7qnh6QhiwcXKe2CVGdgxhQi', '081230000023', 'user');
INSERT INTO pelamar (nik, tanggal_lahir, jenjang_pendidikan, jurusan, institusi, status_pendidikan, tahun_lulus, alamat) VALUES
('3601010000000001', '1997-08-28', 'S1', 'Sistem Informasi', 'Universitas Indonesia', 'Lulus', 2019, 'Jl. Kenanga No. 8, Semarang'),
('3601010000000002', '2001-10-27', 'S1', 'Teknik Informatika', 'Universitas Gadjah Mada', 'Lulus', 2023, 'Jl. Melati No. 5, Bogor'),
('3601010000000003', '2001-03-26', 'D3', 'Teknik Komputer', 'Politeknik Negeri Jakarta', 'Lulus', 2023, 'Jl. Sudirman No. 22, Yogyakarta'),
('3601010000000004', '1997-08-15', 'S1', 'Statistika', 'Institut Pertanian Bogor', 'Lulus', 2019, 'Jl. Mawar No. 28, Jakarta Selatan'),
('3601010000000005', '1998-03-15', 'S1', 'Teknik Informatika', 'Universitas Diponegoro', 'Lulus', 2020, 'Jl. Cempaka No. 18, Bekasi'),
('3601010000000006', '2002-12-04', 'S1', 'Psikologi', 'Universitas Padjadjaran', 'Lulus', 2024, 'Jl. Pemuda No. 56, Tangerang'),
('3601010000000007', '2000-02-10', 'S1', 'Ilmu Komputer', 'Universitas Brawijaya', 'Lulus', 2022, 'Jl. Kenanga No. 49, Yogyakarta'),
('3601010000000008', '2001-06-01', 'S1', 'Desain Komunikasi Visual', 'Institut Teknologi Bandung', 'Lulus', 2023, 'Jl. Diponegoro No. 78, Jakarta Barat'),
('3601010000000009', '1999-09-18', 'D3', 'Manajemen Informatika', 'Politeknik Negeri Bandung', 'Lulus', 2021, 'Jl. Cempaka No. 76, Tangerang'),
('3601010000000010', '1999-09-17', 'S2', 'Ilmu Komputer', 'Institut Teknologi Bandung', 'Lulus', 2021, 'Jl. Sudirman No. 19, Bogor'),
('3601010000000011', '2002-06-24', 'S1', 'Teknik Elektro', 'Universitas Diponegoro', 'Lulus', 2024, 'Jl. Diponegoro No. 62, Semarang'),
('3601010000000012', '2002-04-09', 'S1', 'Manajemen SDM', 'Universitas Airlangga', 'Lulus', 2024, 'Jl. Mawar No. 56, Jakarta Selatan'),
('3601010000000013', '1999-08-22', 'S1', 'Sistem Informasi', 'Universitas Gadjah Mada', 'Lulus', 2021, 'Jl. Mawar No. 86, Yogyakarta'),
('3601010000000014', '2000-07-07', 'S1', 'Matematika', 'Universitas Gadjah Mada', 'Lulus', 2022, 'Jl. Merdeka No. 83, Yogyakarta'),
('3601010000000015', '2000-05-24', 'S1', 'Teknik Informatika', 'Institut Teknologi Sepuluh Nopember', 'Lulus', 2022, 'Jl. Melati No. 78, Jakarta Selatan'),
('3601010000000016', '2002-02-16', 'S1', 'Desain Produk', 'Institut Teknologi Sepuluh Nopember', 'Lulus', 2024, 'Jl. Mawar No. 2, Bogor'),
('3601010000000017', '2001-11-16', 'D3', 'Teknik Informatika', 'Politeknik Elektronika Negeri Surabaya', 'Lulus', 2023, 'Jl. Cempaka No. 12, Jakarta Selatan'),
('3601010000000018', '2000-12-18', 'S2', 'Statistika', 'Universitas Indonesia', 'Lulus', 2022, 'Jl. Cempaka No. 45, Semarang'),
('3601010000000019', '2002-11-04', 'S1', 'Teknik Informatika', 'Universitas Telkom', 'Lulus', 2024, 'Jl. Mawar No. 72, Tangerang'),
('3601010000000020', '2002-03-14', 'S1', 'Sistem Informasi', 'Universitas Bina Nusantara', 'Lulus', 2024, 'Jl. Kenanga No. 48, Bogor'),
('3601010000000021', '2000-10-07', 'S1', 'Ilmu Komputer', 'Universitas Bina Nusantara', 'Lulus', 2022, 'Jl. Pemuda No. 19, Tangerang'),
('3601010000000022', '2008-02-06', 'SMA/SMK', 'Teknik Komputer dan Jaringan', 'SMK Negeri 1 Jakarta', 'Masih Sekolah/Kuliah', 2026, 'Jl. Merdeka No. 86, Tangerang'),
('3601010000000023', '1997-09-25', 'S1', 'Ilmu Komunikasi', 'Universitas Padjadjaran', 'Lulus', 2019, 'Jl. Melati No. 79, Surabaya'),
('3601010000000024', '1998-08-05', 'S1', 'Teknik Informatika', 'Universitas Telkom', 'Lulus', 2020, 'Jl. Diponegoro No. 56, Tangerang');
INSERT INTO user_skill (nik, id_skill, level)
SELECT '3601010000000001', id_skill, 'Intermediate' FROM skill WHERE nama_skill = 'Machine Learning & PyTorch'
UNION ALL SELECT '3601010000000001', id_skill, 'Beginner' FROM skill WHERE nama_skill = 'Data Analysis & Tableau'
UNION ALL SELECT '3601010000000001', id_skill, 'Beginner' FROM skill WHERE nama_skill = 'SQL'
UNION ALL SELECT '3601010000000001', id_skill, 'Beginner' FROM skill WHERE nama_skill = 'Excel & Analytics'
UNION ALL SELECT '3601010000000002', id_skill, 'Intermediate' FROM skill WHERE nama_skill = 'SQL'
UNION ALL SELECT '3601010000000002', id_skill, 'Intermediate' FROM skill WHERE nama_skill = 'MySQL & PostgreSQL'
UNION ALL SELECT '3601010000000002', id_skill, 'Advanced' FROM skill WHERE nama_skill = 'JavaScript & TypeScript'
UNION ALL SELECT '3601010000000002', id_skill, 'Intermediate' FROM skill WHERE nama_skill = 'Git & Version Control'
UNION ALL SELECT '3601010000000003', id_skill, 'Intermediate' FROM skill WHERE nama_skill = 'Git & Version Control'
UNION ALL SELECT '3601010000000003', id_skill, 'Advanced' FROM skill WHERE nama_skill = 'AWS / GCP Cloud Architecture'
UNION ALL SELECT '3601010000000003', id_skill, 'Beginner' FROM skill WHERE nama_skill = 'Linux System Administration'
UNION ALL SELECT '3601010000000003', id_skill, 'Intermediate' FROM skill WHERE nama_skill = 'Docker & Kubernetes'
UNION ALL SELECT '3601010000000004', id_skill, 'Intermediate' FROM skill WHERE nama_skill = 'Python'
UNION ALL SELECT '3601010000000004', id_skill, 'Beginner' FROM skill WHERE nama_skill = 'SQL'
UNION ALL SELECT '3601010000000004', id_skill, 'Intermediate' FROM skill WHERE nama_skill = 'Data Analysis & Tableau'
UNION ALL SELECT '3601010000000004', id_skill, 'Advanced' FROM skill WHERE nama_skill = 'Machine Learning & PyTorch'
UNION ALL SELECT '3601010000000005', id_skill, 'Beginner' FROM skill WHERE nama_skill = 'Docker & Kubernetes'
UNION ALL SELECT '3601010000000005', id_skill, 'Advanced' FROM skill WHERE nama_skill = 'AWS / GCP Cloud Architecture'
UNION ALL SELECT '3601010000000005', id_skill, 'Intermediate' FROM skill WHERE nama_skill = 'Git & Version Control'
UNION ALL SELECT '3601010000000005', id_skill, 'Intermediate' FROM skill WHERE nama_skill = 'Linux System Administration'
UNION ALL SELECT '3601010000000006', id_skill, 'Intermediate' FROM skill WHERE nama_skill = 'Excel & Analytics'
UNION ALL SELECT '3601010000000006', id_skill, 'Beginner' FROM skill WHERE nama_skill = 'Public Speaking & Tech Pitch'
UNION ALL SELECT '3601010000000006', id_skill, 'Intermediate' FROM skill WHERE nama_skill = 'Data Analysis & Tableau'
UNION ALL SELECT '3601010000000007', id_skill, 'Beginner' FROM skill WHERE nama_skill = 'SQL'
UNION ALL SELECT '3601010000000007', id_skill, 'Beginner' FROM skill WHERE nama_skill = 'Python'
UNION ALL SELECT '3601010000000007', id_skill, 'Intermediate' FROM skill WHERE nama_skill = 'Machine Learning & PyTorch'
UNION ALL SELECT '3601010000000007', id_skill, 'Advanced' FROM skill WHERE nama_skill = 'Data Analysis & Tableau'
UNION ALL SELECT '3601010000000008', id_skill, 'Advanced' FROM skill WHERE nama_skill = 'UI/UX Design & Figma'
UNION ALL SELECT '3601010000000008', id_skill, 'Intermediate' FROM skill WHERE nama_skill = 'Public Speaking & Tech Pitch'
UNION ALL SELECT '3601010000000009', id_skill, 'Beginner' FROM skill WHERE nama_skill = 'React & Next.js'
UNION ALL SELECT '3601010000000009', id_skill, 'Beginner' FROM skill WHERE nama_skill = 'JavaScript & TypeScript'
UNION ALL SELECT '3601010000000009', id_skill, 'Intermediate' FROM skill WHERE nama_skill = 'Git & Version Control'
UNION ALL SELECT '3601010000000009', id_skill, 'Intermediate' FROM skill WHERE nama_skill = 'UI/UX Design & Figma'
UNION ALL SELECT '3601010000000010', id_skill, 'Beginner' FROM skill WHERE nama_skill = 'SQL'
UNION ALL SELECT '3601010000000010', id_skill, 'Beginner' FROM skill WHERE nama_skill = 'Python'
UNION ALL SELECT '3601010000000010', id_skill, 'Intermediate' FROM skill WHERE nama_skill = 'Cybersecurity & Ethical Hacking'
UNION ALL SELECT '3601010000000010', id_skill, 'Intermediate' FROM skill WHERE nama_skill = 'Linux System Administration'
UNION ALL SELECT '3601010000000011', id_skill, 'Intermediate' FROM skill WHERE nama_skill = 'Docker & Kubernetes'
UNION ALL SELECT '3601010000000011', id_skill, 'Advanced' FROM skill WHERE nama_skill = 'AWS / GCP Cloud Architecture'
UNION ALL SELECT '3601010000000011', id_skill, 'Intermediate' FROM skill WHERE nama_skill = 'Linux System Administration'
UNION ALL SELECT '3601010000000012', id_skill, 'Intermediate' FROM skill WHERE nama_skill = 'Public Speaking & Tech Pitch'
UNION ALL SELECT '3601010000000012', id_skill, 'Intermediate' FROM skill WHERE nama_skill = 'Excel & Analytics'
UNION ALL SELECT '3601010000000012', id_skill, 'Intermediate' FROM skill WHERE nama_skill = 'Leadership & Agile/Scrum'
UNION ALL SELECT '3601010000000012', id_skill, 'Intermediate' FROM skill WHERE nama_skill = 'Data Analysis & Tableau'
UNION ALL SELECT '3601010000000013', id_skill, 'Intermediate' FROM skill WHERE nama_skill = 'PHP & Laravel'
UNION ALL SELECT '3601010000000013', id_skill, 'Intermediate' FROM skill WHERE nama_skill = 'MySQL & PostgreSQL'
UNION ALL SELECT '3601010000000013', id_skill, 'Advanced' FROM skill WHERE nama_skill = 'JavaScript & TypeScript'
UNION ALL SELECT '3601010000000013', id_skill, 'Beginner' FROM skill WHERE nama_skill = 'SQL'
UNION ALL SELECT '3601010000000014', id_skill, 'Intermediate' FROM skill WHERE nama_skill = 'SQL'
UNION ALL SELECT '3601010000000014', id_skill, 'Advanced' FROM skill WHERE nama_skill = 'Machine Learning & PyTorch'
UNION ALL SELECT '3601010000000014', id_skill, 'Advanced' FROM skill WHERE nama_skill = 'Python'
UNION ALL SELECT '3601010000000014', id_skill, 'Beginner' FROM skill WHERE nama_skill = 'Data Analysis & Tableau'
UNION ALL SELECT '3601010000000015', id_skill, 'Advanced' FROM skill WHERE nama_skill = 'Git & Version Control'
UNION ALL SELECT '3601010000000015', id_skill, 'Beginner' FROM skill WHERE nama_skill = 'SQL'
UNION ALL SELECT '3601010000000015', id_skill, 'Intermediate' FROM skill WHERE nama_skill = 'Automated Testing (Selenium/Cypress)'
UNION ALL SELECT '3601010000000016', id_skill, 'Beginner' FROM skill WHERE nama_skill = 'Public Speaking & Tech Pitch'
UNION ALL SELECT '3601010000000016', id_skill, 'Advanced' FROM skill WHERE nama_skill = 'React & Next.js'
UNION ALL SELECT '3601010000000016', id_skill, 'Beginner' FROM skill WHERE nama_skill = 'UI/UX Design & Figma'
UNION ALL SELECT '3601010000000017', id_skill, 'Beginner' FROM skill WHERE nama_skill = 'Git & Version Control'
UNION ALL SELECT '3601010000000017', id_skill, 'Intermediate' FROM skill WHERE nama_skill = 'PHP & Laravel'
UNION ALL SELECT '3601010000000017', id_skill, 'Advanced' FROM skill WHERE nama_skill = 'MySQL & PostgreSQL'
UNION ALL SELECT '3601010000000017', id_skill, 'Beginner' FROM skill WHERE nama_skill = 'JavaScript & TypeScript'
UNION ALL SELECT '3601010000000017', id_skill, 'Beginner' FROM skill WHERE nama_skill = 'SQL'
UNION ALL SELECT '3601010000000018', id_skill, 'Beginner' FROM skill WHERE nama_skill = 'Excel & Analytics'
UNION ALL SELECT '3601010000000018', id_skill, 'Intermediate' FROM skill WHERE nama_skill = 'SQL'
UNION ALL SELECT '3601010000000018', id_skill, 'Advanced' FROM skill WHERE nama_skill = 'Python'
UNION ALL SELECT '3601010000000018', id_skill, 'Advanced' FROM skill WHERE nama_skill = 'Data Analysis & Tableau'
UNION ALL SELECT '3601010000000018', id_skill, 'Beginner' FROM skill WHERE nama_skill = 'Machine Learning & PyTorch'
UNION ALL SELECT '3601010000000019', id_skill, 'Intermediate' FROM skill WHERE nama_skill = 'Python'
UNION ALL SELECT '3601010000000019', id_skill, 'Intermediate' FROM skill WHERE nama_skill = 'Linux System Administration'
UNION ALL SELECT '3601010000000019', id_skill, 'Intermediate' FROM skill WHERE nama_skill = 'Cybersecurity & Ethical Hacking'
UNION ALL SELECT '3601010000000020', id_skill, 'Intermediate' FROM skill WHERE nama_skill = 'Automated Testing (Selenium/Cypress)'
UNION ALL SELECT '3601010000000020', id_skill, 'Intermediate' FROM skill WHERE nama_skill = 'SQL'
UNION ALL SELECT '3601010000000020', id_skill, 'Intermediate' FROM skill WHERE nama_skill = 'JavaScript & TypeScript'
UNION ALL SELECT '3601010000000020', id_skill, 'Intermediate' FROM skill WHERE nama_skill = 'Git & Version Control'
UNION ALL SELECT '3601010000000021', id_skill, 'Advanced' FROM skill WHERE nama_skill = 'Git & Version Control'
UNION ALL SELECT '3601010000000021', id_skill, 'Intermediate' FROM skill WHERE nama_skill = 'JavaScript & TypeScript'
UNION ALL SELECT '3601010000000021', id_skill, 'Intermediate' FROM skill WHERE nama_skill = 'UI/UX Design & Figma'
UNION ALL SELECT '3601010000000022', id_skill, 'Intermediate' FROM skill WHERE nama_skill = 'Git & Version Control'
UNION ALL SELECT '3601010000000022', id_skill, 'Advanced' FROM skill WHERE nama_skill = 'Linux System Administration'
UNION ALL SELECT '3601010000000023', id_skill, 'Intermediate' FROM skill WHERE nama_skill = 'Excel & Analytics'
UNION ALL SELECT '3601010000000023', id_skill, 'Intermediate' FROM skill WHERE nama_skill = 'Public Speaking & Tech Pitch'
UNION ALL SELECT '3601010000000023', id_skill, 'Beginner' FROM skill WHERE nama_skill = 'Leadership & Agile/Scrum'
UNION ALL SELECT '3601010000000024', id_skill, 'Intermediate' FROM skill WHERE nama_skill = 'Data Analysis & Tableau'
UNION ALL SELECT '3601010000000024', id_skill, 'Intermediate' FROM skill WHERE nama_skill = 'SQL'
UNION ALL SELECT '3601010000000024', id_skill, 'Beginner' FROM skill WHERE nama_skill = 'Python';

-- 3. Lamaran 2025-2026 (cv_file 'dummy/...' = penanda data dummy)
INSERT INTO application (nik, id_job, cv_file, cover_letter, applied_at, current_status) VALUES
('3601010000000016', (SELECT id_job FROM job WHERE nama_job = 'PKL IT Support & Jaringan'), 'dummy/cv_001.pdf', 'Lamaran data dummy untuk analisis OLAP.', '2025-01-19 16:45:00', 'Rejected'),
('3601010000000013', (SELECT id_job FROM job WHERE nama_job = 'Cyber Security Analyst'), 'dummy/cv_002.pdf', 'Lamaran data dummy untuk analisis OLAP.', '2025-02-01 15:45:00', 'Rejected'),
('3601010000000017', (SELECT id_job FROM job WHERE nama_job = 'Cyber Security Analyst'), 'dummy/cv_003.pdf', 'Lamaran data dummy untuk analisis OLAP.', '2025-02-08 15:00:00', 'Rejected'),
('3601010000000013', (SELECT id_job FROM job WHERE nama_job = 'Internship Web Developer'), 'dummy/cv_004.pdf', 'Lamaran data dummy untuk analisis OLAP.', '2025-02-16 08:20:00', 'Rejected'),
('3601010000000004', (SELECT id_job FROM job WHERE nama_job = 'Mobile Application Developer'), 'dummy/cv_005.pdf', 'Lamaran data dummy untuk analisis OLAP.', '2025-03-04 14:00:00', 'Rejected'),
('3601010000000017', (SELECT id_job FROM job WHERE nama_job = 'Internship Web Developer'), 'dummy/cv_006.pdf', 'Lamaran data dummy untuk analisis OLAP.', '2025-03-22 11:00:00', 'Rejected'),
('3601010000000002', (SELECT id_job FROM job WHERE nama_job = 'Senior Backend Engineer'), 'dummy/cv_007.pdf', 'Lamaran data dummy untuk analisis OLAP.', '2025-04-05 16:40:00', 'Rejected'),
('3601010000000016', (SELECT id_job FROM job WHERE nama_job = 'AI & Machine Learning Specialist'), 'dummy/cv_008.pdf', 'Lamaran data dummy untuk analisis OLAP.', '2025-04-06 16:20:00', 'Rejected'),
('3601010000000012', (SELECT id_job FROM job WHERE nama_job = 'IT Support & System Administrator'), 'dummy/cv_009.pdf', 'Lamaran data dummy untuk analisis OLAP.', '2025-04-19 13:45:00', 'Rejected'),
('3601010000000016', (SELECT id_job FROM job WHERE nama_job = 'Senior Backend Engineer'), 'dummy/cv_010.pdf', 'Lamaran data dummy untuk analisis OLAP.', '2025-04-22 12:10:00', 'Rejected'),
('3601010000000007', (SELECT id_job FROM job WHERE nama_job = 'IT Support & System Administrator'), 'dummy/cv_011.pdf', 'Lamaran data dummy untuk analisis OLAP.', '2025-05-07 10:30:00', 'Rejected'),
('3601010000000011', (SELECT id_job FROM job WHERE nama_job = 'IT Support & System Administrator'), 'dummy/cv_012.pdf', 'Lamaran data dummy untuk analisis OLAP.', '2025-05-09 14:50:00', 'Rejected'),
('3601010000000005', (SELECT id_job FROM job WHERE nama_job = 'IT Support & System Administrator'), 'dummy/cv_013.pdf', 'Lamaran data dummy untuk analisis OLAP.', '2025-06-15 16:50:00', 'Accepted'),
('3601010000000010', (SELECT id_job FROM job WHERE nama_job = 'Senior Backend Engineer'), 'dummy/cv_014.pdf', 'Lamaran data dummy untuk analisis OLAP.', '2025-07-09 16:15:00', 'Accepted'),
('3601010000000008', (SELECT id_job FROM job WHERE nama_job = 'UI/UX Product Designer'), 'dummy/cv_015.pdf', 'Lamaran data dummy untuk analisis OLAP.', '2025-07-16 14:10:00', 'Accepted'),
('3601010000000012', (SELECT id_job FROM job WHERE nama_job = 'Internship Data Science & AI'), 'dummy/cv_016.pdf', 'Lamaran data dummy untuk analisis OLAP.', '2025-07-17 16:40:00', 'Accepted'),
('3601010000000004', (SELECT id_job FROM job WHERE nama_job = 'Senior Backend Engineer'), 'dummy/cv_017.pdf', 'Lamaran data dummy untuk analisis OLAP.', '2025-08-01 11:00:00', 'Rejected'),
('3601010000000004', (SELECT id_job FROM job WHERE nama_job = 'Cyber Security Analyst'), 'dummy/cv_018.pdf', 'Lamaran data dummy untuk analisis OLAP.', '2025-08-19 10:00:00', 'Rejected'),
('3601010000000007', (SELECT id_job FROM job WHERE nama_job = 'Data Analyst'), 'dummy/cv_019.pdf', 'Lamaran data dummy untuk analisis OLAP.', '2025-08-24 13:50:00', 'Accepted'),
('3601010000000011', (SELECT id_job FROM job WHERE nama_job = 'Internship Web Developer'), 'dummy/cv_020.pdf', 'Lamaran data dummy untuk analisis OLAP.', '2025-09-13 16:00:00', 'Rejected'),
('3601010000000001', (SELECT id_job FROM job WHERE nama_job = 'Data Analyst'), 'dummy/cv_021.pdf', 'Lamaran data dummy untuk analisis OLAP.', '2025-09-14 14:50:00', 'Rejected'),
('3601010000000012', (SELECT id_job FROM job WHERE nama_job = 'Mobile Application Developer'), 'dummy/cv_022.pdf', 'Lamaran data dummy untuk analisis OLAP.', '2025-09-27 14:15:00', 'Rejected'),
('3601010000000014', (SELECT id_job FROM job WHERE nama_job = 'AI & Machine Learning Specialist'), 'dummy/cv_023.pdf', 'Lamaran data dummy untuk analisis OLAP.', '2025-10-05 11:20:00', 'Rejected'),
('3601010000000003', (SELECT id_job FROM job WHERE nama_job = 'IT Support & System Administrator'), 'dummy/cv_024.pdf', 'Lamaran data dummy untuk analisis OLAP.', '2025-11-19 09:10:00', 'Accepted'),
('3601010000000001', (SELECT id_job FROM job WHERE nama_job = 'Cloud DevOps Specialist'), 'dummy/cv_025.pdf', 'Lamaran data dummy untuk analisis OLAP.', '2025-11-20 10:50:00', 'Rejected'),
('3601010000000022', (SELECT id_job FROM job WHERE nama_job = 'Management Trainee - IT Leadership'), 'dummy/cv_026.pdf', 'Lamaran data dummy untuk analisis OLAP.', '2025-11-26 14:10:00', 'Rejected'),
('3601010000000001', (SELECT id_job FROM job WHERE nama_job = 'Internship Data Science & AI'), 'dummy/cv_027.pdf', 'Lamaran data dummy untuk analisis OLAP.', '2025-12-03 12:00:00', 'Rejected'),
('3601010000000018', (SELECT id_job FROM job WHERE nama_job = 'Data Analyst'), 'dummy/cv_028.pdf', 'Lamaran data dummy untuk analisis OLAP.', '2025-12-05 15:20:00', 'Rejected'),
('3601010000000023', (SELECT id_job FROM job WHERE nama_job = 'UI/UX Product Designer'), 'dummy/cv_029.pdf', 'Lamaran data dummy untuk analisis OLAP.', '2025-12-10 14:40:00', 'Rejected'),
('3601010000000020', (SELECT id_job FROM job WHERE nama_job = 'Senior Backend Engineer'), 'dummy/cv_030.pdf', 'Lamaran data dummy untuk analisis OLAP.', '2025-12-21 14:30:00', 'Rejected'),
('3601010000000021', (SELECT id_job FROM job WHERE nama_job = 'Internship Web Developer'), 'dummy/cv_031.pdf', 'Lamaran data dummy untuk analisis OLAP.', '2026-01-12 09:40:00', 'Rejected'),
('3601010000000002', (SELECT id_job FROM job WHERE nama_job = 'Internship Web Developer'), 'dummy/cv_032.pdf', 'Lamaran data dummy untuk analisis OLAP.', '2026-01-13 12:45:00', 'Accepted'),
('3601010000000024', (SELECT id_job FROM job WHERE nama_job = 'Mobile Application Developer'), 'dummy/cv_033.pdf', 'Lamaran data dummy untuk analisis OLAP.', '2026-01-20 11:30:00', 'Rejected'),
('3601010000000009', (SELECT id_job FROM job WHERE nama_job = 'Mobile Application Developer'), 'dummy/cv_034.pdf', 'Lamaran data dummy untuk analisis OLAP.', '2026-01-25 10:00:00', 'Rejected'),
('3601010000000013', (SELECT id_job FROM job WHERE nama_job = 'QA Automation Engineer'), 'dummy/cv_035.pdf', 'Lamaran data dummy untuk analisis OLAP.', '2026-02-01 11:20:00', 'Accepted'),
('3601010000000019', (SELECT id_job FROM job WHERE nama_job = 'Cyber Security Analyst'), 'dummy/cv_036.pdf', 'Lamaran data dummy untuk analisis OLAP.', '2026-02-11 16:45:00', 'Rejected'),
('3601010000000018', (SELECT id_job FROM job WHERE nama_job = 'AI & Machine Learning Specialist'), 'dummy/cv_037.pdf', 'Lamaran data dummy untuk analisis OLAP.', '2026-03-01 12:20:00', 'Rejected'),
('3601010000000011', (SELECT id_job FROM job WHERE nama_job = 'Cloud DevOps Specialist'), 'dummy/cv_038.pdf', 'Lamaran data dummy untuk analisis OLAP.', '2026-03-11 11:20:00', 'Rejected'),
('3601010000000020', (SELECT id_job FROM job WHERE nama_job = 'Management Trainee - IT Leadership'), 'dummy/cv_039.pdf', 'Lamaran data dummy untuk analisis OLAP.', '2026-03-14 14:30:00', 'Accepted'),
('3601010000000011', (SELECT id_job FROM job WHERE nama_job = 'AI & Machine Learning Specialist'), 'dummy/cv_040.pdf', 'Lamaran data dummy untuk analisis OLAP.', '2026-03-16 11:50:00', 'Rejected'),
('3601010000000017', (SELECT id_job FROM job WHERE nama_job = 'Mobile Application Developer'), 'dummy/cv_041.pdf', 'Lamaran data dummy untuk analisis OLAP.', '2026-03-18 14:40:00', 'Rejected'),
('3601010000000015', (SELECT id_job FROM job WHERE nama_job = 'Management Trainee - IT Leadership'), 'dummy/cv_042.pdf', 'Lamaran data dummy untuk analisis OLAP.', '2026-04-02 08:40:00', 'Rejected'),
('3601010000000009', (SELECT id_job FROM job WHERE nama_job = 'AI & Machine Learning Specialist'), 'dummy/cv_043.pdf', 'Lamaran data dummy untuk analisis OLAP.', '2026-04-23 14:30:00', 'Rejected'),
('3601010000000024', (SELECT id_job FROM job WHERE nama_job = 'AI & Machine Learning Specialist'), 'dummy/cv_044.pdf', 'Lamaran data dummy untuk analisis OLAP.', '2026-04-24 08:15:00', 'Rejected'),
('3601010000000022', (SELECT id_job FROM job WHERE nama_job = 'Internship Web Developer'), 'dummy/cv_045.pdf', 'Lamaran data dummy untuk analisis OLAP.', '2026-05-05 15:45:00', 'Rejected'),
('3601010000000022', (SELECT id_job FROM job WHERE nama_job = 'AI & Machine Learning Specialist'), 'dummy/cv_046.pdf', 'Lamaran data dummy untuk analisis OLAP.', '2026-05-21 14:20:00', 'Rejected'),
('3601010000000024', (SELECT id_job FROM job WHERE nama_job = 'Internship Data Science & AI'), 'dummy/cv_047.pdf', 'Lamaran data dummy untuk analisis OLAP.', '2026-05-28 10:20:00', 'Rejected'),
('3601010000000014', (SELECT id_job FROM job WHERE nama_job = 'Data Analyst'), 'dummy/cv_048.pdf', 'Lamaran data dummy untuk analisis OLAP.', '2026-05-30 14:15:00', 'Rejected'),
('3601010000000006', (SELECT id_job FROM job WHERE nama_job = 'Senior Backend Engineer'), 'dummy/cv_049.pdf', 'Lamaran data dummy untuk analisis OLAP.', '2026-06-01 13:40:00', 'Accepted'),
('3601010000000006', (SELECT id_job FROM job WHERE nama_job = 'Cyber Security Analyst'), 'dummy/cv_050.pdf', 'Lamaran data dummy untuk analisis OLAP.', '2026-06-05 13:20:00', 'Rejected'),
('3601010000000009', (SELECT id_job FROM job WHERE nama_job = 'Data Analyst'), 'dummy/cv_051.pdf', 'Lamaran data dummy untuk analisis OLAP.', '2026-06-05 14:40:00', 'Accepted'),
('3601010000000017', (SELECT id_job FROM job WHERE nama_job = 'Senior Backend Engineer'), 'dummy/cv_052.pdf', 'Lamaran data dummy untuk analisis OLAP.', '2026-06-13 15:45:00', 'Rejected'),
('3601010000000022', (SELECT id_job FROM job WHERE nama_job = 'Data Analyst'), 'dummy/cv_053.pdf', 'Lamaran data dummy untuk analisis OLAP.', '2026-06-14 08:15:00', 'Rejected'),
('3601010000000014', (SELECT id_job FROM job WHERE nama_job = 'PKL IT Support & Jaringan'), 'dummy/cv_054.pdf', 'Lamaran data dummy untuk analisis OLAP.', '2026-06-27 09:50:00', 'Rejected'),
('3601010000000021', (SELECT id_job FROM job WHERE nama_job = 'Mobile Application Developer'), 'dummy/cv_055.pdf', 'Lamaran data dummy untuk analisis OLAP.', '2026-07-19 09:15:00', 'Rejected'),
('3601010000000022', (SELECT id_job FROM job WHERE nama_job = 'Talent Acquisition Specialist'), 'dummy/cv_056.pdf', 'Lamaran data dummy untuk analisis OLAP.', '2026-07-26 15:15:00', 'Rejected'),
('3601010000000016', (SELECT id_job FROM job WHERE nama_job = 'Internship Web Developer'), 'dummy/cv_057.pdf', 'Lamaran data dummy untuk analisis OLAP.', '2026-08-04 10:40:00', 'Rejected'),
('3601010000000024', (SELECT id_job FROM job WHERE nama_job = 'Cyber Security Analyst'), 'dummy/cv_058.pdf', 'Lamaran data dummy untuk analisis OLAP.', '2026-08-11 10:00:00', 'Accepted'),
('3601010000000021', (SELECT id_job FROM job WHERE nama_job = 'Management Trainee - IT Leadership'), 'dummy/cv_059.pdf', 'Lamaran data dummy untuk analisis OLAP.', '2026-08-12 13:40:00', 'Interview'),
('3601010000000014', (SELECT id_job FROM job WHERE nama_job = 'Internship Web Developer'), 'dummy/cv_060.pdf', 'Lamaran data dummy untuk analisis OLAP.', '2026-08-25 13:10:00', 'Rejected'),
('3601010000000015', (SELECT id_job FROM job WHERE nama_job = 'QA Automation Engineer'), 'dummy/cv_061.pdf', 'Lamaran data dummy untuk analisis OLAP.', '2026-09-08 14:50:00', 'Accepted'),
('3601010000000023', (SELECT id_job FROM job WHERE nama_job = 'Data Analyst'), 'dummy/cv_062.pdf', 'Lamaran data dummy untuk analisis OLAP.', '2026-09-10 15:10:00', 'Accepted'),
('3601010000000024', (SELECT id_job FROM job WHERE nama_job = 'Senior Backend Engineer'), 'dummy/cv_063.pdf', 'Lamaran data dummy untuk analisis OLAP.', '2026-09-16 10:20:00', 'Final Decision'),
('3601010000000011', (SELECT id_job FROM job WHERE nama_job = 'Senior Backend Engineer'), 'dummy/cv_064.pdf', 'Lamaran data dummy untuk analisis OLAP.', '2026-09-19 15:50:00', 'Interview'),
('3601010000000014', (SELECT id_job FROM job WHERE nama_job = 'Internship Data Science & AI'), 'dummy/cv_065.pdf', 'Lamaran data dummy untuk analisis OLAP.', '2026-09-23 08:45:00', 'Accepted'),
('3601010000000019', (SELECT id_job FROM job WHERE nama_job = 'Internship Web Developer'), 'dummy/cv_066.pdf', 'Lamaran data dummy untuk analisis OLAP.', '2026-09-27 11:30:00', 'Interview'),
('3601010000000001', (SELECT id_job FROM job WHERE nama_job = 'Mobile Application Developer'), 'dummy/cv_067.pdf', 'Lamaran data dummy untuk analisis OLAP.', '2026-10-02 10:00:00', 'Document Screening'),
('3601010000000016', (SELECT id_job FROM job WHERE nama_job = 'Cyber Security Analyst'), 'dummy/cv_068.pdf', 'Lamaran data dummy untuk analisis OLAP.', '2026-10-04 15:10:00', 'Interview Scheduling'),
('3601010000000021', (SELECT id_job FROM job WHERE nama_job = 'Data Analyst'), 'dummy/cv_069.pdf', 'Lamaran data dummy untuk analisis OLAP.', '2026-10-07 14:15:00', 'Interview'),
('3601010000000001', (SELECT id_job FROM job WHERE nama_job = 'Internship Web Developer'), 'dummy/cv_070.pdf', 'Lamaran data dummy untuk analisis OLAP.', '2026-10-10 12:30:00', 'Applied'),
('3601010000000011', (SELECT id_job FROM job WHERE nama_job = 'Cyber Security Analyst'), 'dummy/cv_071.pdf', 'Lamaran data dummy untuk analisis OLAP.', '2026-10-10 12:30:00', 'Interview'),
('3601010000000016', (SELECT id_job FROM job WHERE nama_job = 'Management Trainee - IT Leadership'), 'dummy/cv_072.pdf', 'Lamaran data dummy untuk analisis OLAP.', '2026-10-17 12:40:00', 'HR Review'),
('3601010000000016', (SELECT id_job FROM job WHERE nama_job = 'Internship Data Science & AI'), 'dummy/cv_073.pdf', 'Lamaran data dummy untuk analisis OLAP.', '2026-10-22 09:30:00', 'Interview Scheduling'),
('3601010000000016', (SELECT id_job FROM job WHERE nama_job = 'UI/UX Product Designer'), 'dummy/cv_074.pdf', 'Lamaran data dummy untuk analisis OLAP.', '2026-10-23 16:20:00', 'Document Screening'),
('3601010000000018', (SELECT id_job FROM job WHERE nama_job = 'Management Trainee - IT Leadership'), 'dummy/cv_075.pdf', 'Lamaran data dummy untuk analisis OLAP.', '2026-10-26 14:40:00', 'Interview'),
('3601010000000018', (SELECT id_job FROM job WHERE nama_job = 'Senior Backend Engineer'), 'dummy/cv_076.pdf', 'Lamaran data dummy untuk analisis OLAP.', '2026-10-31 08:10:00', 'Applied'),
('3601010000000004', (SELECT id_job FROM job WHERE nama_job = 'AI & Machine Learning Specialist'), 'dummy/cv_077.pdf', 'Lamaran data dummy untuk analisis OLAP.', '2026-11-07 11:45:00', 'Applied'),
('3601010000000018', (SELECT id_job FROM job WHERE nama_job = 'Mobile Application Developer'), 'dummy/cv_078.pdf', 'Lamaran data dummy untuk analisis OLAP.', '2026-11-12 17:00:00', 'Applied'),
('3601010000000017', (SELECT id_job FROM job WHERE nama_job = 'Talent Acquisition Specialist'), 'dummy/cv_079.pdf', 'Lamaran data dummy untuk analisis OLAP.', '2026-11-14 17:00:00', 'Applied'),
('3601010000000004', (SELECT id_job FROM job WHERE nama_job = 'Internship Data Science & AI'), 'dummy/cv_080.pdf', 'Lamaran data dummy untuk analisis OLAP.', '2026-11-16 17:00:00', 'Applied'),
('3601010000000016', (SELECT id_job FROM job WHERE nama_job = 'Mobile Application Developer'), 'dummy/cv_081.pdf', 'Lamaran data dummy untuk analisis OLAP.', '2026-11-18 17:00:00', 'Document Screening');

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

-- Riwayat tahap: tahap awal Applied, lalu status terakhir
INSERT INTO candidate_stage_history (id_application, stage, status, notes, changed_by, changed_at)
SELECT id_application, 'Applied', IF(current_status = 'Applied', 'Current', 'Completed'), 'Lamaran dikirim.', NULL, applied_at FROM application WHERE cv_file LIKE 'dummy/%';
INSERT INTO candidate_stage_history (id_application, stage, status, notes, changed_by, changed_at)
SELECT id_application, 'Rejected', 'Current', 'Status diperbarui oleh HR.', '3171012503880002', '2025-01-24 16:45:00' FROM application WHERE cv_file = 'dummy/cv_001.pdf'
UNION ALL SELECT id_application, 'Rejected', 'Current', 'Status diperbarui oleh HR.', '3171019999000006', '2025-02-22 15:45:00' FROM application WHERE cv_file = 'dummy/cv_002.pdf'
UNION ALL SELECT id_application, 'Rejected', 'Current', 'Status diperbarui oleh HR.', '3171012301900001', '2025-03-07 15:00:00' FROM application WHERE cv_file = 'dummy/cv_003.pdf'
UNION ALL SELECT id_application, 'Rejected', 'Current', 'Status diperbarui oleh HR.', '3171012503880002', '2025-03-09 08:20:00' FROM application WHERE cv_file = 'dummy/cv_004.pdf'
UNION ALL SELECT id_application, 'Rejected', 'Current', 'Status diperbarui oleh HR.', '3171019999000007', '2025-03-19 14:00:00' FROM application WHERE cv_file = 'dummy/cv_005.pdf'
UNION ALL SELECT id_application, 'Rejected', 'Current', 'Status diperbarui oleh HR.', '3171012503880002', '2025-04-01 11:00:00' FROM application WHERE cv_file = 'dummy/cv_006.pdf'
UNION ALL SELECT id_application, 'Rejected', 'Current', 'Status diperbarui oleh HR.', '3171019999000007', '2025-04-11 16:40:00' FROM application WHERE cv_file = 'dummy/cv_007.pdf'
UNION ALL SELECT id_application, 'Rejected', 'Current', 'Status diperbarui oleh HR.', '3171019999000006', '2025-04-29 16:20:00' FROM application WHERE cv_file = 'dummy/cv_008.pdf'
UNION ALL SELECT id_application, 'Rejected', 'Current', 'Status diperbarui oleh HR.', '3171012301900001', '2025-05-02 13:45:00' FROM application WHERE cv_file = 'dummy/cv_009.pdf'
UNION ALL SELECT id_application, 'Rejected', 'Current', 'Status diperbarui oleh HR.', '3171012503880002', '2025-05-11 12:10:00' FROM application WHERE cv_file = 'dummy/cv_010.pdf'
UNION ALL SELECT id_application, 'Rejected', 'Current', 'Status diperbarui oleh HR.', '3171012503880002', '2025-06-01 10:30:00' FROM application WHERE cv_file = 'dummy/cv_011.pdf'
UNION ALL SELECT id_application, 'Rejected', 'Current', 'Status diperbarui oleh HR.', '3171019999000006', '2025-06-04 14:50:00' FROM application WHERE cv_file = 'dummy/cv_012.pdf'
UNION ALL SELECT id_application, 'Accepted', 'Current', 'Status diperbarui oleh HR.', '3171012503880002', '2025-07-04 16:50:00' FROM application WHERE cv_file = 'dummy/cv_013.pdf'
UNION ALL SELECT id_application, 'Accepted', 'Current', 'Status diperbarui oleh HR.', '3171012301900001', '2025-07-21 16:15:00' FROM application WHERE cv_file = 'dummy/cv_014.pdf'
UNION ALL SELECT id_application, 'Accepted', 'Current', 'Status diperbarui oleh HR.', '3171012301900001', '2025-08-15 14:10:00' FROM application WHERE cv_file = 'dummy/cv_015.pdf'
UNION ALL SELECT id_application, 'Accepted', 'Current', 'Status diperbarui oleh HR.', '3171012301900001', '2025-07-23 16:40:00' FROM application WHERE cv_file = 'dummy/cv_016.pdf'
UNION ALL SELECT id_application, 'Rejected', 'Current', 'Status diperbarui oleh HR.', '3171019999000007', '2025-08-30 11:00:00' FROM application WHERE cv_file = 'dummy/cv_017.pdf'
UNION ALL SELECT id_application, 'Rejected', 'Current', 'Status diperbarui oleh HR.', '3171012301900001', '2025-08-27 10:00:00' FROM application WHERE cv_file = 'dummy/cv_018.pdf'
UNION ALL SELECT id_application, 'Accepted', 'Current', 'Status diperbarui oleh HR.', '3171012503880002', '2025-09-01 13:50:00' FROM application WHERE cv_file = 'dummy/cv_019.pdf'
UNION ALL SELECT id_application, 'Rejected', 'Current', 'Status diperbarui oleh HR.', '3171019999000007', '2025-10-10 16:00:00' FROM application WHERE cv_file = 'dummy/cv_020.pdf'
UNION ALL SELECT id_application, 'Rejected', 'Current', 'Status diperbarui oleh HR.', '3171019999000007', '2025-10-01 14:50:00' FROM application WHERE cv_file = 'dummy/cv_021.pdf'
UNION ALL SELECT id_application, 'Rejected', 'Current', 'Status diperbarui oleh HR.', '3171012301900001', '2025-10-24 14:15:00' FROM application WHERE cv_file = 'dummy/cv_022.pdf'
UNION ALL SELECT id_application, 'Rejected', 'Current', 'Status diperbarui oleh HR.', '3171012301900001', '2025-10-24 11:20:00' FROM application WHERE cv_file = 'dummy/cv_023.pdf'
UNION ALL SELECT id_application, 'Accepted', 'Current', 'Status diperbarui oleh HR.', '3171012503880002', '2025-12-05 09:10:00' FROM application WHERE cv_file = 'dummy/cv_024.pdf'
UNION ALL SELECT id_application, 'Rejected', 'Current', 'Status diperbarui oleh HR.', '3171019999000006', '2025-12-09 10:50:00' FROM application WHERE cv_file = 'dummy/cv_025.pdf'
UNION ALL SELECT id_application, 'Rejected', 'Current', 'Status diperbarui oleh HR.', '3171012503880002', '2025-12-11 14:10:00' FROM application WHERE cv_file = 'dummy/cv_026.pdf'
UNION ALL SELECT id_application, 'Rejected', 'Current', 'Status diperbarui oleh HR.', '3171012503880002', '2025-12-09 12:00:00' FROM application WHERE cv_file = 'dummy/cv_027.pdf'
UNION ALL SELECT id_application, 'Rejected', 'Current', 'Status diperbarui oleh HR.', '3171012503880002', '2025-12-14 15:20:00' FROM application WHERE cv_file = 'dummy/cv_028.pdf'
UNION ALL SELECT id_application, 'Rejected', 'Current', 'Status diperbarui oleh HR.', '3171012503880002', '2026-01-06 14:40:00' FROM application WHERE cv_file = 'dummy/cv_029.pdf'
UNION ALL SELECT id_application, 'Rejected', 'Current', 'Status diperbarui oleh HR.', '3171012503880002', '2026-01-03 14:30:00' FROM application WHERE cv_file = 'dummy/cv_030.pdf'
UNION ALL SELECT id_application, 'Rejected', 'Current', 'Status diperbarui oleh HR.', '3171019999000007', '2026-02-08 09:40:00' FROM application WHERE cv_file = 'dummy/cv_031.pdf'
UNION ALL SELECT id_application, 'Accepted', 'Current', 'Status diperbarui oleh HR.', '3171012503880002', '2026-02-10 12:45:00' FROM application WHERE cv_file = 'dummy/cv_032.pdf'
UNION ALL SELECT id_application, 'Rejected', 'Current', 'Status diperbarui oleh HR.', '3171012503880002', '2026-02-07 11:30:00' FROM application WHERE cv_file = 'dummy/cv_033.pdf'
UNION ALL SELECT id_application, 'Rejected', 'Current', 'Status diperbarui oleh HR.', '3171012301900001', '2026-02-03 10:00:00' FROM application WHERE cv_file = 'dummy/cv_034.pdf'
UNION ALL SELECT id_application, 'Accepted', 'Current', 'Status diperbarui oleh HR.', '3171012503880002', '2026-02-23 11:20:00' FROM application WHERE cv_file = 'dummy/cv_035.pdf'
UNION ALL SELECT id_application, 'Rejected', 'Current', 'Status diperbarui oleh HR.', '3171012301900001', '2026-02-28 16:45:00' FROM application WHERE cv_file = 'dummy/cv_036.pdf'
UNION ALL SELECT id_application, 'Rejected', 'Current', 'Status diperbarui oleh HR.', '3171012301900001', '2026-03-21 12:20:00' FROM application WHERE cv_file = 'dummy/cv_037.pdf'
UNION ALL SELECT id_application, 'Rejected', 'Current', 'Status diperbarui oleh HR.', '3171012301900001', '2026-03-29 11:20:00' FROM application WHERE cv_file = 'dummy/cv_038.pdf'
UNION ALL SELECT id_application, 'Accepted', 'Current', 'Status diperbarui oleh HR.', '3171019999000006', '2026-03-21 14:30:00' FROM application WHERE cv_file = 'dummy/cv_039.pdf'
UNION ALL SELECT id_application, 'Rejected', 'Current', 'Status diperbarui oleh HR.', '3171019999000006', '2026-03-31 11:50:00' FROM application WHERE cv_file = 'dummy/cv_040.pdf'
UNION ALL SELECT id_application, 'Rejected', 'Current', 'Status diperbarui oleh HR.', '3171019999000006', '2026-03-27 14:40:00' FROM application WHERE cv_file = 'dummy/cv_041.pdf'
UNION ALL SELECT id_application, 'Rejected', 'Current', 'Status diperbarui oleh HR.', '3171012503880002', '2026-04-23 08:40:00' FROM application WHERE cv_file = 'dummy/cv_042.pdf'
UNION ALL SELECT id_application, 'Rejected', 'Current', 'Status diperbarui oleh HR.', '3171019999000007', '2026-05-20 14:30:00' FROM application WHERE cv_file = 'dummy/cv_043.pdf'
UNION ALL SELECT id_application, 'Rejected', 'Current', 'Status diperbarui oleh HR.', '3171012503880002', '2026-05-13 08:15:00' FROM application WHERE cv_file = 'dummy/cv_044.pdf'
UNION ALL SELECT id_application, 'Rejected', 'Current', 'Status diperbarui oleh HR.', '3171012301900001', '2026-05-17 15:45:00' FROM application WHERE cv_file = 'dummy/cv_045.pdf'
UNION ALL SELECT id_application, 'Rejected', 'Current', 'Status diperbarui oleh HR.', '3171019999000007', '2026-06-16 14:20:00' FROM application WHERE cv_file = 'dummy/cv_046.pdf'
UNION ALL SELECT id_application, 'Rejected', 'Current', 'Status diperbarui oleh HR.', '3171012301900001', '2026-06-27 10:20:00' FROM application WHERE cv_file = 'dummy/cv_047.pdf'
UNION ALL SELECT id_application, 'Rejected', 'Current', 'Status diperbarui oleh HR.', '3171019999000007', '2026-06-17 14:15:00' FROM application WHERE cv_file = 'dummy/cv_048.pdf'
UNION ALL SELECT id_application, 'Accepted', 'Current', 'Status diperbarui oleh HR.', '3171012301900001', '2026-06-25 13:40:00' FROM application WHERE cv_file = 'dummy/cv_049.pdf'
UNION ALL SELECT id_application, 'Rejected', 'Current', 'Status diperbarui oleh HR.', '3171012301900001', '2026-07-01 13:20:00' FROM application WHERE cv_file = 'dummy/cv_050.pdf'
UNION ALL SELECT id_application, 'Accepted', 'Current', 'Status diperbarui oleh HR.', '3171019999000007', '2026-06-22 14:40:00' FROM application WHERE cv_file = 'dummy/cv_051.pdf'
UNION ALL SELECT id_application, 'Rejected', 'Current', 'Status diperbarui oleh HR.', '3171019999000006', '2026-07-05 15:45:00' FROM application WHERE cv_file = 'dummy/cv_052.pdf'
UNION ALL SELECT id_application, 'Rejected', 'Current', 'Status diperbarui oleh HR.', '3171019999000007', '2026-07-02 08:15:00' FROM application WHERE cv_file = 'dummy/cv_053.pdf'
UNION ALL SELECT id_application, 'Rejected', 'Current', 'Status diperbarui oleh HR.', '3171012301900001', '2026-07-08 09:50:00' FROM application WHERE cv_file = 'dummy/cv_054.pdf'
UNION ALL SELECT id_application, 'Rejected', 'Current', 'Status diperbarui oleh HR.', '3171012503880002', '2026-08-13 09:15:00' FROM application WHERE cv_file = 'dummy/cv_055.pdf'
UNION ALL SELECT id_application, 'Rejected', 'Current', 'Status diperbarui oleh HR.', '3171019999000007', '2026-08-02 15:15:00' FROM application WHERE cv_file = 'dummy/cv_056.pdf'
UNION ALL SELECT id_application, 'Rejected', 'Current', 'Status diperbarui oleh HR.', '3171012301900001', '2026-08-10 10:40:00' FROM application WHERE cv_file = 'dummy/cv_057.pdf'
UNION ALL SELECT id_application, 'Accepted', 'Current', 'Status diperbarui oleh HR.', '3171019999000007', '2026-09-06 10:00:00' FROM application WHERE cv_file = 'dummy/cv_058.pdf'
UNION ALL SELECT id_application, 'Interview', 'Current', 'Status diperbarui oleh HR.', '3171012301900001', '2026-09-11 13:40:00' FROM application WHERE cv_file = 'dummy/cv_059.pdf'
UNION ALL SELECT id_application, 'Rejected', 'Current', 'Status diperbarui oleh HR.', '3171012301900001', '2026-09-20 13:10:00' FROM application WHERE cv_file = 'dummy/cv_060.pdf'
UNION ALL SELECT id_application, 'Accepted', 'Current', 'Status diperbarui oleh HR.', '3171012503880002', '2026-09-14 14:50:00' FROM application WHERE cv_file = 'dummy/cv_061.pdf'
UNION ALL SELECT id_application, 'Accepted', 'Current', 'Status diperbarui oleh HR.', '3171012301900001', '2026-09-20 15:10:00' FROM application WHERE cv_file = 'dummy/cv_062.pdf'
UNION ALL SELECT id_application, 'Final Decision', 'Current', 'Status diperbarui oleh HR.', '3171019999000007', '2026-09-22 10:20:00' FROM application WHERE cv_file = 'dummy/cv_063.pdf'
UNION ALL SELECT id_application, 'Interview', 'Current', 'Status diperbarui oleh HR.', '3171019999000006', '2026-10-15 15:50:00' FROM application WHERE cv_file = 'dummy/cv_064.pdf'
UNION ALL SELECT id_application, 'Accepted', 'Current', 'Status diperbarui oleh HR.', '3171012503880002', '2026-09-28 08:45:00' FROM application WHERE cv_file = 'dummy/cv_065.pdf'
UNION ALL SELECT id_application, 'Interview', 'Current', 'Status diperbarui oleh HR.', '3171012503880002', '2026-10-18 11:30:00' FROM application WHERE cv_file = 'dummy/cv_066.pdf'
UNION ALL SELECT id_application, 'Document Screening', 'Current', 'Status diperbarui oleh HR.', '3171019999000006', '2026-10-20 10:00:00' FROM application WHERE cv_file = 'dummy/cv_067.pdf'
UNION ALL SELECT id_application, 'Interview Scheduling', 'Current', 'Status diperbarui oleh HR.', '3171012301900001', '2026-11-01 15:10:00' FROM application WHERE cv_file = 'dummy/cv_068.pdf'
UNION ALL SELECT id_application, 'Interview', 'Current', 'Status diperbarui oleh HR.', '3171019999000006', '2026-10-12 14:15:00' FROM application WHERE cv_file = 'dummy/cv_069.pdf'
UNION ALL SELECT id_application, 'Interview', 'Current', 'Status diperbarui oleh HR.', '3171012503880002', '2026-11-07 12:30:00' FROM application WHERE cv_file = 'dummy/cv_071.pdf'
UNION ALL SELECT id_application, 'HR Review', 'Current', 'Status diperbarui oleh HR.', '3171019999000007', '2026-11-12 12:40:00' FROM application WHERE cv_file = 'dummy/cv_072.pdf'
UNION ALL SELECT id_application, 'Interview Scheduling', 'Current', 'Status diperbarui oleh HR.', '3171012503880002', '2026-11-14 09:30:00' FROM application WHERE cv_file = 'dummy/cv_073.pdf'
UNION ALL SELECT id_application, 'Document Screening', 'Current', 'Status diperbarui oleh HR.', '3171012301900001', '2026-11-18 16:20:00' FROM application WHERE cv_file = 'dummy/cv_074.pdf'
UNION ALL SELECT id_application, 'Interview', 'Current', 'Status diperbarui oleh HR.', '3171019999000006', '2026-11-02 14:40:00' FROM application WHERE cv_file = 'dummy/cv_075.pdf'
UNION ALL SELECT id_application, 'Document Screening', 'Current', 'Status diperbarui oleh HR.', '3171012503880002', '2026-11-23 17:00:00' FROM application WHERE cv_file = 'dummy/cv_081.pdf';

-- 4. Talent pool
INSERT INTO talent_pool (nik, source_application, reason, status, added_by, added_at)
SELECT nik, id_application, 'Kandidat potensial dengan komunikasi baik, disimpan untuk ekspansi tim.', 'Available', '3171019999000007', '2025-02-03 16:45:00' FROM application WHERE cv_file = 'dummy/cv_001.pdf'
UNION ALL SELECT nik, id_application, 'Kandidat potensial dengan komunikasi baik, disimpan untuk ekspansi tim.', 'Considered', '3171019999000007', '2025-02-24 15:00:00' FROM application WHERE cv_file = 'dummy/cv_003.pdf'
UNION ALL SELECT nik, id_application, 'Skill teknis sesuai, tetapi kuota posisi sudah terisi. Diprioritaskan untuk bukaan berikutnya.', 'Considered', '3171019999000006', '2025-03-19 14:00:00' FROM application WHERE cv_file = 'dummy/cv_005.pdf'
UNION ALL SELECT nik, id_application, 'Skill teknis sesuai, tetapi kuota posisi sudah terisi. Diprioritaskan untuk bukaan berikutnya.', 'Available', '3171012301900001', '2025-05-29 14:50:00' FROM application WHERE cv_file = 'dummy/cv_012.pdf'
UNION ALL SELECT nik, id_application, 'Skill teknis sesuai, tetapi kuota posisi sudah terisi. Diprioritaskan untuk bukaan berikutnya.', 'Available', '3171012301900001', '2025-10-02 14:50:00' FROM application WHERE cv_file = 'dummy/cv_021.pdf'
UNION ALL SELECT nik, id_application, 'Skill teknis sesuai, tetapi kuota posisi sudah terisi. Diprioritaskan untuk bukaan berikutnya.', 'Available', '3171012301900001', '2025-12-06 14:10:00' FROM application WHERE cv_file = 'dummy/cv_026.pdf'
UNION ALL SELECT nik, id_application, 'Portofolio kuat, perlu sedikit pengalaman tambahan. Cocok untuk batch berikutnya.', 'Considered', '3171012503880002', '2025-12-25 14:40:00' FROM application WHERE cv_file = 'dummy/cv_029.pdf'
UNION ALL SELECT nik, id_application, 'Hasil interview baik, kalah tipis dengan kandidat lain. Disimpan untuk lowongan serupa.', 'Available', '3171012503880002', '2026-01-28 09:40:00' FROM application WHERE cv_file = 'dummy/cv_031.pdf'
UNION ALL SELECT nik, id_application, 'Kandidat potensial dengan komunikasi baik, disimpan untuk ekspansi tim.', 'Available', '3171019999000006', '2026-03-16 12:20:00' FROM application WHERE cv_file = 'dummy/cv_037.pdf'
UNION ALL SELECT nik, id_application, 'Kandidat potensial dengan komunikasi baik, disimpan untuk ekspansi tim.', 'Considered', '3171012301900001', '2026-04-19 08:40:00' FROM application WHERE cv_file = 'dummy/cv_042.pdf'
UNION ALL SELECT nik, id_application, 'Kandidat potensial dengan komunikasi baik, disimpan untuk ekspansi tim.', 'Available', '3171012503880002', '2026-05-12 14:30:00' FROM application WHERE cv_file = 'dummy/cv_043.pdf';

-- 5. Keluhan (Submitted / In Review = belum selesai)
INSERT INTO complaint (nik, subject, category, description, status, admin_response, responded_by, created_at, resolved_at) VALUES
('3601010000000016', 'Upload CV gagal terus', 'Website & Teknis', 'Setiap upload CV format PDF muncul pesan error. Sudah dicoba di dua browser.', 'Closed', 'Batas ukuran file upload sudah dinaikkan. Silakan upload ulang CV Anda.', '3171019999000007', '2025-01-25 18:00:00', '2025-01-28 18:00:00'),
('3601010000000016', 'Konfirmasi format upload berkas', 'Pendaftaran', 'Apakah berkas lamaran boleh diupload dalam format selain PDF?', 'Resolved', 'Berkas lamaran wajib dalam format PDF dengan ukuran maksimal 5 MB.', '3171012301900001', '2025-02-15 20:15:00', '2025-02-16 20:15:00'),
('3601010000000017', 'Link Google Meet interview tidak bisa dibuka', 'Interview Schedule', 'Link Google Meet di email undangan interview tidak bisa dibuka, muncul pesan meeting tidak ditemukan.', 'In Review', NULL, NULL, '2025-04-25 21:15:00', NULL),
('3601010000000008', 'LoA belum diterima setelah dinyatakan lolos', 'Letter of Acceptance', 'Saya dinyatakan lolos seleksi, tetapi belum menerima Letter of Acceptance.', 'Resolved', 'LoA sudah diterbitkan dan bisa diunduh dari dashboard pelamar.', '3171012301900001', '2025-04-27 15:45:00', '2025-04-28 15:45:00'),
('3601010000000009', 'Revisi tanggal mulai kerja di LoA', 'Letter of Acceptance', 'Tanggal mulai kerja di LoA berbeda dengan kesepakatan saat interview.', 'Resolved', 'LoA sudah direvisi dengan tanggal mulai kerja yang benar.', '3171019999000007', '2025-04-03 11:45:00', '2025-04-06 11:45:00'),
('3601010000000008', 'Meminta feedback penolakan', 'Proses Seleksi', 'Saya ingin tahu alasan penolakan agar bisa memperbaiki berkas saat melamar lagi.', 'Resolved', 'Feedback dari reviewer sudah kami kirim melalui email.', '3171012301900001', '2025-08-08 08:30:00', '2025-08-09 08:30:00'),
('3601010000000005', 'Email notifikasi masuk ke spam', 'Website & Teknis', 'Semua email notifikasi dari SIREKA masuk ke folder spam sehingga saya hampir melewatkan jadwal.', 'Resolved', 'Pengaturan email sudah diperbaiki agar tidak masuk spam.', '3171012503880002', '2025-07-04 11:30:00', '2025-07-06 11:30:00'),
('3601010000000016', 'Link Google Meet interview tidak bisa dibuka', 'Interview Schedule', 'Link Google Meet di email undangan interview tidak bisa dibuka, muncul pesan meeting tidak ditemukan.', 'Resolved', 'Link interview yang baru sudah dikirim ulang dan sudah kami uji.', '3171019999000007', '2025-09-07 18:45:00', '2025-09-09 18:45:00'),
('3601010000000010', 'Belum menerima jadwal interview', 'Interview Schedule', 'Status lamaran saya Interview Scheduling, tetapi sampai sekarang belum menerima jadwal interview.', 'Closed', 'Jadwal interview sudah dikirim melalui email dan dashboard pelamar.', '3171019999000006', '2025-09-11 14:30:00', '2025-09-14 14:30:00'),
('3601010000000011', 'Jadwal interview diubah mendadak', 'Interview Schedule', 'Jadwal interview dipindah satu jam sebelum mulai tanpa pemberitahuan sebelumnya.', 'Resolved', 'Mohon maaf atas perubahan mendadak. Jadwal pengganti sudah kami kirim.', '3171019999000007', '2025-11-29 17:15:00', '2025-11-30 17:15:00'),
('3601010000000007', 'Revisi tanggal mulai kerja di LoA', 'Letter of Acceptance', 'Tanggal mulai kerja di LoA berbeda dengan kesepakatan saat interview.', 'Resolved', 'LoA sudah direvisi dengan tanggal mulai kerja yang benar.', '3171012301900001', '2025-12-12 08:00:00', '2025-12-13 08:00:00'),
('3601010000000012', 'Berkas sertifikat tidak terbaca', 'Proses Seleksi', 'Reviewer meminta sertifikat ulang padahal berkas sudah saya upload. Mohon dicek.', 'Resolved', 'Berkas sertifikat sudah kami terima dan sudah diteruskan ke reviewer.', '3171012301900001', '2025-10-23 16:00:00', '2025-10-24 16:00:00'),
('3601010000000013', 'Pertanyaan status talent pool', 'Lainnya', 'Saya masuk talent pool. Apakah saya otomatis dipertimbangkan untuk lowongan berikutnya?', 'Resolved', 'Kandidat talent pool akan dihubungi lebih dulu saat ada lowongan yang sesuai.', '3171012301900001', '2025-11-14 08:15:00', '2025-11-15 08:15:00'),
('3601010000000018', 'Kapan proses seleksi selesai?', 'Proses Seleksi', 'Lamaran saya sudah lama di tahap HR Review. Kapan proses seleksi selesai?', 'Closed', 'Proses seleksi tahap HR Review selesai minggu ini.', '3171019999000007', '2026-01-16 14:00:00', '2026-01-18 14:00:00'),
('3601010000000007', 'Jadwal interview bentrok dengan jadwal kuliah', 'Interview Schedule', 'Jadwal interview saya bentrok dengan jadwal kuliah. Apakah jadwal interview bisa dipindah ke hari lain?', 'Closed', 'Jadwal interview sudah kami pindahkan. Silakan cek email untuk jadwal yang baru.', '3171019999000006', '2026-01-10 21:15:00', '2026-01-11 21:15:00'),
('3601010000000004', 'Tidak ada kabar hasil interview', 'Proses Seleksi', 'Interview sudah dua minggu lalu, tetapi belum ada pengumuman hasil seleksi.', 'Resolved', 'Hasil seleksi sudah diumumkan melalui email dan dashboard pelamar.', '3171012301900001', '2026-03-15 21:15:00', '2026-03-18 21:15:00'),
('3601010000000003', 'Tidak bisa reset password akun', 'Website & Teknis', 'Link reset password akun yang dikirim ke email selalu kedaluwarsa saat dibuka.', 'Closed', 'Masa berlaku link reset password sudah diperpanjang.', '3171019999000006', '2026-01-12 14:45:00', '2026-01-15 14:45:00'),
('3601010000000022', 'Meminta feedback penolakan', 'Proses Seleksi', 'Saya ingin tahu alasan penolakan agar bisa memperbaiki berkas saat melamar lagi.', 'In Review', NULL, NULL, '2026-05-11 21:00:00', NULL),
('3601010000000011', 'Konfirmasi format upload berkas', 'Pendaftaran', 'Apakah berkas lamaran boleh diupload dalam format selain PDF?', 'Resolved', 'Berkas lamaran wajib dalam format PDF dengan ukuran maksimal 5 MB.', '3171012503880002', '2026-04-19 10:00:00', '2026-04-22 10:00:00'),
('3601010000000010', 'Dokumen onboarding di LoA belum lengkap', 'Letter of Acceptance', 'Di LoA disebutkan ada lampiran kontrak kerja, tetapi lampirannya tidak ada.', 'Resolved', 'Lampiran kontrak kerja sudah ditambahkan pada LoA.', '3171019999000007', '2026-04-11 08:00:00', '2026-04-12 08:00:00'),
('3601010000000023', 'Email notifikasi masuk ke spam', 'Website & Teknis', 'Semua email notifikasi dari SIREKA masuk ke folder spam sehingga saya hampir melewatkan jadwal.', 'Closed', 'Pengaturan email sudah diperbaiki agar tidak masuk spam.', '3171019999000007', '2026-05-14 09:15:00', '2026-05-17 09:15:00'),
('3601010000000008', 'Revisi tanggal mulai kerja di LoA', 'Letter of Acceptance', 'Tanggal mulai kerja di LoA berbeda dengan kesepakatan saat interview.', 'Resolved', 'LoA sudah direvisi dengan tanggal mulai kerja yang benar.', '3171019999000006', '2026-06-25 17:30:00', '2026-06-28 17:30:00'),
('3601010000000024', 'Berkas sertifikat tidak terbaca', 'Proses Seleksi', 'Reviewer meminta sertifikat ulang padahal berkas sudah saya upload. Mohon dicek.', 'In Review', NULL, NULL, '2026-07-05 11:15:00', NULL),
('3601010000000024', 'Belum menerima jadwal interview', 'Interview Schedule', 'Status lamaran saya Interview Scheduling, tetapi sampai sekarang belum menerima jadwal interview.', 'Submitted', NULL, NULL, '2026-09-16 10:15:00', NULL),
('3601010000000022', 'Jadwal interview diubah mendadak', 'Interview Schedule', 'Jadwal interview dipindah satu jam sebelum mulai tanpa pemberitahuan sebelumnya.', 'Resolved', 'Mohon maaf atas perubahan mendadak. Jadwal pengganti sudah kami kirim.', '3171019999000007', '2026-08-05 18:15:00', '2026-08-07 18:15:00'),
('3601010000000013', 'Email notifikasi masuk ke spam', 'Website & Teknis', 'Semua email notifikasi dari SIREKA masuk ke folder spam sehingga saya hampir melewatkan jadwal.', 'In Review', NULL, NULL, '2026-07-07 10:45:00', NULL),
('3601010000000020', 'LoA belum diterima setelah dinyatakan lolos', 'Letter of Acceptance', 'Saya dinyatakan lolos seleksi, tetapi belum menerima Letter of Acceptance.', 'Resolved', 'LoA sudah diterbitkan dan bisa diunduh dari dashboard pelamar.', '3171019999000006', '2026-08-04 10:45:00', '2026-08-07 10:45:00'),
('3601010000000016', 'Jadwal interview diubah mendadak', 'Interview Schedule', 'Jadwal interview dipindah satu jam sebelum mulai tanpa pemberitahuan sebelumnya.', 'Resolved', 'Mohon maaf atas perubahan mendadak. Jadwal pengganti sudah kami kirim.', '3171012503880002', '2026-09-22 09:30:00', '2026-09-24 09:30:00'),
('3601010000000005', 'Konfirmasi format upload berkas', 'Pendaftaran', 'Apakah berkas lamaran boleh diupload dalam format selain PDF?', 'In Review', NULL, NULL, '2026-10-06 12:30:00', NULL),
('3601010000000014', 'Link Google Meet interview tidak bisa dibuka', 'Interview Schedule', 'Link Google Meet di email undangan interview tidak bisa dibuka, muncul pesan meeting tidak ditemukan.', 'In Review', NULL, NULL, '2026-11-29 11:15:00', NULL),
('3601010000000019', 'Tidak ada kabar hasil interview', 'Proses Seleksi', 'Interview sudah dua minggu lalu, tetapi belum ada pengumuman hasil seleksi.', 'Resolved', 'Hasil seleksi sudah diumumkan melalui email dan dashboard pelamar.', '3171012301900001', '2026-11-19 14:45:00', '2026-11-22 14:45:00'),
('3601010000000004', 'Akun terkunci setelah salah password', 'Website & Teknis', 'Akun saya terkunci setelah tiga kali salah memasukkan password.', 'Resolved', 'Akun sudah kami buka kembali. Silakan login ulang.', '3171019999000006', '2026-11-29 20:00:00', '2026-12-01 17:00:00'),
('3601010000000021', 'Tidak ada kabar hasil interview', 'Proses Seleksi', 'Interview sudah dua minggu lalu, tetapi belum ada pengumuman hasil seleksi.', 'Resolved', 'Hasil seleksi sudah diumumkan melalui email dan dashboard pelamar.', '3171012503880002', '2026-10-03 08:15:00', '2026-10-05 08:15:00'),
('3601010000000024', 'Konfirmasi format upload berkas', 'Pendaftaran', 'Apakah berkas lamaran boleh diupload dalam format selain PDF?', 'Resolved', 'Berkas lamaran wajib dalam format PDF dengan ukuran maksimal 5 MB.', '3171012503880002', '2026-10-05 21:30:00', '2026-10-06 21:30:00'),
('3601010000000016', 'Upload CV gagal terus', 'Website & Teknis', 'Setiap upload CV format PDF muncul pesan error. Sudah dicoba di dua browser.', 'Resolved', 'Batas ukuran file upload sudah dinaikkan. Silakan upload ulang CV Anda.', '3171019999000007', '2026-11-29 08:15:00', '2026-11-30 08:15:00');
