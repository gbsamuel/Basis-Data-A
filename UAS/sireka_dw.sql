-- phpMyAdmin SQL Dump
-- version 5.2.1
-- https://www.phpmyadmin.net/
--
-- Host: 127.0.0.1
-- Generation Time: Nov 28, 2026 at 07:22 PM
-- Server version: 10.4.32-MariaDB
-- PHP Version: 8.2.12

SET SQL_MODE = "NO_AUTO_VALUE_ON_ZERO";
START TRANSACTION;
SET time_zone = "+00:00";


/*!40101 SET @OLD_CHARACTER_SET_CLIENT=@@CHARACTER_SET_CLIENT */;
/*!40101 SET @OLD_CHARACTER_SET_RESULTS=@@CHARACTER_SET_RESULTS */;
/*!40101 SET @OLD_COLLATION_CONNECTION=@@COLLATION_CONNECTION */;
/*!40101 SET NAMES utf8mb4 */;

--
-- Database: `sireka_dw`
--

-- --------------------------------------------------------

--
-- Table structure for table `dim_complaint`
--

CREATE TABLE `dim_complaint` (
  `sk_complaint` int(11) NOT NULL,
  `id_complaint` int(11) NOT NULL,
  `nik_pelamar` char(16) DEFAULT NULL,
  `nama_pelamar` varchar(150) DEFAULT NULL,
  `kategori` varchar(50) DEFAULT NULL,
  `status_penyelesaian` varchar(20) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `dim_complaint`
--

INSERT INTO `dim_complaint` (`sk_complaint`, `id_complaint`, `nik_pelamar`, `nama_pelamar`, `kategori`, `status_penyelesaian`) VALUES
(1, 1, '3201012008980002', 'Siti Rahmawati', 'Interview Schedule', 'Solved'),
(2, 2, '3175030401970004', 'Rizky Fadillah', 'Pendaftaran', 'Solved');

-- --------------------------------------------------------

--
-- Table structure for table `dim_divisi`
--

CREATE TABLE `dim_divisi` (
  `sk_divisi` int(11) NOT NULL,
  `id_division` int(11) DEFAULT NULL,
  `nama_divisi` varchar(100) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `dim_divisi`
--

INSERT INTO `dim_divisi` (`sk_divisi`, `id_division`, `nama_divisi`) VALUES
(1, 3, 'Cloud Infrastructure & DevOps'),
(2, 4, 'Cybersecurity & Compliance'),
(3, 2, 'Data Science & AI'),
(4, 5, 'Product Management & UI/UX'),
(5, 6, 'Quality Assurance & Testing'),
(6, 1, 'Software Engineering'),
(7, 7, 'Tech Talent & People Operations'),
(8, NULL, 'Belum ditentukan');

-- --------------------------------------------------------

--
-- Table structure for table `dim_time`
--

CREATE TABLE `dim_time` (
  `sk_time` int(11) NOT NULL,
  `tanggal` date NOT NULL,
  `kuartal` varchar(2) NOT NULL,
  `tahun` int(11) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `dim_time`
--

INSERT INTO `dim_time` (`sk_time`, `tanggal`, `kuartal`, `tahun`) VALUES
(20260904, '2026-09-04', 'Q3', 2026),
(20260906, '2026-09-06', 'Q3', 2026);

--
-- Indexes for dumped tables
--

--
-- Indexes for table `dim_complaint`
--
ALTER TABLE `dim_complaint`
  ADD PRIMARY KEY (`sk_complaint`);

--
-- Indexes for table `dim_divisi`
--
ALTER TABLE `dim_divisi`
  ADD PRIMARY KEY (`sk_divisi`);

--
-- Indexes for table `dim_time`
--
ALTER TABLE `dim_time`
  ADD PRIMARY KEY (`sk_time`);
COMMIT;

/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
