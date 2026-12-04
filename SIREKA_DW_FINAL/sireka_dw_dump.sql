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
) ENGINE=InnoDB AUTO_INCREMENT=31 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `dim_complaint`
--

LOCK TABLES `dim_complaint` WRITE;
/*!40000 ALTER TABLE `dim_complaint` DISABLE KEYS */;
INSERT INTO `dim_complaint` VALUES (3,1,'3201012008980002','Siti Rahmawati','Interview Schedule','Solved'),(4,2,'3175030401970004','Rizky Fadillah','Pendaftaran','Solved'),(5,3,'3201012107000107','Arif Hidayat','Proses Seleksi','Solved'),(6,4,'3471010101980113','Galih Ramadhan','Interview Schedule','Solved'),(7,5,'3273011209010109','Bagas Saputra','Website & Teknis','Solved'),(8,6,'3374010311990111','Hendra Wijaya','Interview Schedule','Solved'),(9,7,'3578012404000116','Vania Larasati','Proses Seleksi','Solved'),(10,8,'3171010501990101','Rina Marlina','Website & Teknis','Solved'),(11,9,'3471011702010114','Nabila Khairunnisa','Letter of Acceptance','Solved'),(12,10,'3172011103000103','Dimas Aditya','Letter of Acceptance','Solved'),(13,11,'3175011506990106','Intan Permatasari','Website & Teknis','Solved'),(14,12,'3273011209010109','Bagas Saputra','Proses Seleksi','Not Solved'),(15,13,'3374011412000112','Laila Fitriani','Lainnya','Solved'),(16,14,'3201012107000107','Arif Hidayat','Website & Teknis','Solved'),(17,15,'3471010311010011','Kevin Sanjaya','Proses Seleksi','Solved'),(18,16,'3173012004010104','Putri Ayu Lestari','Interview Schedule','Solved'),(19,17,'3471010101980113','Galih Ramadhan','Interview Schedule','Solved'),(20,18,'3201011505990001','Budi Santoso','Letter of Acceptance','Not Solved'),(21,19,'3374010311990111','Hendra Wijaya','Proses Seleksi','Not Solved'),(22,20,'3175011506990106','Intan Permatasari','Proses Seleksi','Not Solved'),(23,21,'3273012510000110','Sarah Amelia','Lainnya','Not Solved'),(24,22,'3171010702980102','Yoga Pratama','Interview Schedule','Not Solved'),(25,23,'3578010603990115','Teguh Santoso','Website & Teknis','Solved'),(26,24,'3202010808980108','Melati Kusuma','Website & Teknis','Not Solved'),(27,25,'3471011702010114','Nabila Khairunnisa','Lainnya','Not Solved'),(28,26,'3276012803000009','Reza Firmansyah','Website & Teknis','Not Solved'),(29,27,'3172011910000012','Annisa Zahra','Proses Seleksi','Not Solved'),(30,28,'3374011807980010','Clarissa Putri','Interview Schedule','Not Solved');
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
) ENGINE=InnoDB AUTO_INCREMENT=17 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `dim_divisi`
--

LOCK TABLES `dim_divisi` WRITE;
/*!40000 ALTER TABLE `dim_divisi` DISABLE KEYS */;
INSERT INTO `dim_divisi` VALUES (9,NULL,'Belum ditentukan'),(10,1,'Software Engineering'),(11,2,'Data Science & AI'),(12,3,'Cloud Infrastructure & DevOps'),(13,4,'Cybersecurity & Compliance'),(14,5,'Product Management & UI/UX'),(15,6,'Quality Assurance & Testing'),(16,7,'Tech Talent & People Operations');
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
) ENGINE=InnoDB AUTO_INCREMENT=27 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `dim_job`
--

LOCK TABLES `dim_job` WRITE;
/*!40000 ALTER TABLE `dim_job` DISABLE KEYS */;
INSERT INTO `dim_job` VALUES (13,1,'Data Analyst','Kerja','Data Science & AI','Data Analysis & Tableau, Excel & Analytics, Machine Learning & PyTorch, Python, SQL'),(14,2,'Senior Backend Engineer','Kerja','Software Engineering','JavaScript & TypeScript, MySQL & PostgreSQL, PHP & Laravel, SQL'),(15,3,'Cloud DevOps Specialist','Kerja','Cloud Infrastructure & DevOps','AWS / GCP Cloud Architecture, Docker & Kubernetes, Git & Version Control, Linux System Administration'),(16,4,'Cyber Security Analyst','Kerja','Cybersecurity & Compliance','Cybersecurity & Ethical Hacking, Linux System Administration, SQL'),(17,5,'UI/UX Product Designer','Kerja','Product Management & UI/UX','Public Speaking & Tech Pitch, UI/UX Design & Figma'),(18,6,'Internship Data Science & AI','Magang','Data Science & AI','Machine Learning & PyTorch, Python, SQL'),(19,7,'Internship Web Developer','Magang','Software Engineering','JavaScript & TypeScript, MySQL & PostgreSQL, PHP & Laravel'),(20,8,'QA Automation Engineer','Kerja','Quality Assurance & Testing','Automated Testing (Selenium/Cypress), JavaScript & TypeScript, SQL'),(21,9,'Management Trainee - IT Leadership','Management Trainee','Software Engineering','Leadership & Agile/Scrum, Python, SQL'),(22,10,'Mobile Application Developer','Kerja','Software Engineering','Git & Version Control, JavaScript & TypeScript, React & Next.js'),(23,11,'AI & Machine Learning Specialist','Kerja','Data Science & AI','Machine Learning & PyTorch, Python, SQL'),(24,12,'IT Support & System Administrator','Kerja','Cloud Infrastructure & DevOps','Git & Version Control, Linux System Administration'),(25,13,'Talent Acquisition Specialist','Kerja','Tech Talent & People Operations','Excel & Analytics, Leadership & Agile/Scrum, Public Speaking & Tech Pitch'),(26,14,'Internship People Analytics','Magang','Tech Talent & People Operations','Data Analysis & Tableau, Excel & Analytics, SQL');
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
) ENGINE=InnoDB AUTO_INCREMENT=13 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `dim_pelamar`
--

LOCK TABLES `dim_pelamar` WRITE;
/*!40000 ALTER TABLE `dim_pelamar` DISABLE KEYS */;
INSERT INTO `dim_pelamar` VALUES (3,'3174021102000003','Andi Pratama','Git & Version Control, Leadership & Agile/Scrum, Public Speaking & Tech Pitch'),(4,'3174010905970105','Fajar Nugroho','AWS / GCP Cloud Architecture, Docker & Kubernetes, Git & Version Control, Linux System Administration'),(5,'3374011412000112','Laila Fitriani','Excel & Analytics, Leadership & Agile/Scrum, Public Speaking & Tech Pitch'),(6,'3202010808980108','Melati Kusuma','Public Speaking & Tech Pitch, React & Next.js, UI/UX Design & Figma'),(7,'3275010904990008','Nadia Safitri','Public Speaking & Tech Pitch, UI/UX Design & Figma'),(8,'3173012004010104','Putri Ayu Lestari','Machine Learning & PyTorch, Python, SQL'),(9,'3171010501990101','Rina Marlina','Data Analysis & Tableau, Excel & Analytics, Python, SQL'),(10,'3273012510000110','Sarah Amelia','Cybersecurity & Ethical Hacking, Linux System Administration, Python, SQL'),(11,'3578010603990115','Teguh Santoso','Automated Testing (Selenium/Cypress), Git & Version Control, JavaScript & TypeScript, SQL'),(12,'3171010702980102','Yoga Pratama','Git & Version Control, JavaScript & TypeScript, MySQL & PostgreSQL, PHP & Laravel');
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
) ENGINE=InnoDB AUTO_INCREMENT=96 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `dim_time`
--

LOCK TABLES `dim_time` WRITE;
/*!40000 ALTER TABLE `dim_time` DISABLE KEYS */;
INSERT INTO `dim_time` VALUES (10,'2026-01-12','Q1',2026),(11,'2026-01-20','Q1',2026),(12,'2026-01-27','Q1',2026),(13,'2026-02-02','Q1',2026),(14,'2026-02-03','Q1',2026),(15,'2026-02-05','Q1',2026),(16,'2026-02-06','Q1',2026),(17,'2026-02-10','Q1',2026),(18,'2026-02-17','Q1',2026),(19,'2026-02-24','Q1',2026),(20,'2026-02-25','Q1',2026),(21,'2026-03-04','Q1',2026),(22,'2026-03-10','Q1',2026),(23,'2026-03-11','Q1',2026),(24,'2026-03-18','Q1',2026),(25,'2026-03-20','Q1',2026),(26,'2026-03-25','Q1',2026),(27,'2026-04-02','Q2',2026),(28,'2026-04-06','Q2',2026),(29,'2026-04-13','Q2',2026),(30,'2026-04-20','Q2',2026),(31,'2026-04-21','Q2',2026),(32,'2026-04-28','Q2',2026),(33,'2026-04-30','Q2',2026),(34,'2026-05-05','Q2',2026),(35,'2026-05-12','Q2',2026),(36,'2026-05-15','Q2',2026),(37,'2026-05-19','Q2',2026),(38,'2026-05-20','Q2',2026),(39,'2026-05-26','Q2',2026),(40,'2026-06-01','Q2',2026),(41,'2026-06-02','Q2',2026),(42,'2026-06-03','Q2',2026),(43,'2026-06-09','Q2',2026),(44,'2026-06-15','Q2',2026),(45,'2026-06-16','Q2',2026),(46,'2026-06-23','Q2',2026),(47,'2026-07-02','Q3',2026),(48,'2026-07-07','Q3',2026),(49,'2026-07-14','Q3',2026),(50,'2026-07-20','Q3',2026),(51,'2026-07-21','Q3',2026),(52,'2026-07-25','Q3',2026),(53,'2026-07-28','Q3',2026),(54,'2026-08-01','Q3',2026),(55,'2026-08-04','Q3',2026),(56,'2026-08-11','Q3',2026),(57,'2026-08-15','Q3',2026),(58,'2026-08-18','Q3',2026),(59,'2026-08-20','Q3',2026),(60,'2026-08-22','Q3',2026),(61,'2026-08-25','Q3',2026),(62,'2026-08-26','Q3',2026),(63,'2026-08-28','Q3',2026),(64,'2026-09-01','Q3',2026),(65,'2026-09-02','Q3',2026),(66,'2026-09-03','Q3',2026),(67,'2026-09-04','Q3',2026),(68,'2026-09-05','Q3',2026),(69,'2026-09-06','Q3',2026),(70,'2026-09-08','Q3',2026),(71,'2026-09-10','Q3',2026),(72,'2026-09-15','Q3',2026),(73,'2026-09-20','Q3',2026),(74,'2026-09-22','Q3',2026),(75,'2026-10-05','Q4',2026),(76,'2026-10-08','Q4',2026),(77,'2026-10-13','Q4',2026),(78,'2026-10-16','Q4',2026),(79,'2026-10-18','Q4',2026),(80,'2026-10-20','Q4',2026),(81,'2026-10-21','Q4',2026),(82,'2026-10-23','Q4',2026),(83,'2026-10-25','Q4',2026),(84,'2026-10-27','Q4',2026),(85,'2026-10-29','Q4',2026),(86,'2026-11-03','Q4',2026),(87,'2026-11-05','Q4',2026),(88,'2026-11-10','Q4',2026),(89,'2026-11-12','Q4',2026),(90,'2026-11-15','Q4',2026),(91,'2026-11-17','Q4',2026),(92,'2026-11-18','Q4',2026),(93,'2026-11-19','Q4',2026),(94,'2026-11-20','Q4',2026),(95,'2026-11-21','Q4',2026);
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
INSERT INTO `fact_complaint` VALUES (3,69,11,1,0),(4,67,10,1,0),(5,13,11,1,0),(6,15,10,1,0),(7,16,10,1,0),(8,20,12,1,0),(9,25,14,1,0),(10,27,9,1,0),(11,36,11,1,0),(12,40,12,1,0),(13,42,10,1,0),(14,47,15,0,1),(15,50,10,1,0),(16,54,13,1,0),(17,60,10,1,0),(18,63,11,1,0),(19,64,10,1,0),(20,72,11,0,1),(21,73,15,0,1),(22,74,16,0,1),(23,79,11,0,1),(24,80,10,0,1),(25,81,12,1,0),(26,83,10,0,1),(27,85,16,0,1),(28,90,9,0,1),(29,92,14,0,1),(30,94,14,0,1);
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
INSERT INTO `fact_lamaran` VALUES (10,13,11,1),(11,23,11,1),(12,14,10,1),(14,22,10,1),(17,18,11,1),(18,15,12,1),(19,16,13,1),(21,17,14,1),(23,20,15,1),(24,19,10,1),(28,19,10,1),(29,13,11,1),(31,23,11,1),(32,18,11,1),(34,15,12,1),(35,24,12,1),(37,14,10,1),(39,21,10,1),(41,17,14,1),(43,16,13,1),(45,20,15,1),(46,13,11,1),(48,21,10,1),(49,17,14,1),(51,16,13,1),(53,16,13,1),(55,17,14,1),(56,23,11,1),(57,21,10,1),(58,23,11,1),(59,21,10,1),(61,22,10,1),(64,13,11,1),(65,13,11,1),(65,19,10,1),(66,14,10,1),(67,20,15,1),(68,15,12,1),(70,25,16,1),(71,14,10,1),(72,20,15,1),(75,18,11,1),(76,25,16,1),(77,14,10,1),(78,23,11,1),(80,15,12,1),(82,22,10,1),(84,26,16,1),(86,26,16,1),(87,19,10,1),(88,16,13,1),(89,13,11,1),(91,17,14,1),(93,17,14,1),(95,20,15,1);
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
INSERT INTO `fact_talent_pool` VALUES (3,13,62,0,0.00),(3,14,62,0,0.00),(3,15,62,1,25.00),(3,16,62,0,0.00),(3,17,62,1,50.00),(3,18,62,0,0.00),(3,19,62,0,0.00),(3,20,62,0,0.00),(3,21,62,1,33.33),(3,22,62,1,33.33),(3,23,62,0,0.00),(3,25,62,2,66.67),(3,26,62,0,0.00),(4,13,38,0,0.00),(4,14,38,0,0.00),(4,15,38,4,100.00),(4,16,38,1,33.33),(4,17,38,0,0.00),(4,18,38,0,0.00),(4,19,38,0,0.00),(4,20,38,0,0.00),(4,21,38,0,0.00),(4,22,38,1,33.33),(4,23,38,0,0.00),(4,25,38,0,0.00),(4,26,38,0,0.00),(5,13,52,1,20.00),(5,14,52,0,0.00),(5,15,52,0,0.00),(5,16,52,0,0.00),(5,17,52,1,50.00),(5,18,52,0,0.00),(5,19,52,0,0.00),(5,20,52,0,0.00),(5,21,52,1,33.33),(5,22,52,0,0.00),(5,23,52,0,0.00),(5,25,52,3,100.00),(5,26,52,1,33.33),(6,13,44,0,0.00),(6,14,44,0,0.00),(6,15,44,0,0.00),(6,16,44,0,0.00),(6,17,44,2,100.00),(6,18,44,0,0.00),(6,19,44,0,0.00),(6,20,44,0,0.00),(6,21,44,0,0.00),(6,22,44,1,33.33),(6,23,44,0,0.00),(6,25,44,1,33.33),(6,26,44,0,0.00),(7,13,64,0,0.00),(7,14,64,0,0.00),(7,15,64,0,0.00),(7,16,64,0,0.00),(7,17,64,2,100.00),(7,18,64,0,0.00),(7,19,64,0,0.00),(7,20,64,0,0.00),(7,21,64,0,0.00),(7,22,64,0,0.00),(7,23,64,0,0.00),(7,25,64,1,33.33),(7,26,64,0,0.00),(8,13,20,3,60.00),(8,14,20,1,25.00),(8,15,20,0,0.00),(8,16,20,1,33.33),(8,17,20,0,0.00),(8,18,20,3,100.00),(8,19,20,0,0.00),(8,20,20,1,33.33),(8,21,20,2,66.67),(8,22,20,0,0.00),(8,23,20,3,100.00),(8,25,20,0,0.00),(8,26,20,1,33.33),(9,13,33,4,80.00),(9,14,33,1,25.00),(9,15,33,0,0.00),(9,16,33,1,33.33),(9,17,33,0,0.00),(9,18,33,2,66.67),(9,19,33,0,0.00),(9,20,33,1,33.33),(9,21,33,2,66.67),(9,22,33,0,0.00),(9,23,33,2,66.67),(9,25,33,1,33.33),(9,26,33,3,100.00),(10,13,22,2,40.00),(10,14,22,1,25.00),(10,15,22,1,25.00),(10,16,22,3,100.00),(10,17,22,0,0.00),(10,18,22,2,66.67),(10,19,22,0,0.00),(10,20,22,1,33.33),(10,21,22,2,66.67),(10,22,22,0,0.00),(10,23,22,2,66.67),(10,25,22,0,0.00),(10,26,22,1,33.33),(11,13,26,1,20.00),(11,14,26,2,50.00),(11,15,26,1,25.00),(11,16,26,1,33.33),(11,17,26,0,0.00),(11,18,26,1,33.33),(11,19,26,1,33.33),(11,20,26,3,100.00),(11,21,26,1,33.33),(11,22,26,2,66.67),(11,23,26,1,33.33),(11,25,26,0,0.00),(11,26,26,1,33.33),(12,13,30,0,0.00),(12,14,30,3,75.00),(12,15,30,1,25.00),(12,16,30,0,0.00),(12,17,30,0,0.00),(12,18,30,0,0.00),(12,19,30,3,100.00),(12,20,30,1,33.33),(12,21,30,0,0.00),(12,22,30,2,66.67),(12,23,30,0,0.00),(12,25,30,0,0.00),(12,26,30,0,0.00);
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

-- Dump completed on 2026-12-01  8:29:20
