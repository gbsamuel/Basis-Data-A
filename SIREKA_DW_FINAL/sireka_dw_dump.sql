-- MariaDB dump 10.19  Distrib 10.4.32-MariaDB, for Win64 (AMD64)
--
-- Host: localhost    Database: sireka_dw
-- ------------------------------------------------------
-- Server version	10.4.32-MariaDB

/*!40101 SET @OLD_CHARACTER_SET_CLIENT=@@CHARACTER_SET_CLIENT */;
/*!40101 SET @OLD_CHARACTER_SET_RESULTS=@@CHARACTER_SET_RESULTS */;
/*!40101 SET @OLD_COLLATION_CONNECTION=@@COLLATION_CONNECTION */;
/*!40101 SET NAMES utf8mb4 */;
/*!40103 SET @OLD_TIME_ZONE=@@TIME_ZONE */;
/*!40103 SET TIME_ZONE='+00:00' */;
/*!40014 SET @OLD_UNIQUE_CHECKS=@@UNIQUE_CHECKS, UNIQUE_CHECKS=0 */;
/*!40014 SET @OLD_FOREIGN_KEY_CHECKS=@@FOREIGN_KEY_CHECKS, FOREIGN_KEY_CHECKS=0 */;
/*!40101 SET @OLD_SQL_MODE=@@SQL_MODE, SQL_MODE='NO_AUTO_VALUE_ON_ZERO' */;
/*!40111 SET @OLD_SQL_NOTES=@@SQL_NOTES, SQL_NOTES=0 */;

--
-- Table structure for table `dim_complaint`
--

DROP TABLE IF EXISTS `dim_complaint`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `dim_complaint` (
  `sk_complaint` int(11) NOT NULL AUTO_INCREMENT,
  `id_complaint` int(11) NOT NULL,
  `nik_pelamar` char(16) DEFAULT NULL,
  `nama_pelamar` varchar(150) DEFAULT NULL,
  `kategori` varchar(50) DEFAULT NULL,
  `status_penyelesaian` varchar(20) NOT NULL,
  PRIMARY KEY (`sk_complaint`),
  UNIQUE KEY `uq_dim_complaint_id` (`id_complaint`)
) ENGINE=InnoDB AUTO_INCREMENT=68 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `dim_complaint`
--

LOCK TABLES `dim_complaint` WRITE;
/*!40000 ALTER TABLE `dim_complaint` DISABLE KEYS */;
INSERT INTO `dim_complaint` VALUES (31,1,'3201012008980002','Siti Rahmawati','Interview Schedule','Solved'),(32,2,'3175030401970004','Rizky Fadillah','Pendaftaran','Solved'),(33,3,'3601010000000016','Vania Larasati','Website & Teknis','Solved'),(34,4,'3601010000000016','Vania Larasati','Pendaftaran','Solved'),(35,5,'3601010000000017','Rangga Saputra','Interview Schedule','Not Solved'),(36,6,'3601010000000008','Melati Kusuma','Letter of Acceptance','Solved'),(37,7,'3601010000000009','Bagas Saputra','Letter of Acceptance','Solved'),(38,8,'3601010000000008','Melati Kusuma','Proses Seleksi','Solved'),(39,9,'3601010000000005','Fajar Nugroho','Website & Teknis','Solved'),(40,10,'3601010000000016','Vania Larasati','Interview Schedule','Solved'),(41,11,'3601010000000010','Sarah Amelia','Interview Schedule','Solved'),(42,12,'3601010000000011','Hendra Wijaya','Interview Schedule','Solved'),(43,13,'3601010000000007','Arif Hidayat','Letter of Acceptance','Solved'),(44,14,'3601010000000012','Laila Fitriani','Proses Seleksi','Solved'),(45,15,'3601010000000013','Galih Ramadhan','Lainnya','Solved'),(46,16,'3601010000000018','Citra Maharani','Proses Seleksi','Solved'),(47,17,'3601010000000007','Arif Hidayat','Interview Schedule','Solved'),(48,18,'3601010000000004','Putri Ayu Lestari','Proses Seleksi','Solved'),(49,19,'3601010000000003','Dimas Aditya','Website & Teknis','Solved'),(50,20,'3601010000000022','Farhan Maulana','Proses Seleksi','Not Solved'),(51,21,'3601010000000011','Hendra Wijaya','Pendaftaran','Solved'),(52,22,'3601010000000010','Sarah Amelia','Letter of Acceptance','Solved'),(53,23,'3601010000000023','Gita Savitri','Website & Teknis','Solved'),(54,24,'3601010000000008','Melati Kusuma','Letter of Acceptance','Solved'),(55,25,'3601010000000024','Hafiz Ramadhan','Proses Seleksi','Not Solved'),(56,26,'3601010000000024','Hafiz Ramadhan','Interview Schedule','Not Solved'),(57,27,'3601010000000022','Farhan Maulana','Interview Schedule','Solved'),(58,28,'3601010000000013','Galih Ramadhan','Website & Teknis','Not Solved'),(59,29,'3601010000000020','Dewi Anggraini','Letter of Acceptance','Solved'),(60,30,'3601010000000016','Vania Larasati','Interview Schedule','Solved'),(61,31,'3601010000000005','Fajar Nugroho','Pendaftaran','Not Solved'),(62,32,'3601010000000014','Nabila Khairunnisa','Interview Schedule','Not Solved'),(63,33,'3601010000000019','Bima Aryasatya','Proses Seleksi','Solved'),(64,34,'3601010000000004','Putri Ayu Lestari','Website & Teknis','Solved'),(65,35,'3601010000000021','Eko Prasetyo','Proses Seleksi','Solved'),(66,36,'3601010000000024','Hafiz Ramadhan','Pendaftaran','Solved'),(67,37,'3601010000000016','Vania Larasati','Website & Teknis','Solved');
/*!40000 ALTER TABLE `dim_complaint` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `dim_divisi`
--

DROP TABLE IF EXISTS `dim_divisi`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `dim_divisi` (
  `sk_divisi` int(11) NOT NULL AUTO_INCREMENT,
  `id_division` int(11) DEFAULT NULL,
  `nama_divisi` varchar(100) NOT NULL,
  PRIMARY KEY (`sk_divisi`),
  UNIQUE KEY `uq_dim_divisi_nama` (`nama_divisi`)
) ENGINE=InnoDB AUTO_INCREMENT=25 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `dim_divisi`
--

LOCK TABLES `dim_divisi` WRITE;
/*!40000 ALTER TABLE `dim_divisi` DISABLE KEYS */;
INSERT INTO `dim_divisi` VALUES (17,NULL,'Belum ditentukan'),(18,1,'Software Engineering'),(19,2,'Data Science & AI'),(20,3,'Cloud Infrastructure & DevOps'),(21,4,'Cybersecurity & Compliance'),(22,5,'Product Management & UI/UX'),(23,6,'Quality Assurance & Testing'),(24,7,'Tech Talent & People Operations');
/*!40000 ALTER TABLE `dim_divisi` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `dim_job`
--

DROP TABLE IF EXISTS `dim_job`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `dim_job` (
  `sk_job` int(11) NOT NULL AUTO_INCREMENT,
  `id_job` int(11) NOT NULL,
  `nama_job` varchar(150) NOT NULL,
  `tipe_program` varchar(30) NOT NULL,
  `nama_divisi` varchar(100) NOT NULL,
  `skill` text DEFAULT NULL,
  PRIMARY KEY (`sk_job`),
  UNIQUE KEY `uq_dim_job_idjob` (`id_job`)
) ENGINE=InnoDB AUTO_INCREMENT=42 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `dim_job`
--

LOCK TABLES `dim_job` WRITE;
/*!40000 ALTER TABLE `dim_job` DISABLE KEYS */;
INSERT INTO `dim_job` VALUES (27,1,'Data Analyst','Kerja','Data Science & AI','Data Analysis & Tableau, Excel & Analytics, Machine Learning & PyTorch, Python, SQL'),(28,2,'Senior Backend Engineer','Kerja','Software Engineering','JavaScript & TypeScript, MySQL & PostgreSQL, PHP & Laravel, SQL'),(29,3,'Cloud DevOps Specialist','Kerja','Cloud Infrastructure & DevOps','AWS / GCP Cloud Architecture, Docker & Kubernetes, Git & Version Control, Linux System Administration'),(30,4,'Cyber Security Analyst','Kerja','Cybersecurity & Compliance','Cybersecurity & Ethical Hacking, Linux System Administration, SQL'),(31,5,'UI/UX Product Designer','Kerja','Product Management & UI/UX','Public Speaking & Tech Pitch, UI/UX Design & Figma'),(32,6,'Internship Data Science & AI','Magang','Data Science & AI','Machine Learning & PyTorch, Python, SQL'),(33,7,'Internship Web Developer','Magang','Software Engineering','JavaScript & TypeScript, MySQL & PostgreSQL, PHP & Laravel'),(34,8,'QA Automation Engineer','Kerja','Quality Assurance & Testing','Automated Testing (Selenium/Cypress), JavaScript & TypeScript, SQL'),(35,9,'Management Trainee - IT Leadership','Management Trainee','Software Engineering','Leadership & Agile/Scrum, Python, SQL'),(36,10,'Mobile Application Developer','Kerja','Software Engineering','Git & Version Control, JavaScript & TypeScript, React & Next.js'),(37,11,'AI & Machine Learning Specialist','Kerja','Data Science & AI','Machine Learning & PyTorch, Python, SQL'),(38,12,'IT Support & System Administrator','Kerja','Cloud Infrastructure & DevOps','Git & Version Control, Linux System Administration'),(39,13,'PKL IT Support & Jaringan','PKL','Cloud Infrastructure & DevOps','Linux System Administration'),(40,14,'Talent Acquisition Specialist','Kerja','Tech Talent & People Operations','Excel & Analytics, Leadership & Agile/Scrum, Public Speaking & Tech Pitch'),(41,15,'Internship People Analytics','Magang','Tech Talent & People Operations','Data Analysis & Tableau, Excel & Analytics, SQL');
/*!40000 ALTER TABLE `dim_job` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `dim_pelamar`
--

DROP TABLE IF EXISTS `dim_pelamar`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `dim_pelamar` (
  `sk_pelamar` int(11) NOT NULL AUTO_INCREMENT,
  `nik` char(16) NOT NULL,
  `nama` varchar(150) NOT NULL,
  `skill_dimiliki` text DEFAULT NULL,
  PRIMARY KEY (`sk_pelamar`),
  UNIQUE KEY `uq_dim_pelamar_nik` (`nik`)
) ENGINE=InnoDB AUTO_INCREMENT=26 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `dim_pelamar`
--

LOCK TABLES `dim_pelamar` WRITE;
/*!40000 ALTER TABLE `dim_pelamar` DISABLE KEYS */;
INSERT INTO `dim_pelamar` VALUES (13,'3174021102000003','Andi Pratama','Git & Version Control, Leadership & Agile/Scrum, Public Speaking & Tech Pitch'),(14,'3601010000000009','Bagas Saputra','Git & Version Control, JavaScript & TypeScript, React & Next.js, UI/UX Design & Figma'),(15,'3601010000000018','Citra Maharani','Data Analysis & Tableau, Excel & Analytics, Machine Learning & PyTorch, Python, SQL'),(16,'3601010000000021','Eko Prasetyo','Git & Version Control, JavaScript & TypeScript, UI/UX Design & Figma'),(17,'3601010000000022','Farhan Maulana','Git & Version Control, Linux System Administration'),(18,'3601010000000023','Gita Savitri','Excel & Analytics, Leadership & Agile/Scrum, Public Speaking & Tech Pitch'),(19,'3601010000000011','Hendra Wijaya','AWS / GCP Cloud Architecture, Docker & Kubernetes, Linux System Administration'),(20,'3275010904990008','Nadia Safitri','Public Speaking & Tech Pitch, UI/UX Design & Figma'),(21,'3601010000000004','Putri Ayu Lestari','Data Analysis & Tableau, Machine Learning & PyTorch, Python, SQL'),(22,'3601010000000017','Rangga Saputra','Git & Version Control, JavaScript & TypeScript, MySQL & PostgreSQL, PHP & Laravel, SQL'),(23,'3601010000000001','Rina Marlina','Data Analysis & Tableau, Excel & Analytics, Machine Learning & PyTorch, SQL'),(24,'3601010000000015','Teguh Santoso','Automated Testing (Selenium/Cypress), Git & Version Control, SQL'),(25,'3601010000000016','Vania Larasati','Public Speaking & Tech Pitch, React & Next.js, UI/UX Design & Figma');
/*!40000 ALTER TABLE `dim_pelamar` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `dim_time`
--

DROP TABLE IF EXISTS `dim_time`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `dim_time` (
  `sk_time` int(11) NOT NULL AUTO_INCREMENT,
  `tanggal` date NOT NULL,
  `kuartal` char(2) NOT NULL,
  `tahun` smallint(6) NOT NULL,
  PRIMARY KEY (`sk_time`),
  UNIQUE KEY `uq_dim_time_tanggal` (`tanggal`)
) ENGINE=InnoDB AUTO_INCREMENT=223 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `dim_time`
--

LOCK TABLES `dim_time` WRITE;
/*!40000 ALTER TABLE `dim_time` DISABLE KEYS */;
INSERT INTO `dim_time` VALUES (96,'2025-01-19','Q1',2025),(97,'2025-01-25','Q1',2025),(98,'2025-02-01','Q1',2025),(99,'2025-02-03','Q1',2025),(100,'2025-02-08','Q1',2025),(101,'2025-02-15','Q1',2025),(102,'2025-02-16','Q1',2025),(103,'2025-02-24','Q1',2025),(104,'2025-03-04','Q1',2025),(105,'2025-03-19','Q1',2025),(106,'2025-03-22','Q1',2025),(107,'2025-04-03','Q2',2025),(108,'2025-04-05','Q2',2025),(109,'2025-04-06','Q2',2025),(110,'2025-04-19','Q2',2025),(111,'2025-04-22','Q2',2025),(112,'2025-04-25','Q2',2025),(113,'2025-04-27','Q2',2025),(114,'2025-05-07','Q2',2025),(115,'2025-05-09','Q2',2025),(116,'2025-05-29','Q2',2025),(117,'2025-06-15','Q2',2025),(118,'2025-07-04','Q3',2025),(119,'2025-07-09','Q3',2025),(120,'2025-07-16','Q3',2025),(121,'2025-07-17','Q3',2025),(122,'2025-08-01','Q3',2025),(123,'2025-08-08','Q3',2025),(124,'2025-08-19','Q3',2025),(125,'2025-08-24','Q3',2025),(126,'2025-09-07','Q3',2025),(127,'2025-09-11','Q3',2025),(128,'2025-09-13','Q3',2025),(129,'2025-09-14','Q3',2025),(130,'2025-09-27','Q3',2025),(131,'2025-10-02','Q4',2025),(132,'2025-10-05','Q4',2025),(133,'2025-10-23','Q4',2025),(134,'2025-11-14','Q4',2025),(135,'2025-11-19','Q4',2025),(136,'2025-11-20','Q4',2025),(137,'2025-11-26','Q4',2025),(138,'2025-11-29','Q4',2025),(139,'2025-12-03','Q4',2025),(140,'2025-12-05','Q4',2025),(141,'2025-12-06','Q4',2025),(142,'2025-12-10','Q4',2025),(143,'2025-12-12','Q4',2025),(144,'2025-12-21','Q4',2025),(145,'2025-12-25','Q4',2025),(146,'2026-01-10','Q1',2026),(147,'2026-01-12','Q1',2026),(148,'2026-01-13','Q1',2026),(149,'2026-01-16','Q1',2026),(150,'2026-01-20','Q1',2026),(151,'2026-01-25','Q1',2026),(152,'2026-01-28','Q1',2026),(153,'2026-02-01','Q1',2026),(154,'2026-02-11','Q1',2026),(155,'2026-03-01','Q1',2026),(156,'2026-03-11','Q1',2026),(157,'2026-03-14','Q1',2026),(158,'2026-03-15','Q1',2026),(159,'2026-03-16','Q1',2026),(160,'2026-03-18','Q1',2026),(161,'2026-04-02','Q2',2026),(162,'2026-04-11','Q2',2026),(163,'2026-04-19','Q2',2026),(164,'2026-04-23','Q2',2026),(165,'2026-04-24','Q2',2026),(166,'2026-05-05','Q2',2026),(167,'2026-05-11','Q2',2026),(168,'2026-05-12','Q2',2026),(169,'2026-05-14','Q2',2026),(170,'2026-05-21','Q2',2026),(171,'2026-05-28','Q2',2026),(172,'2026-05-30','Q2',2026),(173,'2026-06-01','Q2',2026),(174,'2026-06-05','Q2',2026),(175,'2026-06-13','Q2',2026),(176,'2026-06-14','Q2',2026),(177,'2026-06-25','Q2',2026),(178,'2026-06-27','Q2',2026),(179,'2026-07-05','Q3',2026),(180,'2026-07-07','Q3',2026),(181,'2026-07-19','Q3',2026),(182,'2026-07-26','Q3',2026),(183,'2026-08-04','Q3',2026),(184,'2026-08-05','Q3',2026),(185,'2026-08-11','Q3',2026),(186,'2026-08-12','Q3',2026),(187,'2026-08-15','Q3',2026),(188,'2026-08-20','Q3',2026),(189,'2026-08-25','Q3',2026),(190,'2026-08-26','Q3',2026),(191,'2026-09-01','Q3',2026),(192,'2026-09-02','Q3',2026),(193,'2026-09-03','Q3',2026),(194,'2026-09-04','Q3',2026),(195,'2026-09-05','Q3',2026),(196,'2026-09-06','Q3',2026),(197,'2026-09-08','Q3',2026),(198,'2026-09-10','Q3',2026),(199,'2026-09-16','Q3',2026),(200,'2026-09-19','Q3',2026),(201,'2026-09-22','Q3',2026),(202,'2026-09-23','Q3',2026),(203,'2026-09-27','Q3',2026),(204,'2026-10-02','Q4',2026),(205,'2026-10-03','Q4',2026),(206,'2026-10-04','Q4',2026),(207,'2026-10-05','Q4',2026),(208,'2026-10-06','Q4',2026),(209,'2026-10-07','Q4',2026),(210,'2026-10-10','Q4',2026),(211,'2026-10-17','Q4',2026),(212,'2026-10-22','Q4',2026),(213,'2026-10-23','Q4',2026),(214,'2026-10-26','Q4',2026),(215,'2026-10-31','Q4',2026),(216,'2026-11-07','Q4',2026),(217,'2026-11-12','Q4',2026),(218,'2026-11-14','Q4',2026),(219,'2026-11-16','Q4',2026),(220,'2026-11-18','Q4',2026),(221,'2026-11-19','Q4',2026),(222,'2026-11-29','Q4',2026);
/*!40000 ALTER TABLE `dim_time` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `fact_complaint`
--

DROP TABLE IF EXISTS `fact_complaint`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `fact_complaint` (
  `sk_complaint` int(11) NOT NULL,
  `sk_time` int(11) NOT NULL,
  `sk_divisi` int(11) NOT NULL,
  `total_solved` tinyint(4) NOT NULL DEFAULT 0,
  `total_not_solved` tinyint(4) NOT NULL DEFAULT 0,
  PRIMARY KEY (`sk_complaint`),
  KEY `fk_complaint_time` (`sk_time`),
  KEY `fk_complaint_divisi` (`sk_divisi`),
  CONSTRAINT `fk_complaint_dim` FOREIGN KEY (`sk_complaint`) REFERENCES `dim_complaint` (`sk_complaint`),
  CONSTRAINT `fk_complaint_divisi` FOREIGN KEY (`sk_divisi`) REFERENCES `dim_divisi` (`sk_divisi`),
  CONSTRAINT `fk_complaint_time` FOREIGN KEY (`sk_time`) REFERENCES `dim_time` (`sk_time`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `fact_complaint`
--

LOCK TABLES `fact_complaint` WRITE;
/*!40000 ALTER TABLE `fact_complaint` DISABLE KEYS */;
INSERT INTO `fact_complaint` VALUES (31,196,19,1,0),(32,194,18,1,0),(33,97,20,1,0),(34,101,20,1,0),(35,112,18,0,1),(36,113,17,1,0),(37,107,17,1,0),(38,123,22,1,0),(39,118,20,1,0),(40,126,18,1,0),(41,127,18,1,0),(42,138,18,1,0),(43,143,19,1,0),(44,133,18,1,0),(45,134,18,1,0),(46,149,19,1,0),(47,146,19,1,0),(48,158,21,1,0),(49,147,20,1,0),(50,167,18,0,1),(51,163,19,1,0),(52,162,18,1,0),(53,169,22,1,0),(54,177,22,1,0),(55,179,19,0,1),(56,199,21,0,1),(57,184,24,1,0),(58,180,23,0,1),(59,183,18,1,0),(60,201,18,1,0),(61,208,20,0,1),(62,222,19,0,1),(63,221,18,1,0),(64,222,19,1,0),(65,205,18,1,0),(66,207,18,1,0),(67,222,18,1,0);
/*!40000 ALTER TABLE `fact_complaint` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `fact_lamaran`
--

DROP TABLE IF EXISTS `fact_lamaran`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `fact_lamaran` (
  `sk_time` int(11) NOT NULL,
  `sk_job` int(11) NOT NULL,
  `sk_divisi` int(11) NOT NULL,
  `jumlah_lamaran` int(11) NOT NULL DEFAULT 0,
  `jumlah_diterima` int(11) NOT NULL DEFAULT 0,
  PRIMARY KEY (`sk_time`,`sk_job`),
  KEY `fk_lamaran_job` (`sk_job`),
  KEY `fk_lamaran_divisi` (`sk_divisi`),
  CONSTRAINT `fk_lamaran_divisi` FOREIGN KEY (`sk_divisi`) REFERENCES `dim_divisi` (`sk_divisi`),
  CONSTRAINT `fk_lamaran_job` FOREIGN KEY (`sk_job`) REFERENCES `dim_job` (`sk_job`),
  CONSTRAINT `fk_lamaran_time` FOREIGN KEY (`sk_time`) REFERENCES `dim_time` (`sk_time`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `fact_lamaran`
--

LOCK TABLES `fact_lamaran` WRITE;
/*!40000 ALTER TABLE `fact_lamaran` DISABLE KEYS */;
INSERT INTO `fact_lamaran` VALUES (96,39,20,1,0),(98,30,21,1,0),(100,30,21,1,0),(102,33,18,1,0),(104,36,18,1,0),(106,33,18,1,0),(108,28,18,1,0),(109,37,19,1,0),(110,38,20,1,0),(111,28,18,1,0),(114,38,20,1,0),(115,38,20,1,0),(117,38,20,1,1),(119,28,18,1,1),(120,31,22,1,1),(121,32,19,1,1),(122,28,18,1,0),(124,30,21,1,0),(125,27,19,1,1),(128,33,18,1,0),(129,27,19,1,0),(130,36,18,1,0),(132,37,19,1,0),(135,38,20,1,1),(136,29,20,1,0),(137,35,18,1,0),(139,32,19,1,0),(140,27,19,1,0),(142,31,22,1,0),(144,28,18,1,0),(147,33,18,1,0),(148,33,18,1,1),(150,36,18,1,0),(151,36,18,1,0),(153,34,23,1,1),(154,30,21,1,0),(155,37,19,1,0),(156,29,20,1,0),(157,35,18,1,1),(159,37,19,1,0),(160,36,18,1,0),(161,35,18,1,0),(164,37,19,1,0),(165,37,19,1,0),(166,33,18,1,0),(170,37,19,1,0),(171,32,19,1,0),(172,27,19,1,0),(173,28,18,1,1),(174,27,19,1,1),(174,30,21,1,0),(175,28,18,1,0),(176,27,19,1,0),(178,39,20,1,0),(181,36,18,1,0),(182,40,24,1,0),(183,33,18,1,0),(185,30,21,1,1),(186,35,18,1,0),(187,35,18,1,0),(188,35,18,1,0),(189,33,18,1,0),(191,27,19,1,1),(192,27,19,1,0),(192,33,18,1,0),(193,28,18,1,0),(194,34,23,1,0),(195,29,20,1,0),(197,34,23,1,1),(198,27,19,1,1),(199,28,18,1,0),(200,28,18,1,0),(202,32,19,1,1),(203,33,18,1,0),(204,36,18,1,0),(206,30,21,1,0),(209,27,19,1,0),(210,30,21,1,0),(210,33,18,1,0),(211,35,18,1,0),(212,32,19,1,0),(213,31,22,1,0),(214,35,18,1,0),(215,28,18,1,0),(216,37,19,1,0),(217,36,18,1,0),(218,40,24,1,0),(219,32,19,1,0),(220,36,18,1,0);
/*!40000 ALTER TABLE `fact_lamaran` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `fact_talent_pool`
--

DROP TABLE IF EXISTS `fact_talent_pool`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `fact_talent_pool` (
  `sk_pelamar` int(11) NOT NULL,
  `sk_job` int(11) NOT NULL,
  `sk_time` int(11) NOT NULL,
  `jumlah_skill_cocok` int(11) NOT NULL DEFAULT 0,
  `persen_kecocokan` decimal(5,2) NOT NULL DEFAULT 0.00,
  PRIMARY KEY (`sk_pelamar`,`sk_job`),
  KEY `fk_tp_job` (`sk_job`),
  KEY `fk_tp_time` (`sk_time`),
  CONSTRAINT `fk_tp_job` FOREIGN KEY (`sk_job`) REFERENCES `dim_job` (`sk_job`),
  CONSTRAINT `fk_tp_pelamar` FOREIGN KEY (`sk_pelamar`) REFERENCES `dim_pelamar` (`sk_pelamar`),
  CONSTRAINT `fk_tp_time` FOREIGN KEY (`sk_time`) REFERENCES `dim_time` (`sk_time`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `fact_talent_pool`
--

LOCK TABLES `fact_talent_pool` WRITE;
/*!40000 ALTER TABLE `fact_talent_pool` DISABLE KEYS */;
INSERT INTO `fact_talent_pool` VALUES (13,27,190,0,0.00),(13,28,190,0,0.00),(13,29,190,1,25.00),(13,30,190,0,0.00),(13,31,190,1,50.00),(13,32,190,0,0.00),(13,33,190,0,0.00),(13,34,190,0,0.00),(13,35,190,1,33.33),(13,36,190,1,33.33),(13,37,190,0,0.00),(13,39,190,0,0.00),(13,40,190,2,66.67),(13,41,190,0,0.00),(14,27,168,0,0.00),(14,28,168,1,25.00),(14,29,168,1,25.00),(14,30,168,0,0.00),(14,31,168,1,50.00),(14,32,168,0,0.00),(14,33,168,1,33.33),(14,34,168,1,33.33),(14,35,168,0,0.00),(14,36,168,3,100.00),(14,37,168,0,0.00),(14,39,168,0,0.00),(14,40,168,0,0.00),(14,41,168,0,0.00),(15,27,159,5,100.00),(15,28,159,1,25.00),(15,29,159,0,0.00),(15,30,159,1,33.33),(15,31,159,0,0.00),(15,32,159,3,100.00),(15,33,159,0,0.00),(15,34,159,1,33.33),(15,35,159,2,66.67),(15,36,159,0,0.00),(15,37,159,3,100.00),(15,39,159,0,0.00),(15,40,159,1,33.33),(15,41,159,3,100.00),(16,27,152,0,0.00),(16,28,152,1,25.00),(16,29,152,1,25.00),(16,30,152,0,0.00),(16,31,152,1,50.00),(16,32,152,0,0.00),(16,33,152,1,33.33),(16,34,152,1,33.33),(16,35,152,0,0.00),(16,36,152,2,66.67),(16,37,152,0,0.00),(16,39,152,0,0.00),(16,40,152,0,0.00),(16,41,152,0,0.00),(17,27,141,0,0.00),(17,28,141,0,0.00),(17,29,141,2,50.00),(17,30,141,1,33.33),(17,31,141,0,0.00),(17,32,141,0,0.00),(17,33,141,0,0.00),(17,34,141,0,0.00),(17,35,141,0,0.00),(17,36,141,1,33.33),(17,37,141,0,0.00),(17,39,141,1,100.00),(17,40,141,0,0.00),(17,41,141,0,0.00),(18,27,145,1,20.00),(18,28,145,0,0.00),(18,29,145,0,0.00),(18,30,145,0,0.00),(18,31,145,1,50.00),(18,32,145,0,0.00),(18,33,145,0,0.00),(18,34,145,0,0.00),(18,35,145,1,33.33),(18,36,145,0,0.00),(18,37,145,0,0.00),(18,39,145,0,0.00),(18,40,145,3,100.00),(18,41,145,1,33.33),(19,27,116,0,0.00),(19,28,116,0,0.00),(19,29,116,3,75.00),(19,30,116,1,33.33),(19,31,116,0,0.00),(19,32,116,0,0.00),(19,33,116,0,0.00),(19,34,116,0,0.00),(19,35,116,0,0.00),(19,36,116,0,0.00),(19,37,116,0,0.00),(19,39,116,1,100.00),(19,40,116,0,0.00),(19,41,116,0,0.00),(20,27,191,0,0.00),(20,28,191,0,0.00),(20,29,191,0,0.00),(20,30,191,0,0.00),(20,31,191,2,100.00),(20,32,191,0,0.00),(20,33,191,0,0.00),(20,34,191,0,0.00),(20,35,191,0,0.00),(20,36,191,0,0.00),(20,37,191,0,0.00),(20,39,191,0,0.00),(20,40,191,1,33.33),(20,41,191,0,0.00),(21,27,105,4,80.00),(21,28,105,1,25.00),(21,29,105,0,0.00),(21,30,105,1,33.33),(21,31,105,0,0.00),(21,32,105,3,100.00),(21,33,105,0,0.00),(21,34,105,1,33.33),(21,35,105,2,66.67),(21,36,105,0,0.00),(21,37,105,3,100.00),(21,39,105,0,0.00),(21,40,105,0,0.00),(21,41,105,2,66.67),(22,27,103,1,20.00),(22,28,103,4,100.00),(22,29,103,1,25.00),(22,30,103,1,33.33),(22,31,103,0,0.00),(22,32,103,1,33.33),(22,33,103,3,100.00),(22,34,103,2,66.67),(22,35,103,1,33.33),(22,36,103,2,66.67),(22,37,103,1,33.33),(22,39,103,0,0.00),(22,40,103,0,0.00),(22,41,103,1,33.33),(23,27,131,4,80.00),(23,28,131,1,25.00),(23,29,131,0,0.00),(23,30,131,1,33.33),(23,31,131,0,0.00),(23,32,131,2,66.67),(23,33,131,0,0.00),(23,34,131,1,33.33),(23,35,131,1,33.33),(23,36,131,0,0.00),(23,37,131,2,66.67),(23,39,131,0,0.00),(23,40,131,1,33.33),(23,41,131,3,100.00),(24,27,163,1,20.00),(24,28,163,1,25.00),(24,29,163,1,25.00),(24,30,163,1,33.33),(24,31,163,0,0.00),(24,32,163,1,33.33),(24,33,163,0,0.00),(24,34,163,2,66.67),(24,35,163,1,33.33),(24,36,163,1,33.33),(24,37,163,1,33.33),(24,39,163,0,0.00),(24,40,163,0,0.00),(24,41,163,1,33.33),(25,27,99,0,0.00),(25,28,99,0,0.00),(25,29,99,0,0.00),(25,30,99,0,0.00),(25,31,99,2,100.00),(25,32,99,0,0.00),(25,33,99,0,0.00),(25,34,99,0,0.00),(25,35,99,0,0.00),(25,36,99,1,33.33),(25,37,99,0,0.00),(25,39,99,0,0.00),(25,40,99,1,33.33),(25,41,99,0,0.00);
/*!40000 ALTER TABLE `fact_talent_pool` ENABLE KEYS */;
UNLOCK TABLES;
/*!40103 SET TIME_ZONE=@OLD_TIME_ZONE */;

/*!40101 SET SQL_MODE=@OLD_SQL_MODE */;
/*!40014 SET FOREIGN_KEY_CHECKS=@OLD_FOREIGN_KEY_CHECKS */;
/*!40014 SET UNIQUE_CHECKS=@OLD_UNIQUE_CHECKS */;
/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
/*!40111 SET SQL_NOTES=@OLD_SQL_NOTES */;

-- Dump completed on 2026-12-09 11:34:24
