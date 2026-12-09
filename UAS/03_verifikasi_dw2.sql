-- Jalankan pada koneksi dw2_talent_pool, kecuali V5 (jalankan pada sireka_db)

-- V1: jumlah baris. Harus: 2, 2, 12, 24
SELECT 'DIM_TIME' AS tabel, COUNT(*) AS jumlah FROM DIM_TIME
UNION ALL SELECT 'DIM_PELAMAR', COUNT(*) FROM DIM_PELAMAR
UNION ALL SELECT 'DIM_JOB', COUNT(*) FROM DIM_JOB
UNION ALL SELECT 'FACT_TALENT_POOL', COUNT(*) FROM FACT_TALENT_POOL;

-- V2: rentang nilai. Harus: 0 baris
SELECT f.sk_pelamar, f.sk_job, f.jumlah_skill_cocok, f.persen_kecocokan
FROM FACT_TALENT_POOL f
WHERE f.persen_kecocokan < 0 OR f.persen_kecocokan > 100;

-- V3: cube. X = lowongan (kolom), Y = kandidat (baris), Z = kuartal
SELECT p.nama AS kandidat, t.kuartal,
  MAX(CASE WHEN j.id_job = 1 THEN f.persen_kecocokan END) AS `Data Analyst`,
  MAX(CASE WHEN j.id_job = 2 THEN f.persen_kecocokan END) AS `Senior Backend Engineer`,
  MAX(CASE WHEN j.id_job = 3 THEN f.persen_kecocokan END) AS `Cloud DevOps Specialist`,
  MAX(CASE WHEN j.id_job = 4 THEN f.persen_kecocokan END) AS `Cyber Security Analyst`,
  MAX(CASE WHEN j.id_job = 5 THEN f.persen_kecocokan END) AS `UI/UX Product Designer`,
  MAX(CASE WHEN j.id_job = 6 THEN f.persen_kecocokan END) AS `Internship Data Science & AI`,
  MAX(CASE WHEN j.id_job = 7 THEN f.persen_kecocokan END) AS `Internship Web Developer`,
  MAX(CASE WHEN j.id_job = 8 THEN f.persen_kecocokan END) AS `QA Automation Engineer`,
  MAX(CASE WHEN j.id_job = 9 THEN f.persen_kecocokan END) AS `Management Trainee - IT Leadership`,
  MAX(CASE WHEN j.id_job = 10 THEN f.persen_kecocokan END) AS `Mobile Application Developer`,
  MAX(CASE WHEN j.id_job = 11 THEN f.persen_kecocokan END) AS `AI & Machine Learning Specialist`,
  MAX(CASE WHEN j.id_job = 13 THEN f.persen_kecocokan END) AS `PKL IT Support & Jaringan`
FROM FACT_TALENT_POOL f
JOIN DIM_PELAMAR p ON p.sk_pelamar = f.sk_pelamar
JOIN DIM_JOB j     ON j.sk_job     = f.sk_job
JOIN DIM_TIME t    ON t.sk_time    = f.sk_time
GROUP BY p.nama, t.kuartal
ORDER BY p.nama, t.kuartal;

-- V4: lowongan paling cocok per kandidat (MySQL 8.0+)
-- Harus: Andi Pratama - UI/UX Product Designer 50.00; Nadia Safitri - UI/UX Product Designer 100.00
WITH ranked AS (
    SELECT p.nama, j.nama_job, f.persen_kecocokan,
           ROW_NUMBER() OVER (PARTITION BY p.sk_pelamar ORDER BY f.persen_kecocokan DESC) AS peringkat
    FROM FACT_TALENT_POOL f
    JOIN DIM_PELAMAR p ON p.sk_pelamar = f.sk_pelamar
    JOIN DIM_JOB j     ON j.sk_job     = f.sk_job
)
SELECT nama, nama_job AS lowongan_paling_cocok, persen_kecocokan
FROM ranked
WHERE peringkat = 1;

-- V5: hitung ulang langsung dari sumber (jalankan pada sireka_db). Hasil harus sama dengan FACT_TALENT_POOL
SELECT tp.nik, j.id_job,
       COALESCE(c.n, 0)                             AS jumlah_skill_cocok,
       ROUND(COALESCE(c.n, 0) * 100.0 / r.total, 2) AS persen_kecocokan
FROM talent_pool tp
CROSS JOIN job j
JOIN (SELECT id_job, COUNT(*) total FROM job_skill WHERE is_required = 1 GROUP BY id_job) r
     ON r.id_job = j.id_job
LEFT JOIN (SELECT us.nik, js.id_job, COUNT(*) n
           FROM user_skill us
           JOIN job_skill js ON js.id_skill = us.id_skill AND js.is_required = 1
           GROUP BY us.nik, js.id_job) c
     ON c.nik = tp.nik AND c.id_job = j.id_job
WHERE j.status = 'Open'
ORDER BY tp.nik, j.id_job;