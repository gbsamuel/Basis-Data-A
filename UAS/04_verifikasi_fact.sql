-- =====================================================================
-- Verifikasi tabel fakta Data Warehouse SIREKA
-- Jalankan di sireka_dw (V1-V7). V8 dijalankan di sireka_db.
-- =====================================================================
USE `sireka_dw`;

-- V1: jumlah baris setiap tabel fakta
SELECT 'FACT_LAMARAN' AS tabel, COUNT(*) AS jumlah FROM FACT_LAMARAN
UNION ALL SELECT 'FACT_TALENT_POOL', COUNT(*) FROM FACT_TALENT_POOL
UNION ALL SELECT 'FACT_COMPLAINT',   COUNT(*) FROM FACT_COMPLAINT;

-- V2: total lamaran dan diterima di DW harus sama dengan sireka_db
--     (COUNT(*) application dan COUNT(*) application WHERE current_status = 'Accepted')
SELECT SUM(jumlah_lamaran) AS total_lamaran_dw, SUM(jumlah_diterima) AS total_diterima_dw FROM FACT_LAMARAN;

-- V3: setiap complaint harus tepat satu status (hasil harus 0 baris)
SELECT * FROM FACT_COMPLAINT WHERE total_solved + total_not_solved <> 1;

-- V4: persen kecocokan harus 0-100 (hasil harus 0 baris)
SELECT * FROM FACT_TALENT_POOL WHERE persen_kecocokan < 0 OR persen_kecocokan > 100;

-- V5: Kubus DW 1 - X = tipe program, Y = kuartal, Z = divisi
SELECT t.tahun, t.kuartal, d.nama_divisi, j.tipe_program,
       SUM(f.jumlah_lamaran) AS jumlah_lamaran,
       SUM(f.jumlah_diterima) AS jumlah_diterima
FROM FACT_LAMARAN f
JOIN DIM_TIME   t ON t.sk_time   = f.sk_time
JOIN DIM_JOB    j ON j.sk_job    = f.sk_job
JOIN DIM_DIVISI d ON d.sk_divisi = f.sk_divisi
GROUP BY t.tahun, t.kuartal, d.nama_divisi, j.tipe_program WITH ROLLUP;

-- V6: Kubus DW 2 - X = lowongan, Y = kandidat, Z = kuartal (+ lowongan paling cocok)
SELECT t.kuartal, p.nama AS kandidat, j.nama_divisi, j.nama_job,
       f.jumlah_skill_cocok, f.persen_kecocokan
FROM FACT_TALENT_POOL f
JOIN DIM_TIME    t ON t.sk_time    = f.sk_time
JOIN DIM_PELAMAR p ON p.sk_pelamar = f.sk_pelamar
JOIN DIM_JOB     j ON j.sk_job     = f.sk_job
ORDER BY t.kuartal, p.nama, f.persen_kecocokan DESC;

-- V7: Kubus DW 3 - X = kategori, Y = kuartal, Z = divisi
SELECT t.tahun, t.kuartal, d.nama_divisi, c.kategori,
       SUM(f.total_solved)     AS solved,
       SUM(f.total_not_solved) AS not_solved
FROM FACT_COMPLAINT f
JOIN DIM_TIME      t ON t.sk_time      = f.sk_time
JOIN DIM_DIVISI    d ON d.sk_divisi    = f.sk_divisi
JOIN DIM_COMPLAINT c ON c.sk_complaint = f.sk_complaint
GROUP BY t.tahun, t.kuartal, d.nama_divisi, c.kategori WITH ROLLUP;

-- V8 (jalankan di sireka_db): angka pembanding dari sumber
-- SELECT COUNT(*) AS total_application FROM application;
-- SELECT COUNT(*) AS total_complaint FROM complaint;
-- SELECT COUNT(*) AS pasangan_kandidat_lowongan
-- FROM talent_pool tp CROSS JOIN job j
-- WHERE j.status = 'Open'
--   AND EXISTS (SELECT 1 FROM job_skill js WHERE js.id_job = j.id_job AND js.is_required = 1);
