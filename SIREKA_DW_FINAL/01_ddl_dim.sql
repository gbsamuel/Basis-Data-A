-- =====================================================================
-- DDL database sireka_dw + 5 tabel dimensi (fact constellation)
-- Urutan: 01_ddl_dim.sql -> 02_ddl_fact.sql -> SIREKA_DW_Main.kjb
-- Setiap dimensi hanya ada SATU tabel dan dipakai bersama oleh fakta:
--   DIM_TIME      -> FACT_LAMARAN, FACT_TALENT_POOL, FACT_COMPLAINT
--   DIM_JOB       -> FACT_LAMARAN, FACT_TALENT_POOL
--   DIM_DIVISI    -> FACT_LAMARAN, FACT_COMPLAINT
--   DIM_PELAMAR   -> FACT_TALENT_POOL
--   DIM_COMPLAINT -> FACT_COMPLAINT
-- =====================================================================
DROP DATABASE IF EXISTS `sireka_dw`;
CREATE DATABASE `sireka_dw` CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci;
USE `sireka_dw`;

CREATE TABLE `DIM_TIME` (
    `sk_time` INT AUTO_INCREMENT PRIMARY KEY,
    `tanggal` DATE NOT NULL,
    `kuartal` CHAR(2) NOT NULL,
    `tahun`   SMALLINT NOT NULL,
    CONSTRAINT `uq_dim_time_tanggal` UNIQUE (`tanggal`)
) ENGINE=InnoDB;

CREATE TABLE `DIM_DIVISI` (
    `sk_divisi`   INT AUTO_INCREMENT PRIMARY KEY,
    `id_division` INT NULL,               -- NULL untuk baris "Belum ditentukan"
    `nama_divisi` VARCHAR(100) NOT NULL,
    CONSTRAINT `uq_dim_divisi_nama` UNIQUE (`nama_divisi`)
) ENGINE=InnoDB;

CREATE TABLE `DIM_JOB` (
    `sk_job`       INT AUTO_INCREMENT PRIMARY KEY,
    `id_job`       INT NOT NULL,
    `nama_job`     VARCHAR(150) NOT NULL,
    `tipe_program` VARCHAR(30) NOT NULL,  -- dipakai DW 1
    `nama_divisi`  VARCHAR(100) NOT NULL, -- dipakai DW 2
    `skill`        TEXT NULL,             -- dipakai DW 2 (skill wajib lowongan)
    CONSTRAINT `uq_dim_job_idjob` UNIQUE (`id_job`)
) ENGINE=InnoDB;

CREATE TABLE `DIM_PELAMAR` (
    `sk_pelamar`     INT AUTO_INCREMENT PRIMARY KEY,
    `nik`            CHAR(16) NOT NULL,
    `nama`           VARCHAR(150) NOT NULL,
    `skill_dimiliki` TEXT NULL,
    CONSTRAINT `uq_dim_pelamar_nik` UNIQUE (`nik`)
) ENGINE=InnoDB;

CREATE TABLE `DIM_COMPLAINT` (
    `sk_complaint`        INT AUTO_INCREMENT PRIMARY KEY,
    `id_complaint`        INT NOT NULL,
    `nik_pelamar`         CHAR(16) NULL,
    `nama_pelamar`        VARCHAR(150) NULL,
    `kategori`            VARCHAR(50) NULL,
    `status_penyelesaian` VARCHAR(20) NOT NULL, -- Solved / Not Solved
    CONSTRAINT `uq_dim_complaint_id` UNIQUE (`id_complaint`)
) ENGINE=InnoDB;
