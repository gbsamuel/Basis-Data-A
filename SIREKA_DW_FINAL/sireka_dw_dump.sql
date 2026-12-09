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
) ENGINE=InnoDB AUTO_INCREMENT=140 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `dim_complaint`
--

LOCK TABLES `dim_complaint` WRITE;
/*!40000 ALTER TABLE `dim_complaint` DISABLE KEYS */;
INSERT INTO `dim_complaint` VALUES (68,1,'3201012008980002','Siti Rahmawati','Interview Schedule','Solved'),(69,2,'3175030401970004','Rizky Fadillah','Pendaftaran','Solved'),(70,108,'3601010000000015','Teguh Saputra','Interview Schedule','Solved'),(71,109,'3601010000000052','Laila Saputra','Interview Schedule','Solved'),(72,110,'3601010000000056','Vania Hidayat','Website & Teknis','Solved'),(73,111,'3601010000000010','Sarah Lestari','Website & Teknis','Solved'),(74,112,'3601010000000014','Nabila Pratama','Proses Seleksi','Solved'),(75,113,'3601010000000029','Mira Maharani','Pendaftaran','Solved'),(76,114,'3601010000000067','Kevin Utami','Proses Seleksi','Solved'),(77,115,'3601010000000058','Citra Maulana','Interview Schedule','Solved'),(78,116,'3601010000000042','Yoga Setiawan','Interview Schedule','Solved'),(79,117,'3601010000000078','Wahyu Wijaya','Pendaftaran','Solved'),(80,118,'3601010000000015','Teguh Saputra','Lainnya','Solved'),(81,119,'3601010000000086','Intan Aryasatya','Proses Seleksi','Solved'),(82,120,'3601010000000005','Fajar Setiawan','Website & Teknis','Not Solved'),(83,121,'3601010000000075','Tio Prasetyo','Proses Seleksi','Solved'),(84,122,'3601010000000061','Eko Fitriani','Lainnya','Solved'),(85,123,'3601010000000060','Dewi Nugroho','Interview Schedule','Solved'),(86,124,'3601010000000001','Rina Marlina','Proses Seleksi','Solved'),(87,125,'3601010000000090','Sarah Larasati','Website & Teknis','Solved'),(88,126,'3601010000000060','Dewi Nugroho','Lainnya','Not Solved'),(89,127,'3601010000000004','Putri Savitri','Website & Teknis','Solved'),(90,128,'3601010000000018','Citra Wibowo','Interview Schedule','Solved'),(91,129,'3601010000000096','Vania Rahma','Proses Seleksi','Solved'),(92,130,'3601010000000094','Nabila Khairunnisa','Website & Teknis','Solved'),(93,131,'3601010000000064','Hafiz Aditya','Interview Schedule','Solved'),(94,132,'3601010000000011','Hendra Wijaya','Pendaftaran','Solved'),(95,133,'3601010000000020','Dewi Khairunnisa','Website & Teknis','Solved'),(96,134,'3601010000000096','Vania Rahma','Lainnya','Not Solved'),(97,135,'3601010000000074','Salsa Ramadhan','Proses Seleksi','Solved'),(98,136,'3601010000000041','Rina Savitri','Pendaftaran','Solved'),(99,137,'3601010000000093','Galih Hidayat','Interview Schedule','Solved'),(100,138,'3601010000000093','Galih Hidayat','Interview Schedule','Solved'),(101,139,'3601010000000002','Yoga Kusuma','Pendaftaran','Solved'),(102,140,'3601010000000006','Intan Permata','Lainnya','Solved'),(103,141,'3601010000000056','Vania Hidayat','Proses Seleksi','Not Solved'),(104,142,'3601010000000068','Lutfi Marlina','Website & Teknis','Solved'),(105,143,'3601010000000059','Bima Rahma','Proses Seleksi','Solved'),(106,144,'3601010000000056','Vania Hidayat','Website & Teknis','Solved'),(107,145,'3601010000000058','Citra Maulana','Interview Schedule','Solved'),(108,146,'3601010000000006','Intan Permata','Website & Teknis','Solved'),(109,147,'3601010000000014','Nabila Pratama','Website & Teknis','Solved'),(110,148,'3601010000000004','Putri Savitri','Proses Seleksi','Solved'),(111,149,'3601010000000058','Citra Maulana','Proses Seleksi','Solved'),(112,150,'3601010000000074','Salsa Ramadhan','Interview Schedule','Solved'),(113,151,'3601010000000054','Nabila Hakim','Interview Schedule','Solved'),(114,152,'3601010000000058','Citra Maulana','Lainnya','Not Solved'),(115,153,'3601010000000028','Lutfi Amelia','Interview Schedule','Solved'),(116,154,'3601010000000091','Hendra Hakim','Pendaftaran','Solved'),(117,155,'3601010000000033','Reza Santoso','Interview Schedule','Not Solved'),(118,156,'3601010000000045','Fajar Prasetyo','Proses Seleksi','Solved'),(119,157,'3601010000000013','Galih Gunawan','Website & Teknis','Not Solved'),(120,158,'3601010000000031','Oki Marlina','Pendaftaran','Solved'),(121,159,'3601010000000031','Oki Marlina','Interview Schedule','Solved'),(122,160,'3601010000000031','Oki Marlina','Interview Schedule','Solved'),(123,161,'3601010000000075','Tio Prasetyo','Lainnya','Not Solved'),(124,162,'3601010000000051','Hendra Pratama','Proses Seleksi','Not Solved'),(125,163,'3601010000000021','Eko Maulana','Pendaftaran','Solved'),(126,164,'3601010000000046','Intan Putra','Website & Teknis','Solved'),(127,165,'3601010000000078','Wahyu Wijaya','Proses Seleksi','Not Solved'),(128,166,'3601010000000021','Eko Maulana','Proses Seleksi','Solved'),(129,167,'3601010000000034','Salsa Savitri','Website & Teknis','Solved'),(130,168,'3601010000000037','Vira Ramadhan','Interview Schedule','Not Solved'),(131,169,'3601010000000045','Fajar Prasetyo','Lainnya','Solved'),(132,170,'3601010000000083','Dimas Putra','Proses Seleksi','Not Solved'),(133,171,'3601010000000016','Vania Larasati','Website & Teknis','Not Solved'),(134,172,'3601010000000073','Reza Permata','Website & Teknis','Solved'),(135,173,'3601010000000034','Salsa Savitri','Proses Seleksi','Solved'),(136,174,'3601010000000056','Vania Hidayat','Website & Teknis','Not Solved'),(137,175,'3601010000000029','Mira Maharani','Proses Seleksi','Not Solved'),(138,176,'3601010000000084','Putri Lestari','Interview Schedule','Solved'),(139,177,'3601010000000052','Laila Saputra','Pendaftaran','Not Solved');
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
) ENGINE=InnoDB AUTO_INCREMENT=33 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `dim_divisi`
--

LOCK TABLES `dim_divisi` WRITE;
/*!40000 ALTER TABLE `dim_divisi` DISABLE KEYS */;
INSERT INTO `dim_divisi` VALUES (25,NULL,'Belum ditentukan'),(26,1,'Software Engineering'),(27,2,'Data Science & AI'),(28,3,'Cloud Infrastructure & DevOps'),(29,4,'Cybersecurity & Compliance'),(30,5,'Product Management & UI/UX'),(31,6,'Quality Assurance & Testing'),(32,7,'Tech Talent & People Operations');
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
) ENGINE=InnoDB AUTO_INCREMENT=73 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `dim_job`
--

LOCK TABLES `dim_job` WRITE;
/*!40000 ALTER TABLE `dim_job` DISABLE KEYS */;
INSERT INTO `dim_job` VALUES (42,1,'Data Analyst','Kerja','Data Science & AI','Data Analysis & Tableau, Excel & Analytics, Machine Learning & PyTorch, Python, SQL'),(43,2,'Senior Backend Engineer','Kerja','Software Engineering','JavaScript & TypeScript, MySQL & PostgreSQL, PHP & Laravel, SQL'),(44,3,'Cloud DevOps Specialist','Kerja','Cloud Infrastructure & DevOps','AWS / GCP Cloud Architecture, Docker & Kubernetes, Git & Version Control, Linux System Administration'),(45,4,'Cyber Security Analyst','Kerja','Cybersecurity & Compliance','Cybersecurity & Ethical Hacking, Linux System Administration, SQL'),(46,5,'UI/UX Product Designer','Kerja','Product Management & UI/UX','Public Speaking & Tech Pitch, UI/UX Design & Figma'),(47,6,'Internship Data Science & AI','Magang','Data Science & AI','Machine Learning & PyTorch, Python, SQL'),(48,7,'Internship Web Developer','Magang','Software Engineering','JavaScript & TypeScript, MySQL & PostgreSQL, PHP & Laravel'),(49,8,'QA Automation Engineer','Kerja','Quality Assurance & Testing','Automated Testing (Selenium/Cypress), JavaScript & TypeScript, SQL'),(50,9,'Management Trainee - IT Leadership','Management Trainee','Software Engineering','Leadership & Agile/Scrum, Python, SQL'),(51,10,'Mobile Application Developer','Kerja','Software Engineering','Git & Version Control, JavaScript & TypeScript, React & Next.js'),(52,11,'AI & Machine Learning Specialist','Kerja','Data Science & AI','Machine Learning & PyTorch, Python, SQL'),(53,12,'IT Support & System Administrator','Kerja','Cloud Infrastructure & DevOps','Git & Version Control, Linux System Administration'),(54,13,'PKL IT Support & Jaringan','PKL','Cloud Infrastructure & DevOps','Linux System Administration'),(55,34,'Talent Acquisition Specialist','Kerja','Tech Talent & People Operations','Excel & Analytics, Leadership & Agile/Scrum, Public Speaking & Tech Pitch'),(56,35,'Internship People Analytics','Magang','Tech Talent & People Operations','Data Analysis & Tableau, Excel & Analytics, SQL'),(57,36,'PKL Web Developer Junior','PKL','Software Engineering','Git & Version Control, JavaScript & TypeScript'),(58,37,'Management Trainee - Data & AI','Management Trainee','Data Science & AI','Leadership & Agile/Scrum, Python, SQL'),(59,38,'PKL Data Entry & Analisis','PKL','Data Science & AI','Excel & Analytics, SQL'),(60,39,'Internship Cloud Engineer','Magang','Cloud Infrastructure & DevOps','Docker & Kubernetes, Linux System Administration'),(61,40,'Management Trainee - Cloud Operations','Management Trainee','Cloud Infrastructure & DevOps','Leadership & Agile/Scrum, Linux System Administration'),(62,41,'Internship Security Analyst','Magang','Cybersecurity & Compliance','Cybersecurity & Ethical Hacking, Linux System Administration'),(63,42,'Management Trainee - Cyber Governance','Management Trainee','Cybersecurity & Compliance','Cybersecurity & Ethical Hacking, Leadership & Agile/Scrum'),(64,43,'PKL Keamanan Jaringan','PKL','Cybersecurity & Compliance','Cybersecurity & Ethical Hacking, Linux System Administration'),(65,44,'Internship UI/UX Designer','Magang','Product Management & UI/UX','Public Speaking & Tech Pitch, UI/UX Design & Figma'),(66,45,'Management Trainee - Product Management','Management Trainee','Product Management & UI/UX','Leadership & Agile/Scrum, Public Speaking & Tech Pitch'),(67,46,'PKL Desain Antarmuka','PKL','Product Management & UI/UX','UI/UX Design & Figma'),(68,47,'Internship QA Tester','Magang','Quality Assurance & Testing','Automated Testing (Selenium/Cypress), SQL'),(69,48,'Management Trainee - Quality Engineering','Management Trainee','Quality Assurance & Testing','Automated Testing (Selenium/Cypress), Leadership & Agile/Scrum'),(70,49,'PKL Software Tester','PKL','Quality Assurance & Testing','Automated Testing (Selenium/Cypress), Git & Version Control'),(71,50,'Management Trainee - People Operations','Management Trainee','Tech Talent & People Operations','Excel & Analytics, Leadership & Agile/Scrum'),(72,51,'PKL Administrasi People Ops','PKL','Tech Talent & People Operations','Excel & Analytics, Public Speaking & Tech Pitch');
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
) ENGINE=InnoDB AUTO_INCREMENT=48 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `dim_pelamar`
--

LOCK TABLES `dim_pelamar` WRITE;
/*!40000 ALTER TABLE `dim_pelamar` DISABLE KEYS */;
INSERT INTO `dim_pelamar` VALUES (26,'3174021102000003','Andi Pratama','Git & Version Control, Leadership & Agile/Scrum, Public Speaking & Tech Pitch'),(27,'3601010000000059','Bima Rahma','Automated Testing (Selenium/Cypress), JavaScript & TypeScript, SQL'),(28,'3601010000000058','Citra Maulana','Public Speaking & Tech Pitch, React & Next.js, UI/UX Design & Figma'),(29,'3601010000000018','Citra Wibowo','Excel & Analytics, Git & Version Control, JavaScript & TypeScript, Linux System Administration, SQL'),(30,'3601010000000020','Dewi Khairunnisa','Git & Version Control, JavaScript & TypeScript, Linux System Administration'),(31,'3601010000000061','Eko Fitriani','Data Analysis & Tableau, Excel & Analytics, Machine Learning & PyTorch, Python, SQL'),(32,'3601010000000022','Farhan Rahma','Excel & Analytics, Git & Version Control, JavaScript & TypeScript, Linux System Administration, SQL'),(33,'3601010000000091','Hendra Hakim','Git & Version Control, JavaScript & TypeScript, React & Next.js, UI/UX Design & Figma'),(34,'3601010000000086','Intan Aryasatya','Automated Testing (Selenium/Cypress), Git & Version Control, JavaScript & TypeScript'),(35,'3601010000000027','Kevin Aditya','Git & Version Control, PHP & Laravel, SQL'),(36,'3601010000000054','Nabila Hakim','JavaScript & TypeScript, PHP & Laravel, SQL'),(37,'3275010904990008','Nadia Safitri','Public Speaking & Tech Pitch, UI/UX Design & Figma'),(38,'3601010000000030','Nanda Utami','Cybersecurity & Ethical Hacking, Linux System Administration, Python, SQL'),(39,'3601010000000031','Oki Marlina','Public Speaking & Tech Pitch, React & Next.js, UI/UX Design & Figma'),(40,'3601010000000057','Rangga Khairunnisa','Cybersecurity & Ethical Hacking, Linux System Administration, Python, SQL'),(41,'3601010000000074','Salsa Ramadhan','AWS / GCP Cloud Architecture, Docker & Kubernetes, Git & Version Control, Linux System Administration'),(42,'3601010000000034','Salsa Savitri','Excel & Analytics, Machine Learning & PyTorch, Python'),(43,'3601010000000056','Vania Hidayat','AWS / GCP Cloud Architecture, Docker & Kubernetes, Git & Version Control, Linux System Administration'),(44,'3601010000000096','Vania Rahma','Data Analysis & Tableau, Excel & Analytics, Leadership & Agile/Scrum, Public Speaking & Tech Pitch'),(45,'3601010000000038','Wahyu Prasetyo','AWS / GCP Cloud Architecture, Docker & Kubernetes, Git & Version Control, Linux System Administration'),(46,'3601010000000078','Wahyu Wijaya','Data Analysis & Tableau, Excel & Analytics, Leadership & Agile/Scrum, Public Speaking & Tech Pitch'),(47,'3601010000000002','Yoga Kusuma','Excel & Analytics, Git & Version Control, JavaScript & TypeScript, Linux System Administration, SQL');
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
) ENGINE=InnoDB AUTO_INCREMENT=537 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `dim_time`
--

LOCK TABLES `dim_time` WRITE;
/*!40000 ALTER TABLE `dim_time` DISABLE KEYS */;
INSERT INTO `dim_time` VALUES (223,'2025-01-03','Q1',2025),(224,'2025-01-04','Q1',2025),(225,'2025-01-10','Q1',2025),(226,'2025-01-13','Q1',2025),(227,'2025-01-16','Q1',2025),(228,'2025-01-19','Q1',2025),(229,'2025-01-22','Q1',2025),(230,'2025-01-23','Q1',2025),(231,'2025-01-30','Q1',2025),(232,'2025-01-31','Q1',2025),(233,'2025-02-06','Q1',2025),(234,'2025-02-07','Q1',2025),(235,'2025-02-08','Q1',2025),(236,'2025-02-11','Q1',2025),(237,'2025-02-18','Q1',2025),(238,'2025-02-22','Q1',2025),(239,'2025-02-23','Q1',2025),(240,'2025-02-25','Q1',2025),(241,'2025-02-28','Q1',2025),(242,'2025-03-02','Q1',2025),(243,'2025-03-03','Q1',2025),(244,'2025-03-05','Q1',2025),(245,'2025-03-06','Q1',2025),(246,'2025-03-10','Q1',2025),(247,'2025-03-12','Q1',2025),(248,'2025-03-15','Q1',2025),(249,'2025-03-16','Q1',2025),(250,'2025-03-17','Q1',2025),(251,'2025-03-18','Q1',2025),(252,'2025-03-19','Q1',2025),(253,'2025-03-20','Q1',2025),(254,'2025-03-23','Q1',2025),(255,'2025-03-24','Q1',2025),(256,'2025-03-25','Q1',2025),(257,'2025-03-26','Q1',2025),(258,'2025-03-31','Q1',2025),(259,'2025-04-02','Q2',2025),(260,'2025-04-04','Q2',2025),(261,'2025-04-06','Q2',2025),(262,'2025-04-08','Q2',2025),(263,'2025-04-09','Q2',2025),(264,'2025-04-10','Q2',2025),(265,'2025-04-16','Q2',2025),(266,'2025-04-19','Q2',2025),(267,'2025-04-21','Q2',2025),(268,'2025-04-25','Q2',2025),(269,'2025-04-28','Q2',2025),(270,'2025-05-04','Q2',2025),(271,'2025-05-07','Q2',2025),(272,'2025-05-08','Q2',2025),(273,'2025-05-13','Q2',2025),(274,'2025-05-15','Q2',2025),(275,'2025-05-21','Q2',2025),(276,'2025-05-22','Q2',2025),(277,'2025-05-23','Q2',2025),(278,'2025-05-25','Q2',2025),(279,'2025-05-27','Q2',2025),(280,'2025-05-29','Q2',2025),(281,'2025-05-31','Q2',2025),(282,'2025-06-04','Q2',2025),(283,'2025-06-05','Q2',2025),(284,'2025-06-06','Q2',2025),(285,'2025-06-07','Q2',2025),(286,'2025-06-09','Q2',2025),(287,'2025-06-10','Q2',2025),(288,'2025-06-13','Q2',2025),(289,'2025-06-14','Q2',2025),(290,'2025-06-15','Q2',2025),(291,'2025-06-16','Q2',2025),(292,'2025-06-18','Q2',2025),(293,'2025-06-20','Q2',2025),(294,'2025-06-21','Q2',2025),(295,'2025-06-23','Q2',2025),(296,'2025-06-24','Q2',2025),(297,'2025-06-25','Q2',2025),(298,'2025-06-27','Q2',2025),(299,'2025-07-01','Q3',2025),(300,'2025-07-08','Q3',2025),(301,'2025-07-11','Q3',2025),(302,'2025-07-13','Q3',2025),(303,'2025-07-20','Q3',2025),(304,'2025-07-22','Q3',2025),(305,'2025-07-24','Q3',2025),(306,'2025-07-25','Q3',2025),(307,'2025-07-28','Q3',2025),(308,'2025-07-29','Q3',2025),(309,'2025-07-30','Q3',2025),(310,'2025-07-31','Q3',2025),(311,'2025-08-04','Q3',2025),(312,'2025-08-05','Q3',2025),(313,'2025-08-12','Q3',2025),(314,'2025-08-13','Q3',2025),(315,'2025-08-15','Q3',2025),(316,'2025-08-17','Q3',2025),(317,'2025-08-23','Q3',2025),(318,'2025-08-27','Q3',2025),(319,'2025-09-01','Q3',2025),(320,'2025-09-04','Q3',2025),(321,'2025-09-05','Q3',2025),(322,'2025-09-07','Q3',2025),(323,'2025-09-08','Q3',2025),(324,'2025-09-09','Q3',2025),(325,'2025-09-10','Q3',2025),(326,'2025-09-15','Q3',2025),(327,'2025-09-16','Q3',2025),(328,'2025-09-18','Q3',2025),(329,'2025-09-20','Q3',2025),(330,'2025-09-21','Q3',2025),(331,'2025-09-22','Q3',2025),(332,'2025-09-23','Q3',2025),(333,'2025-09-25','Q3',2025),(334,'2025-09-26','Q3',2025),(335,'2025-09-27','Q3',2025),(336,'2025-09-29','Q3',2025),(337,'2025-09-30','Q3',2025),(338,'2025-10-04','Q4',2025),(339,'2025-10-05','Q4',2025),(340,'2025-10-06','Q4',2025),(341,'2025-10-08','Q4',2025),(342,'2025-10-09','Q4',2025),(343,'2025-10-18','Q4',2025),(344,'2025-10-22','Q4',2025),(345,'2025-10-25','Q4',2025),(346,'2025-10-27','Q4',2025),(347,'2025-10-29','Q4',2025),(348,'2025-10-31','Q4',2025),(349,'2025-11-01','Q4',2025),(350,'2025-11-18','Q4',2025),(351,'2025-11-19','Q4',2025),(352,'2025-11-21','Q4',2025),(353,'2025-11-25','Q4',2025),(354,'2025-11-26','Q4',2025),(355,'2025-11-28','Q4',2025),(356,'2025-11-29','Q4',2025),(357,'2025-11-30','Q4',2025),(358,'2025-12-01','Q4',2025),(359,'2025-12-03','Q4',2025),(360,'2025-12-04','Q4',2025),(361,'2025-12-06','Q4',2025),(362,'2025-12-08','Q4',2025),(363,'2025-12-09','Q4',2025),(364,'2025-12-10','Q4',2025),(365,'2025-12-12','Q4',2025),(366,'2025-12-16','Q4',2025),(367,'2025-12-19','Q4',2025),(368,'2025-12-23','Q4',2025),(369,'2025-12-24','Q4',2025),(370,'2025-12-29','Q4',2025),(371,'2025-12-31','Q4',2025),(372,'2026-01-01','Q1',2026),(373,'2026-01-05','Q1',2026),(374,'2026-01-07','Q1',2026),(375,'2026-01-09','Q1',2026),(376,'2026-01-11','Q1',2026),(377,'2026-01-12','Q1',2026),(378,'2026-01-15','Q1',2026),(379,'2026-01-16','Q1',2026),(380,'2026-01-24','Q1',2026),(381,'2026-01-27','Q1',2026),(382,'2026-01-28','Q1',2026),(383,'2026-01-30','Q1',2026),(384,'2026-02-04','Q1',2026),(385,'2026-02-06','Q1',2026),(386,'2026-02-08','Q1',2026),(387,'2026-02-14','Q1',2026),(388,'2026-02-16','Q1',2026),(389,'2026-02-21','Q1',2026),(390,'2026-02-24','Q1',2026),(391,'2026-02-25','Q1',2026),(392,'2026-02-28','Q1',2026),(393,'2026-03-04','Q1',2026),(394,'2026-03-07','Q1',2026),(395,'2026-03-08','Q1',2026),(396,'2026-03-09','Q1',2026),(397,'2026-03-10','Q1',2026),(398,'2026-03-11','Q1',2026),(399,'2026-03-12','Q1',2026),(400,'2026-03-13','Q1',2026),(401,'2026-03-15','Q1',2026),(402,'2026-03-18','Q1',2026),(403,'2026-03-19','Q1',2026),(404,'2026-03-22','Q1',2026),(405,'2026-03-23','Q1',2026),(406,'2026-03-24','Q1',2026),(407,'2026-03-27','Q1',2026),(408,'2026-03-30','Q1',2026),(409,'2026-04-02','Q2',2026),(410,'2026-04-06','Q2',2026),(411,'2026-04-07','Q2',2026),(412,'2026-04-09','Q2',2026),(413,'2026-04-10','Q2',2026),(414,'2026-04-11','Q2',2026),(415,'2026-04-14','Q2',2026),(416,'2026-04-18','Q2',2026),(417,'2026-04-20','Q2',2026),(418,'2026-04-28','Q2',2026),(419,'2026-04-30','Q2',2026),(420,'2026-05-01','Q2',2026),(421,'2026-05-02','Q2',2026),(422,'2026-05-03','Q2',2026),(423,'2026-05-08','Q2',2026),(424,'2026-05-12','Q2',2026),(425,'2026-05-13','Q2',2026),(426,'2026-05-20','Q2',2026),(427,'2026-05-23','Q2',2026),(428,'2026-05-25','Q2',2026),(429,'2026-05-26','Q2',2026),(430,'2026-05-28','Q2',2026),(431,'2026-05-29','Q2',2026),(432,'2026-05-31','Q2',2026),(433,'2026-06-02','Q2',2026),(434,'2026-06-04','Q2',2026),(435,'2026-06-05','Q2',2026),(436,'2026-06-07','Q2',2026),(437,'2026-06-10','Q2',2026),(438,'2026-06-11','Q2',2026),(439,'2026-06-12','Q2',2026),(440,'2026-06-14','Q2',2026),(441,'2026-06-15','Q2',2026),(442,'2026-06-16','Q2',2026),(443,'2026-06-17','Q2',2026),(444,'2026-06-18','Q2',2026),(445,'2026-06-19','Q2',2026),(446,'2026-06-21','Q2',2026),(447,'2026-06-22','Q2',2026),(448,'2026-06-24','Q2',2026),(449,'2026-06-25','Q2',2026),(450,'2026-06-26','Q2',2026),(451,'2026-06-27','Q2',2026),(452,'2026-06-28','Q2',2026),(453,'2026-06-30','Q2',2026),(454,'2026-07-04','Q3',2026),(455,'2026-07-10','Q3',2026),(456,'2026-07-12','Q3',2026),(457,'2026-07-14','Q3',2026),(458,'2026-07-17','Q3',2026),(459,'2026-07-18','Q3',2026),(460,'2026-07-22','Q3',2026),(461,'2026-07-25','Q3',2026),(462,'2026-07-27','Q3',2026),(463,'2026-07-30','Q3',2026),(464,'2026-08-01','Q3',2026),(465,'2026-08-03','Q3',2026),(466,'2026-08-04','Q3',2026),(467,'2026-08-05','Q3',2026),(468,'2026-08-07','Q3',2026),(469,'2026-08-08','Q3',2026),(470,'2026-08-12','Q3',2026),(471,'2026-08-13','Q3',2026),(472,'2026-08-15','Q3',2026),(473,'2026-08-17','Q3',2026),(474,'2026-08-18','Q3',2026),(475,'2026-08-20','Q3',2026),(476,'2026-08-22','Q3',2026),(477,'2026-08-26','Q3',2026),(478,'2026-09-01','Q3',2026),(479,'2026-09-02','Q3',2026),(480,'2026-09-03','Q3',2026),(481,'2026-09-04','Q3',2026),(482,'2026-09-05','Q3',2026),(483,'2026-09-06','Q3',2026),(484,'2026-09-07','Q3',2026),(485,'2026-09-11','Q3',2026),(486,'2026-09-12','Q3',2026),(487,'2026-09-16','Q3',2026),(488,'2026-09-18','Q3',2026),(489,'2026-09-19','Q3',2026),(490,'2026-09-20','Q3',2026),(491,'2026-09-21','Q3',2026),(492,'2026-09-24','Q3',2026),(493,'2026-09-27','Q3',2026),(494,'2026-09-30','Q3',2026),(495,'2026-10-01','Q4',2026),(496,'2026-10-05','Q4',2026),(497,'2026-10-06','Q4',2026),(498,'2026-10-07','Q4',2026),(499,'2026-10-08','Q4',2026),(500,'2026-10-09','Q4',2026),(501,'2026-10-10','Q4',2026),(502,'2026-10-11','Q4',2026),(503,'2026-10-12','Q4',2026),(504,'2026-10-13','Q4',2026),(505,'2026-10-14','Q4',2026),(506,'2026-10-16','Q4',2026),(507,'2026-10-18','Q4',2026),(508,'2026-10-19','Q4',2026),(509,'2026-10-20','Q4',2026),(510,'2026-10-21','Q4',2026),(511,'2026-10-22','Q4',2026),(512,'2026-10-23','Q4',2026),(513,'2026-10-26','Q4',2026),(514,'2026-10-27','Q4',2026),(515,'2026-10-28','Q4',2026),(516,'2026-11-02','Q4',2026),(517,'2026-11-03','Q4',2026),(518,'2026-11-04','Q4',2026),(519,'2026-11-06','Q4',2026),(520,'2026-11-07','Q4',2026),(521,'2026-11-10','Q4',2026),(522,'2026-11-11','Q4',2026),(523,'2026-11-12','Q4',2026),(524,'2026-11-15','Q4',2026),(525,'2026-11-16','Q4',2026),(526,'2026-11-17','Q4',2026),(527,'2026-11-18','Q4',2026),(528,'2026-11-19','Q4',2026),(529,'2026-11-20','Q4',2026),(530,'2026-11-21','Q4',2026),(531,'2026-11-22','Q4',2026),(532,'2026-11-23','Q4',2026),(533,'2026-11-24','Q4',2026),(534,'2026-11-26','Q4',2026),(535,'2026-11-29','Q4',2026),(536,'2026-12-01','Q4',2026);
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
INSERT INTO `fact_complaint` VALUES (68,483,27,1,0),(69,481,26,1,0),(70,241,29,1,0),(71,248,26,1,0),(72,248,28,1,0),(73,250,32,1,0),(74,252,27,1,0),(75,255,31,1,0),(76,256,30,1,0),(77,281,30,1,0),(78,283,27,1,0),(79,286,32,1,0),(80,292,26,1,0),(81,293,31,1,0),(82,295,29,0,1),(83,297,28,1,0),(84,308,27,1,0),(85,317,31,1,0),(86,318,32,1,0),(87,326,30,1,0),(88,327,31,0,1),(89,328,26,1,0),(90,334,28,1,0),(91,335,29,1,0),(92,354,27,1,0),(93,358,32,1,0),(94,361,26,1,0),(95,363,31,1,0),(96,365,28,0,1),(97,366,30,1,0),(98,370,31,1,0),(99,371,29,1,0),(100,371,29,1,0),(101,377,27,1,0),(102,389,29,1,0),(103,396,26,0,1),(104,398,32,1,0),(105,405,31,1,0),(106,406,28,1,0),(107,407,30,1,0),(108,423,32,1,0),(109,424,29,1,0),(110,430,32,1,0),(111,432,27,1,0),(112,442,28,1,0),(113,444,26,1,0),(114,445,30,0,1),(115,446,30,1,0),(116,448,28,1,0),(117,449,31,0,1),(118,453,26,1,0),(119,456,30,0,1),(120,464,32,1,0),(121,464,32,1,0),(122,482,27,1,0),(123,486,31,0,1),(124,487,28,0,1),(125,488,29,1,0),(126,489,26,1,0),(127,490,28,0,1),(128,491,29,1,0),(129,512,29,1,0),(130,513,28,0,1),(131,518,32,1,0),(132,518,26,0,1),(133,524,27,0,1),(134,525,31,1,0),(135,529,29,1,0),(136,533,28,0,1),(137,534,28,0,1),(138,535,30,1,0),(139,536,30,0,1);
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
INSERT INTO `fact_lamaran` VALUES (223,56,32,1,0),(224,56,32,1,0),(225,62,29,1,1),(226,48,26,1,0),(227,58,27,1,0),(228,55,32,1,0),(229,55,32,1,0),(230,67,30,1,0),(231,72,32,1,0),(232,61,28,1,0),(232,69,31,1,0),(233,64,29,1,0),(234,65,30,1,0),(235,45,29,1,0),(236,66,30,1,0),(237,50,26,1,0),(238,70,31,1,1),(240,49,31,1,0),(241,67,30,1,0),(242,71,32,1,0),(243,60,28,1,0),(244,44,28,1,0),(245,53,28,1,0),(247,51,26,1,0),(248,59,27,1,0),(248,68,31,1,0),(249,63,29,1,0),(250,72,32,1,0),(251,42,27,1,1),(252,47,27,1,0),(253,59,27,1,0),(254,54,28,1,0),(255,46,30,1,1),(257,51,26,1,0),(258,57,26,1,0),(259,51,26,1,0),(260,63,29,1,0),(261,58,27,1,0),(262,60,28,1,0),(263,46,30,1,0),(264,54,28,1,0),(265,57,26,1,0),(266,46,30,1,0),(267,49,31,1,0),(268,45,29,1,0),(269,45,29,1,0),(270,56,32,1,0),(270,66,30,1,0),(271,43,26,1,0),(272,50,26,1,0),(273,49,31,1,0),(274,71,32,1,0),(275,61,28,1,0),(276,58,27,1,1),(277,64,29,1,0),(278,55,32,1,0),(279,55,32,1,0),(279,67,30,1,0),(280,48,26,1,0),(280,65,30,1,0),(282,53,28,1,0),(283,42,27,1,0),(283,64,29,1,0),(284,66,30,1,0),(285,71,32,1,0),(287,62,29,1,0),(287,63,29,1,0),(288,62,29,1,0),(289,59,27,1,1),(289,68,31,1,0),(290,72,32,1,0),(291,57,26,1,0),(292,69,31,1,0),(294,47,27,1,0),(295,42,27,1,0),(295,44,28,1,1),(298,70,31,1,0),(299,72,32,1,0),(300,46,30,1,0),(301,45,29,1,0),(301,48,26,1,0),(302,64,29,1,0),(303,55,32,1,0),(304,62,29,1,0),(305,45,29,1,1),(306,42,27,1,0),(307,66,30,1,0),(309,56,32,1,0),(309,71,32,1,0),(310,42,27,1,1),(312,69,31,1,0),(313,47,27,1,1),(313,53,28,1,0),(314,51,26,1,0),(315,59,27,1,0),(316,57,26,1,0),(317,65,30,1,0),(319,70,31,1,0),(320,68,31,1,0),(321,61,28,1,1),(322,49,31,1,0),(323,59,27,1,0),(324,67,30,1,1),(325,66,30,1,0),(329,43,26,1,0),(330,47,27,1,0),(330,58,27,1,0),(331,54,28,1,1),(331,69,31,1,0),(332,58,27,1,1),(333,71,32,1,1),(334,63,29,1,0),(336,50,26,1,0),(337,60,28,1,0),(338,66,30,1,0),(339,54,28,1,0),(340,55,32,1,0),(341,59,27,1,0),(342,47,27,1,0),(343,47,27,1,0),(344,51,26,1,0),(344,62,29,1,0),(345,52,27,1,0),(345,72,32,1,0),(346,68,31,1,0),(347,50,26,1,1),(348,46,30,1,0),(349,58,27,1,0),(349,60,28,1,0),(349,63,29,1,0),(350,67,30,1,0),(351,57,26,1,0),(352,50,26,1,0),(353,43,26,1,0),(353,64,29,1,0),(354,70,31,1,0),(355,61,28,1,0),(356,65,30,1,1),(357,53,28,1,0),(357,71,32,1,1),(359,42,27,1,0),(359,49,31,1,0),(359,56,32,1,0),(360,67,30,1,0),(364,66,30,1,0),(365,68,31,1,0),(367,44,28,1,0),(368,48,26,1,0),(369,69,31,1,0),(370,45,29,1,0),(372,55,32,1,0),(372,69,31,1,0),(373,56,32,1,0),(374,65,30,1,0),(374,67,30,1,0),(375,71,32,1,1),(376,59,27,1,0),(376,70,31,1,0),(377,49,31,1,0),(378,58,27,1,0),(380,57,26,1,0),(381,60,28,1,0),(382,57,26,1,0),(383,64,29,1,0),(384,48,26,1,0),(384,51,26,1,0),(385,50,26,2,0),(385,72,32,1,0),(386,58,27,1,0),(386,61,28,1,0),(387,54,28,1,0),(388,59,27,1,0),(388,68,31,1,0),(390,45,29,1,0),(390,62,29,1,0),(391,56,32,1,1),(392,51,26,1,0),(393,63,29,1,0),(394,49,31,1,1),(395,65,30,1,0),(397,61,28,1,0),(397,66,30,1,0),(399,47,27,1,0),(400,42,27,1,0),(401,46,30,1,0),(403,42,27,1,1),(403,63,29,1,0),(404,53,28,1,0),(406,62,29,1,0),(408,46,30,1,1),(409,63,29,1,0),(409,66,30,1,0),(410,43,26,1,1),(410,65,30,1,0),(411,72,32,1,0),(412,45,29,1,1),(413,68,31,1,0),(414,56,32,1,0),(415,46,30,1,0),(416,62,29,1,1),(417,43,26,1,1),(417,47,27,1,0),(418,53,28,1,0),(418,64,29,1,0),(419,49,31,1,0),(420,72,32,1,1),(421,67,30,1,1),(422,45,29,1,0),(425,53,28,1,0),(425,55,32,1,0),(425,71,32,1,0),(426,48,26,1,0),(427,54,28,1,0),(428,61,28,1,1),(429,58,27,1,0),(431,47,27,1,0),(431,52,27,1,0),(433,70,31,1,0),(434,70,31,1,1),(435,66,30,1,0),(436,58,27,1,0),(436,62,29,1,0),(437,65,30,1,0),(438,60,28,1,0),(439,46,30,1,0),(440,69,31,1,0),(443,61,28,1,0),(443,69,31,1,1),(444,48,26,1,0),(444,59,27,1,1),(445,68,31,1,1),(447,57,26,1,0),(448,42,27,1,0),(450,50,26,1,1),(450,60,28,1,0),(451,50,26,1,1),(454,67,30,1,0),(455,56,32,1,0),(456,54,28,1,0),(457,43,26,1,0),(457,60,28,1,0),(458,66,30,1,0),(459,45,29,1,0),(460,42,27,1,0),(462,53,28,1,0),(463,55,32,1,0),(463,63,29,1,0),(464,52,27,1,0),(465,46,30,1,0),(466,57,26,1,0),(466,61,28,1,0),(467,50,26,1,0),(468,49,31,1,1),(469,64,29,1,0),(470,51,26,1,0),(471,59,27,1,0),(471,69,31,1,1),(472,50,26,1,0),(473,46,30,1,1),(473,72,32,1,0),(474,49,31,1,0),(475,50,26,1,0),(476,56,32,1,0),(478,42,27,1,1),(479,42,27,1,0),(479,48,26,1,0),(479,64,29,1,0),(480,43,26,1,0),(480,47,27,1,0),(481,49,31,1,0),(482,44,28,1,0),(483,48,26,1,0),(484,48,26,1,0),(484,59,27,1,0),(485,65,30,1,0),(486,60,28,1,1),(486,62,29,1,0),(486,65,30,1,1),(488,58,27,1,1),(489,50,26,1,0),(490,71,32,1,0),(492,68,31,1,0),(493,69,31,1,0),(494,45,29,1,0),(494,70,31,1,0),(495,56,32,1,0),(496,62,29,1,0),(497,50,26,1,0),(498,42,27,1,0),(498,72,32,1,0),(499,69,31,1,0),(500,58,27,1,0),(501,68,31,1,0),(502,44,28,1,0),(503,42,27,1,0),(503,47,27,1,0),(503,60,28,1,0),(504,46,30,1,0),(504,59,27,1,0),(505,58,27,1,0),(506,60,28,1,0),(507,51,26,1,1),(507,62,29,1,0),(507,64,29,1,0),(508,68,31,1,0),(509,55,32,1,0),(509,61,28,1,0),(510,43,26,1,0),(511,71,32,1,0),(515,46,30,1,0),(515,56,32,1,0),(517,54,28,1,0),(519,49,31,1,0),(520,48,26,1,0),(520,49,31,1,0),(520,59,27,1,0),(520,67,30,1,0),(521,50,26,1,0),(522,66,30,1,0),(523,65,30,1,0),(524,57,26,1,0),(525,48,26,1,0),(525,63,29,1,0),(526,54,28,1,0),(526,70,31,1,0),(527,44,28,1,0),(527,45,29,1,0),(528,47,27,1,0),(528,61,28,1,0),(530,55,32,1,0),(530,57,26,1,0),(531,65,30,1,0),(532,66,30,1,0);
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
INSERT INTO `fact_talent_pool` VALUES (26,42,477,0,0.00),(26,43,477,0,0.00),(26,44,477,1,25.00),(26,45,477,0,0.00),(26,46,477,1,50.00),(26,47,477,0,0.00),(26,48,477,0,0.00),(26,49,477,0,0.00),(26,50,477,1,33.33),(26,51,477,1,33.33),(26,52,477,0,0.00),(26,54,477,0,0.00),(26,55,477,2,66.67),(26,56,477,0,0.00),(26,57,477,1,50.00),(26,58,477,1,33.33),(26,59,477,0,0.00),(26,60,477,0,0.00),(26,61,477,1,50.00),(26,62,477,0,0.00),(26,63,477,1,50.00),(26,64,477,0,0.00),(26,65,477,1,50.00),(26,66,477,2,100.00),(26,67,477,0,0.00),(26,68,477,0,0.00),(26,69,477,1,50.00),(26,70,477,1,50.00),(26,71,477,1,50.00),(26,72,477,1,50.00),(27,42,239,1,20.00),(27,43,239,2,50.00),(27,44,239,0,0.00),(27,45,239,1,33.33),(27,46,239,0,0.00),(27,47,239,1,33.33),(27,48,239,1,33.33),(27,49,239,3,100.00),(27,50,239,1,33.33),(27,51,239,1,33.33),(27,52,239,1,33.33),(27,54,239,0,0.00),(27,55,239,0,0.00),(27,56,239,1,33.33),(27,57,239,1,50.00),(27,58,239,1,33.33),(27,59,239,1,50.00),(27,60,239,0,0.00),(27,61,239,0,0.00),(27,62,239,0,0.00),(27,63,239,0,0.00),(27,64,239,0,0.00),(27,65,239,0,0.00),(27,66,239,0,0.00),(27,67,239,0,0.00),(27,68,239,2,100.00),(27,69,239,1,50.00),(27,70,239,1,50.00),(27,71,239,0,0.00),(27,72,239,0,0.00),(28,42,441,0,0.00),(28,43,441,0,0.00),(28,44,441,0,0.00),(28,45,441,0,0.00),(28,46,441,2,100.00),(28,47,441,0,0.00),(28,48,441,0,0.00),(28,49,441,0,0.00),(28,50,441,0,0.00),(28,51,441,1,33.33),(28,52,441,0,0.00),(28,54,441,0,0.00),(28,55,441,1,33.33),(28,56,441,0,0.00),(28,57,441,0,0.00),(28,58,441,0,0.00),(28,59,441,0,0.00),(28,60,441,0,0.00),(28,61,441,0,0.00),(28,62,441,0,0.00),(28,63,441,0,0.00),(28,64,441,0,0.00),(28,65,441,2,100.00),(28,66,441,1,50.00),(28,67,441,1,100.00),(28,68,441,0,0.00),(28,69,441,0,0.00),(28,70,441,0,0.00),(28,71,441,0,0.00),(28,72,441,1,50.00),(29,42,295,2,40.00),(29,43,295,2,50.00),(29,44,295,2,50.00),(29,45,295,2,66.67),(29,46,295,0,0.00),(29,47,295,1,33.33),(29,48,295,1,33.33),(29,49,295,2,66.67),(29,50,295,1,33.33),(29,51,295,2,66.67),(29,52,295,1,33.33),(29,54,295,1,100.00),(29,55,295,1,33.33),(29,56,295,2,66.67),(29,57,295,2,100.00),(29,58,295,1,33.33),(29,59,295,2,100.00),(29,60,295,1,50.00),(29,61,295,1,50.00),(29,62,295,1,50.00),(29,63,295,0,0.00),(29,64,295,1,50.00),(29,65,295,0,0.00),(29,66,295,0,0.00),(29,67,295,0,0.00),(29,68,295,1,50.00),(29,69,295,0,0.00),(29,70,295,1,50.00),(29,71,295,1,50.00),(29,72,295,1,50.00),(30,42,362,0,0.00),(30,43,362,1,25.00),(30,44,362,2,50.00),(30,45,362,1,33.33),(30,46,362,0,0.00),(30,47,362,0,0.00),(30,48,362,1,33.33),(30,49,362,1,33.33),(30,50,362,0,0.00),(30,51,362,2,66.67),(30,52,362,0,0.00),(30,54,362,1,100.00),(30,55,362,0,0.00),(30,56,362,0,0.00),(30,57,362,2,100.00),(30,58,362,0,0.00),(30,59,362,0,0.00),(30,60,362,1,50.00),(30,61,362,1,50.00),(30,62,362,1,50.00),(30,63,362,0,0.00),(30,64,362,1,50.00),(30,65,362,0,0.00),(30,66,362,0,0.00),(30,67,362,0,0.00),(30,68,362,0,0.00),(30,69,362,0,0.00),(30,70,362,1,50.00),(30,71,362,0,0.00),(30,72,362,0,0.00),(31,42,311,5,100.00),(31,43,311,1,25.00),(31,44,311,0,0.00),(31,45,311,1,33.33),(31,46,311,0,0.00),(31,47,311,3,100.00),(31,48,311,0,0.00),(31,49,311,1,33.33),(31,50,311,2,66.67),(31,51,311,0,0.00),(31,52,311,3,100.00),(31,54,311,0,0.00),(31,55,311,1,33.33),(31,56,311,3,100.00),(31,57,311,0,0.00),(31,58,311,2,66.67),(31,59,311,2,100.00),(31,60,311,0,0.00),(31,61,311,0,0.00),(31,62,311,0,0.00),(31,63,311,0,0.00),(31,64,311,0,0.00),(31,65,311,0,0.00),(31,66,311,0,0.00),(31,67,311,0,0.00),(31,68,311,1,50.00),(31,69,311,0,0.00),(31,70,311,0,0.00),(31,71,311,1,50.00),(31,72,311,1,50.00),(32,42,364,2,40.00),(32,43,364,2,50.00),(32,44,364,2,50.00),(32,45,364,2,66.67),(32,46,364,0,0.00),(32,47,364,1,33.33),(32,48,364,1,33.33),(32,49,364,2,66.67),(32,50,364,1,33.33),(32,51,364,2,66.67),(32,52,364,1,33.33),(32,54,364,1,100.00),(32,55,364,1,33.33),(32,56,364,2,66.67),(32,57,364,2,100.00),(32,58,364,1,33.33),(32,59,364,2,100.00),(32,60,364,1,50.00),(32,61,364,1,50.00),(32,62,364,1,50.00),(32,63,364,0,0.00),(32,64,364,1,50.00),(32,65,364,0,0.00),(32,66,364,0,0.00),(32,67,364,0,0.00),(32,68,364,1,50.00),(32,69,364,0,0.00),(32,70,364,1,50.00),(32,71,364,1,50.00),(32,72,364,1,50.00),(33,42,452,0,0.00),(33,43,452,1,25.00),(33,44,452,1,25.00),(33,45,452,0,0.00),(33,46,452,1,50.00),(33,47,452,0,0.00),(33,48,452,1,33.33),(33,49,452,1,33.33),(33,50,452,0,0.00),(33,51,452,3,100.00),(33,52,452,0,0.00),(33,54,452,0,0.00),(33,55,452,0,0.00),(33,56,452,0,0.00),(33,57,452,2,100.00),(33,58,452,0,0.00),(33,59,452,0,0.00),(33,60,452,0,0.00),(33,61,452,0,0.00),(33,62,452,0,0.00),(33,63,452,0,0.00),(33,64,452,0,0.00),(33,65,452,1,50.00),(33,66,452,0,0.00),(33,67,452,1,100.00),(33,68,452,0,0.00),(33,69,452,0,0.00),(33,70,452,1,50.00),(33,71,452,0,0.00),(33,72,452,0,0.00),(34,42,389,0,0.00),(34,43,389,1,25.00),(34,44,389,1,25.00),(34,45,389,0,0.00),(34,46,389,0,0.00),(34,47,389,0,0.00),(34,48,389,1,33.33),(34,49,389,2,66.67),(34,50,389,0,0.00),(34,51,389,2,66.67),(34,52,389,0,0.00),(34,54,389,0,0.00),(34,55,389,0,0.00),(34,56,389,0,0.00),(34,57,389,2,100.00),(34,58,389,0,0.00),(34,59,389,0,0.00),(34,60,389,0,0.00),(34,61,389,0,0.00),(34,62,389,0,0.00),(34,63,389,0,0.00),(34,64,389,0,0.00),(34,65,389,0,0.00),(34,66,389,0,0.00),(34,67,389,0,0.00),(34,68,389,1,50.00),(34,69,389,1,50.00),(34,70,389,2,100.00),(34,71,389,0,0.00),(34,72,389,0,0.00),(35,42,514,1,20.00),(35,43,514,2,50.00),(35,44,514,1,25.00),(35,45,514,1,33.33),(35,46,514,0,0.00),(35,47,514,1,33.33),(35,48,514,1,33.33),(35,49,514,1,33.33),(35,50,514,1,33.33),(35,51,514,1,33.33),(35,52,514,1,33.33),(35,54,514,0,0.00),(35,55,514,0,0.00),(35,56,514,1,33.33),(35,57,514,1,50.00),(35,58,514,1,33.33),(35,59,514,1,50.00),(35,60,514,0,0.00),(35,61,514,0,0.00),(35,62,514,0,0.00),(35,63,514,0,0.00),(35,64,514,0,0.00),(35,65,514,0,0.00),(35,66,514,0,0.00),(35,67,514,0,0.00),(35,68,514,1,50.00),(35,69,514,0,0.00),(35,70,514,1,50.00),(35,71,514,0,0.00),(35,72,514,0,0.00),(36,42,304,1,20.00),(36,43,304,3,75.00),(36,44,304,0,0.00),(36,45,304,1,33.33),(36,46,304,0,0.00),(36,47,304,1,33.33),(36,48,304,2,66.67),(36,49,304,2,66.67),(36,50,304,1,33.33),(36,51,304,1,33.33),(36,52,304,1,33.33),(36,54,304,0,0.00),(36,55,304,0,0.00),(36,56,304,1,33.33),(36,57,304,1,50.00),(36,58,304,1,33.33),(36,59,304,1,50.00),(36,60,304,0,0.00),(36,61,304,0,0.00),(36,62,304,0,0.00),(36,63,304,0,0.00),(36,64,304,0,0.00),(36,65,304,0,0.00),(36,66,304,0,0.00),(36,67,304,0,0.00),(36,68,304,1,50.00),(36,69,304,0,0.00),(36,70,304,0,0.00),(36,71,304,0,0.00),(36,72,304,0,0.00),(37,42,478,0,0.00),(37,43,478,0,0.00),(37,44,478,0,0.00),(37,45,478,0,0.00),(37,46,478,2,100.00),(37,47,478,0,0.00),(37,48,478,0,0.00),(37,49,478,0,0.00),(37,50,478,0,0.00),(37,51,478,0,0.00),(37,52,478,0,0.00),(37,54,478,0,0.00),(37,55,478,1,33.33),(37,56,478,0,0.00),(37,57,478,0,0.00),(37,58,478,0,0.00),(37,59,478,0,0.00),(37,60,478,0,0.00),(37,61,478,0,0.00),(37,62,478,0,0.00),(37,63,478,0,0.00),(37,64,478,0,0.00),(37,65,478,2,100.00),(37,66,478,1,50.00),(37,67,478,1,100.00),(37,68,478,0,0.00),(37,69,478,0,0.00),(37,70,478,0,0.00),(37,71,478,0,0.00),(37,72,478,1,50.00),(38,42,296,2,40.00),(38,43,296,1,25.00),(38,44,296,1,25.00),(38,45,296,3,100.00),(38,46,296,0,0.00),(38,47,296,2,66.67),(38,48,296,0,0.00),(38,49,296,1,33.33),(38,50,296,2,66.67),(38,51,296,0,0.00),(38,52,296,2,66.67),(38,54,296,1,100.00),(38,55,296,0,0.00),(38,56,296,1,33.33),(38,57,296,0,0.00),(38,58,296,2,66.67),(38,59,296,1,50.00),(38,60,296,1,50.00),(38,61,296,1,50.00),(38,62,296,2,100.00),(38,63,296,1,50.00),(38,64,296,2,100.00),(38,65,296,0,0.00),(38,66,296,0,0.00),(38,67,296,0,0.00),(38,68,296,1,50.00),(38,69,296,0,0.00),(38,70,296,0,0.00),(38,71,296,0,0.00),(38,72,296,0,0.00),(39,42,467,0,0.00),(39,43,467,0,0.00),(39,44,467,0,0.00),(39,45,467,0,0.00),(39,46,467,2,100.00),(39,47,467,0,0.00),(39,48,467,0,0.00),(39,49,467,0,0.00),(39,50,467,0,0.00),(39,51,467,1,33.33),(39,52,467,0,0.00),(39,54,467,0,0.00),(39,55,467,1,33.33),(39,56,467,0,0.00),(39,57,467,0,0.00),(39,58,467,0,0.00),(39,59,467,0,0.00),(39,60,467,0,0.00),(39,61,467,0,0.00),(39,62,467,0,0.00),(39,63,467,0,0.00),(39,64,467,0,0.00),(39,65,467,2,100.00),(39,66,467,1,50.00),(39,67,467,1,100.00),(39,68,467,0,0.00),(39,69,467,0,0.00),(39,70,467,0,0.00),(39,71,467,0,0.00),(39,72,467,1,50.00),(40,42,491,2,40.00),(40,43,491,1,25.00),(40,44,491,1,25.00),(40,45,491,3,100.00),(40,46,491,0,0.00),(40,47,491,2,66.67),(40,48,491,0,0.00),(40,49,491,1,33.33),(40,50,491,2,66.67),(40,51,491,0,0.00),(40,52,491,2,66.67),(40,54,491,1,100.00),(40,55,491,0,0.00),(40,56,491,1,33.33),(40,57,491,0,0.00),(40,58,491,2,66.67),(40,59,491,1,50.00),(40,60,491,1,50.00),(40,61,491,1,50.00),(40,62,491,2,100.00),(40,63,491,1,50.00),(40,64,491,2,100.00),(40,65,491,0,0.00),(40,66,491,0,0.00),(40,67,491,0,0.00),(40,68,491,1,50.00),(40,69,491,0,0.00),(40,70,491,0,0.00),(40,71,491,0,0.00),(40,72,491,0,0.00),(41,42,246,0,0.00),(41,43,246,0,0.00),(41,44,246,4,100.00),(41,45,246,1,33.33),(41,46,246,0,0.00),(41,47,246,0,0.00),(41,48,246,0,0.00),(41,49,246,0,0.00),(41,50,246,0,0.00),(41,51,246,1,33.33),(41,52,246,0,0.00),(41,54,246,1,100.00),(41,55,246,0,0.00),(41,56,246,0,0.00),(41,57,246,1,50.00),(41,58,246,0,0.00),(41,59,246,0,0.00),(41,60,246,2,100.00),(41,61,246,1,50.00),(41,62,246,1,50.00),(41,63,246,0,0.00),(41,64,246,1,50.00),(41,65,246,0,0.00),(41,66,246,0,0.00),(41,67,246,0,0.00),(41,68,246,0,0.00),(41,69,246,0,0.00),(41,70,246,1,50.00),(41,71,246,0,0.00),(41,72,246,0,0.00),(42,42,516,3,60.00),(42,43,516,0,0.00),(42,44,516,0,0.00),(42,45,516,0,0.00),(42,46,516,0,0.00),(42,47,516,2,66.67),(42,48,516,0,0.00),(42,49,516,0,0.00),(42,50,516,1,33.33),(42,51,516,0,0.00),(42,52,516,2,66.67),(42,54,516,0,0.00),(42,55,516,1,33.33),(42,56,516,1,33.33),(42,57,516,0,0.00),(42,58,516,1,33.33),(42,59,516,1,50.00),(42,60,516,0,0.00),(42,61,516,0,0.00),(42,62,516,0,0.00),(42,63,516,0,0.00),(42,64,516,0,0.00),(42,65,516,0,0.00),(42,66,516,0,0.00),(42,67,516,0,0.00),(42,68,516,0,0.00),(42,69,516,0,0.00),(42,70,516,0,0.00),(42,71,516,1,50.00),(42,72,516,1,50.00),(43,42,402,0,0.00),(43,43,402,0,0.00),(43,44,402,4,100.00),(43,45,402,1,33.33),(43,46,402,0,0.00),(43,47,402,0,0.00),(43,48,402,0,0.00),(43,49,402,0,0.00),(43,50,402,0,0.00),(43,51,402,1,33.33),(43,52,402,0,0.00),(43,54,402,1,100.00),(43,55,402,0,0.00),(43,56,402,0,0.00),(43,57,402,1,50.00),(43,58,402,0,0.00),(43,59,402,0,0.00),(43,60,402,2,100.00),(43,61,402,1,50.00),(43,62,402,1,50.00),(43,63,402,0,0.00),(43,64,402,1,50.00),(43,65,402,0,0.00),(43,66,402,0,0.00),(43,67,402,0,0.00),(43,68,402,0,0.00),(43,69,402,0,0.00),(43,70,402,1,50.00),(43,71,402,0,0.00),(43,72,402,0,0.00),(44,42,337,2,40.00),(44,43,337,0,0.00),(44,44,337,0,0.00),(44,45,337,0,0.00),(44,46,337,1,50.00),(44,47,337,0,0.00),(44,48,337,0,0.00),(44,49,337,0,0.00),(44,50,337,1,33.33),(44,51,337,0,0.00),(44,52,337,0,0.00),(44,54,337,0,0.00),(44,55,337,3,100.00),(44,56,337,2,66.67),(44,57,337,0,0.00),(44,58,337,1,33.33),(44,59,337,1,50.00),(44,60,337,0,0.00),(44,61,337,1,50.00),(44,62,337,0,0.00),(44,63,337,1,50.00),(44,64,337,0,0.00),(44,65,337,1,50.00),(44,66,337,2,100.00),(44,67,337,0,0.00),(44,68,337,0,0.00),(44,69,337,1,50.00),(44,70,337,0,0.00),(44,71,337,2,100.00),(44,72,337,2,100.00),(45,42,255,0,0.00),(45,43,255,0,0.00),(45,44,255,4,100.00),(45,45,255,1,33.33),(45,46,255,0,0.00),(45,47,255,0,0.00),(45,48,255,0,0.00),(45,49,255,0,0.00),(45,50,255,0,0.00),(45,51,255,1,33.33),(45,52,255,0,0.00),(45,54,255,1,100.00),(45,55,255,0,0.00),(45,56,255,0,0.00),(45,57,255,1,50.00),(45,58,255,0,0.00),(45,59,255,0,0.00),(45,60,255,2,100.00),(45,61,255,1,50.00),(45,62,255,1,50.00),(45,63,255,0,0.00),(45,64,255,1,50.00),(45,65,255,0,0.00),(45,66,255,0,0.00),(45,67,255,0,0.00),(45,68,255,0,0.00),(45,69,255,0,0.00),(45,70,255,1,50.00),(45,71,255,0,0.00),(45,72,255,0,0.00),(46,42,461,2,40.00),(46,43,461,0,0.00),(46,44,461,0,0.00),(46,45,461,0,0.00),(46,46,461,1,50.00),(46,47,461,0,0.00),(46,48,461,0,0.00),(46,49,461,0,0.00),(46,50,461,1,33.33),(46,51,461,0,0.00),(46,52,461,0,0.00),(46,54,461,0,0.00),(46,55,461,3,100.00),(46,56,461,2,66.67),(46,57,461,0,0.00),(46,58,461,1,33.33),(46,59,461,1,50.00),(46,60,461,0,0.00),(46,61,461,1,50.00),(46,62,461,0,0.00),(46,63,461,1,50.00),(46,64,461,0,0.00),(46,65,461,1,50.00),(46,66,461,2,100.00),(46,67,461,0,0.00),(46,68,461,0,0.00),(46,69,461,1,50.00),(46,70,461,0,0.00),(46,71,461,2,100.00),(46,72,461,2,100.00),(47,42,379,2,40.00),(47,43,379,2,50.00),(47,44,379,2,50.00),(47,45,379,2,66.67),(47,46,379,0,0.00),(47,47,379,1,33.33),(47,48,379,1,33.33),(47,49,379,2,66.67),(47,50,379,1,33.33),(47,51,379,2,66.67),(47,52,379,1,33.33),(47,54,379,1,100.00),(47,55,379,1,33.33),(47,56,379,2,66.67),(47,57,379,2,100.00),(47,58,379,1,33.33),(47,59,379,2,100.00),(47,60,379,1,50.00),(47,61,379,1,50.00),(47,62,379,1,50.00),(47,63,379,0,0.00),(47,64,379,1,50.00),(47,65,379,0,0.00),(47,66,379,0,0.00),(47,67,379,0,0.00),(47,68,379,1,50.00),(47,69,379,0,0.00),(47,70,379,1,50.00),(47,71,379,1,50.00),(47,72,379,1,50.00);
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

-- Dump completed on 2026-12-09 13:00:40
