-- =====================================================================
-- DDL tabel fakta Data Warehouse SIREKA (database: sireka_dw)
-- Jalankan SETELAH semua tabel dimensi dibuat:
--   DIM_TIME, DIM_JOB, DIM_DIVISI, DIM_PELAMAR, DIM_COMPLAINT
-- =====================================================================
USE `sireka_dw`;

DROP TABLE IF EXISTS `FACT_LAMARAN`;
DROP TABLE IF EXISTS `FACT_TALENT_POOL`;
DROP TABLE IF EXISTS `FACT_COMPLAINT`;

-- ---------------------------------------------------------------------
-- DW 1 - FACT_LAMARAN
-- Grain : jumlah lamaran per tanggal melamar per lowongan
-- Kubus : X = tipe program (DIM_JOB), Y = kuartal (DIM_TIME), Z = divisi (DIM_DIVISI)
-- ---------------------------------------------------------------------
CREATE TABLE `FACT_LAMARAN` (
    `sk_time`        INT NOT NULL,
    `sk_job`         INT NOT NULL,
    `sk_divisi`      INT NOT NULL,
    `jumlah_lamaran` INT NOT NULL DEFAULT 0,
    `jumlah_diterima` INT NOT NULL DEFAULT 0,   -- lamaran berstatus Accepted
    PRIMARY KEY (`sk_time`, `sk_job`),
    CONSTRAINT `fk_lamaran_time`   FOREIGN KEY (`sk_time`)   REFERENCES `DIM_TIME`   (`sk_time`),
    CONSTRAINT `fk_lamaran_job`    FOREIGN KEY (`sk_job`)    REFERENCES `DIM_JOB`    (`sk_job`),
    CONSTRAINT `fk_lamaran_divisi` FOREIGN KEY (`sk_divisi`) REFERENCES `DIM_DIVISI` (`sk_divisi`)
) ENGINE=InnoDB;

-- ---------------------------------------------------------------------
-- DW 2 - FACT_TALENT_POOL
-- Grain : 1 kandidat Talent Pool x 1 lowongan Open
-- Kubus : X = lowongan (DIM_JOB), Y = kandidat (DIM_PELAMAR), Z = kuartal (DIM_TIME)
-- ---------------------------------------------------------------------
CREATE TABLE `FACT_TALENT_POOL` (
    `sk_pelamar`         INT NOT NULL,
    `sk_job`             INT NOT NULL,
    `sk_time`            INT NOT NULL,
    `jumlah_skill_cocok` INT NOT NULL DEFAULT 0,
    `persen_kecocokan`   DECIMAL(5,2) NOT NULL DEFAULT 0.00,
    PRIMARY KEY (`sk_pelamar`, `sk_job`),
    CONSTRAINT `fk_tp_pelamar` FOREIGN KEY (`sk_pelamar`) REFERENCES `DIM_PELAMAR` (`sk_pelamar`),
    CONSTRAINT `fk_tp_job`     FOREIGN KEY (`sk_job`)     REFERENCES `DIM_JOB`     (`sk_job`),
    CONSTRAINT `fk_tp_time`    FOREIGN KEY (`sk_time`)    REFERENCES `DIM_TIME`    (`sk_time`)
) ENGINE=InnoDB;

-- ---------------------------------------------------------------------
-- DW 3 - FACT_COMPLAINT
-- Grain : 1 baris = 1 complaint
-- Kubus : X = kategori (DIM_COMPLAINT), Y = kuartal (DIM_TIME), Z = divisi (DIM_DIVISI)
-- ---------------------------------------------------------------------
CREATE TABLE `FACT_COMPLAINT` (
    `sk_complaint`     INT NOT NULL,
    `sk_time`          INT NOT NULL,
    `sk_divisi`        INT NOT NULL,
    `total_solved`     TINYINT NOT NULL DEFAULT 0,
    `total_not_solved` TINYINT NOT NULL DEFAULT 0,
    PRIMARY KEY (`sk_complaint`),
    CONSTRAINT `fk_complaint_dim`    FOREIGN KEY (`sk_complaint`) REFERENCES `DIM_COMPLAINT` (`sk_complaint`),
    CONSTRAINT `fk_complaint_time`   FOREIGN KEY (`sk_time`)      REFERENCES `DIM_TIME`      (`sk_time`),
    CONSTRAINT `fk_complaint_divisi` FOREIGN KEY (`sk_divisi`)    REFERENCES `DIM_DIVISI`    (`sk_divisi`)
) ENGINE=InnoDB;
