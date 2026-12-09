DROP DATABASE IF EXISTS `dw2_talent_pool`;
CREATE DATABASE `dw2_talent_pool` CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci;
USE `dw2_talent_pool`;

CREATE TABLE `DIM_TIME` (
    `sk_time`  INT AUTO_INCREMENT PRIMARY KEY,
    `tanggal`  DATE NOT NULL,
    `kuartal`  CHAR(2) NOT NULL,
    `tahun`    SMALLINT NOT NULL,
    CONSTRAINT `uq_dimtime_tanggal` UNIQUE (`tanggal`)
) ENGINE=InnoDB;

CREATE TABLE `DIM_PELAMAR` (
    `sk_pelamar`     INT AUTO_INCREMENT PRIMARY KEY,
    `nik`            CHAR(16) NOT NULL,
    `nama`           VARCHAR(150) NOT NULL,
    `skill_dimiliki` TEXT,
    CONSTRAINT `uq_dimpelamar_nik` UNIQUE (`nik`)
) ENGINE=InnoDB;

CREATE TABLE `DIM_JOB` (
    `sk_job`      INT AUTO_INCREMENT PRIMARY KEY,
    `id_job`      INT NOT NULL,
    `nama_job`    VARCHAR(150) NOT NULL,
    `nama_divisi` VARCHAR(100) NOT NULL,
    `skill`       TEXT,
    CONSTRAINT `uq_dimjob_idjob` UNIQUE (`id_job`)
) ENGINE=InnoDB;

CREATE TABLE `FACT_TALENT_POOL` (
    `sk_time`            INT NOT NULL,
    `sk_pelamar`         INT NOT NULL,
    `sk_job`             INT NOT NULL,
    `jumlah_skill_cocok` INT NOT NULL DEFAULT 0,
    `persen_kecocokan`   DECIMAL(5,2) NOT NULL DEFAULT 0.00,
    PRIMARY KEY (`sk_pelamar`, `sk_job`),
    CONSTRAINT `fk_fact_time`    FOREIGN KEY (`sk_time`)    REFERENCES `DIM_TIME` (`sk_time`),
    CONSTRAINT `fk_fact_pelamar` FOREIGN KEY (`sk_pelamar`) REFERENCES `DIM_PELAMAR` (`sk_pelamar`),
    CONSTRAINT `fk_fact_job`     FOREIGN KEY (`sk_job`)     REFERENCES `DIM_JOB` (`sk_job`)
) ENGINE=InnoDB;