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
) ENGINE=InnoDB AUTO_INCREMENT=214 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `dim_complaint`
--

LOCK TABLES `dim_complaint` WRITE;
/*!40000 ALTER TABLE `dim_complaint` DISABLE KEYS */;
INSERT INTO `dim_complaint` VALUES (140,1,'3201012008980002','Siti Rahmawati','Interview Schedule','Solved'),(141,2,'3175030401970004','Rizky Fadillah','Pendaftaran','Solved'),(142,108,'3601010000000015','Teguh Saputra','Interview Schedule','Solved'),(143,109,'3601010000000052','Laila Saputra','Interview Schedule','Solved'),(144,110,'3601010000000056','Vania Hidayat','Website & Teknis','Solved'),(145,111,'3601010000000010','Sarah Lestari','Website & Teknis','Solved'),(146,112,'3601010000000014','Nabila Pratama','Proses Seleksi','Solved'),(147,113,'3601010000000029','Mira Maharani','Pendaftaran','Solved'),(148,114,'3601010000000067','Kevin Utami','Proses Seleksi','Solved'),(149,115,'3601010000000058','Citra Maulana','Interview Schedule','Solved'),(150,116,'3601010000000042','Yoga Setiawan','Interview Schedule','Solved'),(151,117,'3601010000000078','Wahyu Wijaya','Pendaftaran','Solved'),(152,118,'3601010000000015','Teguh Saputra','Lainnya','Solved'),(153,119,'3601010000000086','Intan Aryasatya','Proses Seleksi','Solved'),(154,120,'3601010000000005','Fajar Setiawan','Website & Teknis','Not Solved'),(155,121,'3601010000000075','Tio Prasetyo','Proses Seleksi','Solved'),(156,122,'3601010000000061','Eko Fitriani','Lainnya','Solved'),(157,123,'3601010000000060','Dewi Nugroho','Interview Schedule','Solved'),(158,124,'3601010000000001','Rina Marlina','Proses Seleksi','Solved'),(159,125,'3601010000000090','Sarah Larasati','Website & Teknis','Solved'),(160,126,'3601010000000060','Dewi Nugroho','Lainnya','Not Solved'),(161,127,'3601010000000004','Putri Savitri','Website & Teknis','Solved'),(162,128,'3601010000000018','Citra Wibowo','Interview Schedule','Solved'),(163,129,'3601010000000096','Vania Rahma','Proses Seleksi','Solved'),(164,130,'3601010000000094','Nabila Khairunnisa','Website & Teknis','Solved'),(165,131,'3601010000000064','Hafiz Aditya','Interview Schedule','Solved'),(166,132,'3601010000000011','Hendra Wijaya','Pendaftaran','Solved'),(167,133,'3601010000000020','Dewi Khairunnisa','Website & Teknis','Solved'),(168,134,'3601010000000096','Vania Rahma','Lainnya','Not Solved'),(169,135,'3601010000000074','Salsa Ramadhan','Proses Seleksi','Solved'),(170,136,'3601010000000041','Rina Savitri','Pendaftaran','Solved'),(171,137,'3601010000000093','Galih Hidayat','Interview Schedule','Solved'),(172,138,'3601010000000093','Galih Hidayat','Interview Schedule','Solved'),(173,139,'3601010000000002','Yoga Kusuma','Pendaftaran','Solved'),(174,140,'3601010000000006','Intan Permata','Lainnya','Solved'),(175,141,'3601010000000056','Vania Hidayat','Proses Seleksi','Not Solved'),(176,142,'3601010000000068','Lutfi Marlina','Website & Teknis','Solved'),(177,143,'3601010000000059','Bima Rahma','Proses Seleksi','Solved'),(178,144,'3601010000000056','Vania Hidayat','Website & Teknis','Solved'),(179,145,'3601010000000058','Citra Maulana','Interview Schedule','Solved'),(180,146,'3601010000000006','Intan Permata','Website & Teknis','Solved'),(181,147,'3601010000000014','Nabila Pratama','Website & Teknis','Solved'),(182,148,'3601010000000004','Putri Savitri','Proses Seleksi','Solved'),(183,149,'3601010000000058','Citra Maulana','Proses Seleksi','Solved'),(184,150,'3601010000000074','Salsa Ramadhan','Interview Schedule','Solved'),(185,151,'3601010000000054','Nabila Hakim','Interview Schedule','Solved'),(186,152,'3601010000000058','Citra Maulana','Lainnya','Not Solved'),(187,153,'3601010000000028','Lutfi Amelia','Interview Schedule','Solved'),(188,154,'3601010000000091','Hendra Hakim','Pendaftaran','Solved'),(189,155,'3601010000000033','Reza Santoso','Interview Schedule','Not Solved'),(190,156,'3601010000000045','Fajar Prasetyo','Proses Seleksi','Solved'),(191,157,'3601010000000013','Galih Gunawan','Website & Teknis','Not Solved'),(192,158,'3601010000000031','Oki Marlina','Pendaftaran','Solved'),(193,159,'3601010000000031','Oki Marlina','Interview Schedule','Solved'),(194,160,'3601010000000031','Oki Marlina','Interview Schedule','Solved'),(195,161,'3601010000000075','Tio Prasetyo','Lainnya','Not Solved'),(196,162,'3601010000000051','Hendra Pratama','Proses Seleksi','Not Solved'),(197,163,'3601010000000021','Eko Maulana','Pendaftaran','Solved'),(198,164,'3601010000000046','Intan Putra','Website & Teknis','Solved'),(199,165,'3601010000000078','Wahyu Wijaya','Proses Seleksi','Not Solved'),(200,166,'3601010000000021','Eko Maulana','Proses Seleksi','Solved'),(201,167,'3601010000000034','Salsa Savitri','Website & Teknis','Solved'),(202,168,'3601010000000037','Vira Ramadhan','Interview Schedule','Not Solved'),(203,169,'3601010000000045','Fajar Prasetyo','Lainnya','Solved'),(204,170,'3601010000000083','Dimas Putra','Proses Seleksi','Not Solved'),(205,171,'3601010000000016','Vania Larasati','Website & Teknis','Not Solved'),(206,172,'3601010000000073','Reza Permata','Website & Teknis','Solved'),(207,173,'3601010000000034','Salsa Savitri','Proses Seleksi','Solved'),(208,174,'3601010000000056','Vania Hidayat','Website & Teknis','Not Solved'),(209,175,'3601010000000029','Mira Maharani','Proses Seleksi','Not Solved'),(210,176,'3601010000000084','Putri Lestari','Interview Schedule','Solved'),(211,177,'3601010000000052','Laila Saputra','Pendaftaran','Not Solved'),(212,178,'3201011505990001','Budi Santoso','Website & Teknis','Not Solved'),(213,179,'3201011505990001','Budi Santoso','Proses Seleksi','Not Solved');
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
) ENGINE=InnoDB AUTO_INCREMENT=41 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `dim_divisi`
--

LOCK TABLES `dim_divisi` WRITE;
/*!40000 ALTER TABLE `dim_divisi` DISABLE KEYS */;
INSERT INTO `dim_divisi` VALUES (33,NULL,'Belum ditentukan'),(34,1,'Software Engineering'),(35,2,'Data Science & AI'),(36,3,'Cloud Infrastructure & DevOps'),(37,4,'Cybersecurity & Compliance'),(38,5,'Product Management & UI/UX'),(39,6,'Quality Assurance & Testing'),(40,7,'Tech Talent & People Operations');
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
) ENGINE=InnoDB AUTO_INCREMENT=104 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `dim_job`
--

LOCK TABLES `dim_job` WRITE;
/*!40000 ALTER TABLE `dim_job` DISABLE KEYS */;
INSERT INTO `dim_job` VALUES (73,1,'Data Analyst','Kerja','Data Science & AI','Data Analysis & Tableau, Excel & Analytics, Machine Learning & PyTorch, Python, SQL'),(74,2,'Senior Backend Engineer','Kerja','Software Engineering','JavaScript & TypeScript, MySQL & PostgreSQL, PHP & Laravel, SQL'),(75,3,'Cloud DevOps Specialist','Kerja','Cloud Infrastructure & DevOps','AWS / GCP Cloud Architecture, Docker & Kubernetes, Git & Version Control, Linux System Administration'),(76,4,'Cyber Security Analyst','Kerja','Cybersecurity & Compliance','Cybersecurity & Ethical Hacking, Linux System Administration, SQL'),(77,5,'UI/UX Product Designer','Kerja','Product Management & UI/UX','Public Speaking & Tech Pitch, UI/UX Design & Figma'),(78,6,'Internship Data Science & AI','Magang','Data Science & AI','Machine Learning & PyTorch, Python, SQL'),(79,7,'Internship Web Developer','Magang','Software Engineering','JavaScript & TypeScript, MySQL & PostgreSQL, PHP & Laravel'),(80,8,'QA Automation Engineer','Kerja','Quality Assurance & Testing','Automated Testing (Selenium/Cypress), JavaScript & TypeScript, SQL'),(81,9,'Management Trainee - IT Leadership','Management Trainee','Software Engineering','Leadership & Agile/Scrum, Python, SQL'),(82,10,'Mobile Application Developer','Kerja','Software Engineering','Git & Version Control, JavaScript & TypeScript, React & Next.js'),(83,11,'AI & Machine Learning Specialist','Kerja','Data Science & AI','Machine Learning & PyTorch, Python, SQL'),(84,12,'IT Support & System Administrator','Kerja','Cloud Infrastructure & DevOps','Git & Version Control, Linux System Administration'),(85,13,'PKL IT Support & Jaringan','PKL','Cloud Infrastructure & DevOps','Linux System Administration'),(86,34,'Talent Acquisition Specialist','Kerja','Tech Talent & People Operations','Excel & Analytics, Leadership & Agile/Scrum, Public Speaking & Tech Pitch'),(87,35,'Internship People Analytics','Magang','Tech Talent & People Operations','Data Analysis & Tableau, Excel & Analytics, SQL'),(88,36,'PKL Web Developer Junior','PKL','Software Engineering','Git & Version Control, JavaScript & TypeScript'),(89,37,'Management Trainee - Data & AI','Management Trainee','Data Science & AI','Leadership & Agile/Scrum, Python, SQL'),(90,38,'PKL Data Entry & Analisis','PKL','Data Science & AI','Excel & Analytics, SQL'),(91,39,'Internship Cloud Engineer','Magang','Cloud Infrastructure & DevOps','Docker & Kubernetes, Linux System Administration'),(92,40,'Management Trainee - Cloud Operations','Management Trainee','Cloud Infrastructure & DevOps','Leadership & Agile/Scrum, Linux System Administration'),(93,41,'Internship Security Analyst','Magang','Cybersecurity & Compliance','Cybersecurity & Ethical Hacking, Linux System Administration'),(94,42,'Management Trainee - Cyber Governance','Management Trainee','Cybersecurity & Compliance','Cybersecurity & Ethical Hacking, Leadership & Agile/Scrum'),(95,43,'PKL Keamanan Jaringan','PKL','Cybersecurity & Compliance','Cybersecurity & Ethical Hacking, Linux System Administration'),(96,44,'Internship UI/UX Designer','Magang','Product Management & UI/UX','Public Speaking & Tech Pitch, UI/UX Design & Figma'),(97,45,'Management Trainee - Product Management','Management Trainee','Product Management & UI/UX','Leadership & Agile/Scrum, Public Speaking & Tech Pitch'),(98,46,'PKL Desain Antarmuka','PKL','Product Management & UI/UX','UI/UX Design & Figma'),(99,47,'Internship QA Tester','Magang','Quality Assurance & Testing','Automated Testing (Selenium/Cypress), SQL'),(100,48,'Management Trainee - Quality Engineering','Management Trainee','Quality Assurance & Testing','Automated Testing (Selenium/Cypress), Leadership & Agile/Scrum'),(101,49,'PKL Software Tester','PKL','Quality Assurance & Testing','Automated Testing (Selenium/Cypress), Git & Version Control'),(102,50,'Management Trainee - People Operations','Management Trainee','Tech Talent & People Operations','Excel & Analytics, Leadership & Agile/Scrum'),(103,51,'PKL Administrasi People Ops','PKL','Tech Talent & People Operations','Excel & Analytics, Public Speaking & Tech Pitch');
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
) ENGINE=InnoDB AUTO_INCREMENT=70 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `dim_pelamar`
--

LOCK TABLES `dim_pelamar` WRITE;
/*!40000 ALTER TABLE `dim_pelamar` DISABLE KEYS */;
INSERT INTO `dim_pelamar` VALUES (48,'3601010000000047','Arif Lestari','AWS / GCP Cloud Architecture, Docker & Kubernetes, Git & Version Control'),(49,'3601010000000058','Citra Maulana','Public Speaking & Tech Pitch, React & Next.js, UI/UX Design & Figma'),(50,'3601010000000045','Fajar Prasetyo','Git & Version Control, JavaScript & TypeScript, MySQL & PostgreSQL'),(51,'3601010000000085','Fajar Wijaya','Public Speaking & Tech Pitch, React & Next.js, UI/UX Design & Figma'),(52,'3601010000000093','Galih Hidayat','Linux System Administration, Python, SQL'),(53,'3601010000000053','Galih Larasati','Machine Learning & PyTorch, Python, SQL'),(54,'3601010000000086','Intan Aryasatya','Automated Testing (Selenium/Cypress), Git & Version Control, JavaScript & TypeScript'),(55,'3601010000000069','Mira Kusuma','Data Analysis & Tableau, Excel & Analytics, Leadership & Agile/Scrum, Public Speaking & Tech Pitch'),(56,'3601010000000029','Mira Maharani','AWS / GCP Cloud Architecture, Docker & Kubernetes, Git & Version Control, Linux System Administration'),(57,'3601010000000030','Nanda Utami','Cybersecurity & Ethical Hacking, Linux System Administration, Python, SQL'),(58,'3601010000000071','Oki Savitri','Data Analysis & Tableau, Machine Learning & PyTorch, Python, SQL'),(59,'3601010000000032','Pratiwi Kusuma','Automated Testing (Selenium/Cypress), Git & Version Control, JavaScript & TypeScript, SQL'),(60,'3601010000000084','Putri Lestari','Cybersecurity & Ethical Hacking, Linux System Administration, Python, SQL'),(61,'3601010000000057','Rangga Khairunnisa','Cybersecurity & Ethical Hacking, Linux System Administration, Python, SQL'),(62,'3601010000000073','Reza Permata','Git & Version Control, JavaScript & TypeScript, React & Next.js, UI/UX Design & Figma'),(63,'3601010000000074','Salsa Ramadhan','AWS / GCP Cloud Architecture, Docker & Kubernetes, Git & Version Control, Linux System Administration'),(64,'3601010000000034','Salsa Savitri','Excel & Analytics, Machine Learning & PyTorch, Python'),(65,'3601010000000050','Sarah Gunawan','Automated Testing (Selenium/Cypress), Git & Version Control, JavaScript & TypeScript, SQL'),(66,'3601010000000075','Tio Prasetyo','Cybersecurity & Ethical Hacking, Linux System Administration, Python, SQL'),(67,'3601010000000076','Umar Putra','Public Speaking & Tech Pitch, React & Next.js, UI/UX Design & Figma'),(68,'3601010000000056','Vania Hidayat','AWS / GCP Cloud Architecture, Docker & Kubernetes, Git & Version Control, Linux System Administration'),(69,'3601010000000040','Zaki Lestari','Public Speaking & Tech Pitch, React & Next.js, UI/UX Design & Figma');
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
) ENGINE=InnoDB AUTO_INCREMENT=857 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `dim_time`
--

LOCK TABLES `dim_time` WRITE;
/*!40000 ALTER TABLE `dim_time` DISABLE KEYS */;
INSERT INTO `dim_time` VALUES (537,'2025-01-03','Q1',2025),(538,'2025-01-04','Q1',2025),(539,'2025-01-10','Q1',2025),(540,'2025-01-13','Q1',2025),(541,'2025-01-16','Q1',2025),(542,'2025-01-19','Q1',2025),(543,'2025-01-22','Q1',2025),(544,'2025-01-23','Q1',2025),(545,'2025-01-28','Q1',2025),(546,'2025-01-30','Q1',2025),(547,'2025-01-31','Q1',2025),(548,'2025-02-06','Q1',2025),(549,'2025-02-07','Q1',2025),(550,'2025-02-08','Q1',2025),(551,'2025-02-11','Q1',2025),(552,'2025-02-18','Q1',2025),(553,'2025-02-22','Q1',2025),(554,'2025-02-25','Q1',2025),(555,'2025-02-28','Q1',2025),(556,'2025-03-02','Q1',2025),(557,'2025-03-03','Q1',2025),(558,'2025-03-05','Q1',2025),(559,'2025-03-06','Q1',2025),(560,'2025-03-11','Q1',2025),(561,'2025-03-12','Q1',2025),(562,'2025-03-15','Q1',2025),(563,'2025-03-16','Q1',2025),(564,'2025-03-17','Q1',2025),(565,'2025-03-18','Q1',2025),(566,'2025-03-19','Q1',2025),(567,'2025-03-20','Q1',2025),(568,'2025-03-23','Q1',2025),(569,'2025-03-24','Q1',2025),(570,'2025-03-25','Q1',2025),(571,'2025-03-26','Q1',2025),(572,'2025-03-31','Q1',2025),(573,'2025-04-02','Q2',2025),(574,'2025-04-04','Q2',2025),(575,'2025-04-06','Q2',2025),(576,'2025-04-08','Q2',2025),(577,'2025-04-09','Q2',2025),(578,'2025-04-10','Q2',2025),(579,'2025-04-15','Q2',2025),(580,'2025-04-16','Q2',2025),(581,'2025-04-19','Q2',2025),(582,'2025-04-21','Q2',2025),(583,'2025-04-25','Q2',2025),(584,'2025-04-27','Q2',2025),(585,'2025-04-28','Q2',2025),(586,'2025-05-04','Q2',2025),(587,'2025-05-07','Q2',2025),(588,'2025-05-08','Q2',2025),(589,'2025-05-13','Q2',2025),(590,'2025-05-15','Q2',2025),(591,'2025-05-21','Q2',2025),(592,'2025-05-22','Q2',2025),(593,'2025-05-23','Q2',2025),(594,'2025-05-25','Q2',2025),(595,'2025-05-27','Q2',2025),(596,'2025-05-29','Q2',2025),(597,'2025-05-31','Q2',2025),(598,'2025-06-04','Q2',2025),(599,'2025-06-05','Q2',2025),(600,'2025-06-06','Q2',2025),(601,'2025-06-07','Q2',2025),(602,'2025-06-09','Q2',2025),(603,'2025-06-10','Q2',2025),(604,'2025-06-13','Q2',2025),(605,'2025-06-14','Q2',2025),(606,'2025-06-15','Q2',2025),(607,'2025-06-16','Q2',2025),(608,'2025-06-18','Q2',2025),(609,'2025-06-20','Q2',2025),(610,'2025-06-21','Q2',2025),(611,'2025-06-23','Q2',2025),(612,'2025-06-25','Q2',2025),(613,'2025-06-27','Q2',2025),(614,'2025-07-01','Q3',2025),(615,'2025-07-08','Q3',2025),(616,'2025-07-11','Q3',2025),(617,'2025-07-13','Q3',2025),(618,'2025-07-14','Q3',2025),(619,'2025-07-17','Q3',2025),(620,'2025-07-20','Q3',2025),(621,'2025-07-22','Q3',2025),(622,'2025-07-24','Q3',2025),(623,'2025-07-25','Q3',2025),(624,'2025-07-26','Q3',2025),(625,'2025-07-28','Q3',2025),(626,'2025-07-29','Q3',2025),(627,'2025-07-30','Q3',2025),(628,'2025-07-31','Q3',2025),(629,'2025-08-05','Q3',2025),(630,'2025-08-12','Q3',2025),(631,'2025-08-13','Q3',2025),(632,'2025-08-15','Q3',2025),(633,'2025-08-17','Q3',2025),(634,'2025-08-23','Q3',2025),(635,'2025-08-27','Q3',2025),(636,'2025-09-01','Q3',2025),(637,'2025-09-04','Q3',2025),(638,'2025-09-05','Q3',2025),(639,'2025-09-07','Q3',2025),(640,'2025-09-08','Q3',2025),(641,'2025-09-09','Q3',2025),(642,'2025-09-10','Q3',2025),(643,'2025-09-15','Q3',2025),(644,'2025-09-16','Q3',2025),(645,'2025-09-18','Q3',2025),(646,'2025-09-20','Q3',2025),(647,'2025-09-21','Q3',2025),(648,'2025-09-22','Q3',2025),(649,'2025-09-23','Q3',2025),(650,'2025-09-25','Q3',2025),(651,'2025-09-26','Q3',2025),(652,'2025-09-27','Q3',2025),(653,'2025-09-29','Q3',2025),(654,'2025-09-30','Q3',2025),(655,'2025-10-04','Q4',2025),(656,'2025-10-05','Q4',2025),(657,'2025-10-06','Q4',2025),(658,'2025-10-08','Q4',2025),(659,'2025-10-09','Q4',2025),(660,'2025-10-18','Q4',2025),(661,'2025-10-22','Q4',2025),(662,'2025-10-25','Q4',2025),(663,'2025-10-27','Q4',2025),(664,'2025-10-28','Q4',2025),(665,'2025-10-29','Q4',2025),(666,'2025-10-31','Q4',2025),(667,'2025-11-01','Q4',2025),(668,'2025-11-06','Q4',2025),(669,'2025-11-18','Q4',2025),(670,'2025-11-19','Q4',2025),(671,'2025-11-21','Q4',2025),(672,'2025-11-25','Q4',2025),(673,'2025-11-26','Q4',2025),(674,'2025-11-28','Q4',2025),(675,'2025-11-29','Q4',2025),(676,'2025-11-30','Q4',2025),(677,'2025-12-01','Q4',2025),(678,'2025-12-03','Q4',2025),(679,'2025-12-04','Q4',2025),(680,'2025-12-06','Q4',2025),(681,'2025-12-09','Q4',2025),(682,'2025-12-10','Q4',2025),(683,'2025-12-12','Q4',2025),(684,'2025-12-16','Q4',2025),(685,'2025-12-19','Q4',2025),(686,'2025-12-23','Q4',2025),(687,'2025-12-24','Q4',2025),(688,'2025-12-29','Q4',2025),(689,'2025-12-31','Q4',2025),(690,'2026-01-01','Q1',2026),(691,'2026-01-05','Q1',2026),(692,'2026-01-07','Q1',2026),(693,'2026-01-09','Q1',2026),(694,'2026-01-11','Q1',2026),(695,'2026-01-12','Q1',2026),(696,'2026-01-15','Q1',2026),(697,'2026-01-18','Q1',2026),(698,'2026-01-24','Q1',2026),(699,'2026-01-27','Q1',2026),(700,'2026-01-28','Q1',2026),(701,'2026-01-30','Q1',2026),(702,'2026-02-04','Q1',2026),(703,'2026-02-06','Q1',2026),(704,'2026-02-08','Q1',2026),(705,'2026-02-14','Q1',2026),(706,'2026-02-16','Q1',2026),(707,'2026-02-21','Q1',2026),(708,'2026-02-24','Q1',2026),(709,'2026-02-25','Q1',2026),(710,'2026-02-28','Q1',2026),(711,'2026-03-02','Q1',2026),(712,'2026-03-04','Q1',2026),(713,'2026-03-07','Q1',2026),(714,'2026-03-08','Q1',2026),(715,'2026-03-09','Q1',2026),(716,'2026-03-10','Q1',2026),(717,'2026-03-11','Q1',2026),(718,'2026-03-12','Q1',2026),(719,'2026-03-13','Q1',2026),(720,'2026-03-15','Q1',2026),(721,'2026-03-19','Q1',2026),(722,'2026-03-22','Q1',2026),(723,'2026-03-23','Q1',2026),(724,'2026-03-24','Q1',2026),(725,'2026-03-27','Q1',2026),(726,'2026-03-28','Q1',2026),(727,'2026-03-30','Q1',2026),(728,'2026-04-02','Q2',2026),(729,'2026-04-06','Q2',2026),(730,'2026-04-07','Q2',2026),(731,'2026-04-09','Q2',2026),(732,'2026-04-10','Q2',2026),(733,'2026-04-11','Q2',2026),(734,'2026-04-14','Q2',2026),(735,'2026-04-18','Q2',2026),(736,'2026-04-20','Q2',2026),(737,'2026-04-28','Q2',2026),(738,'2026-04-30','Q2',2026),(739,'2026-05-01','Q2',2026),(740,'2026-05-02','Q2',2026),(741,'2026-05-03','Q2',2026),(742,'2026-05-06','Q2',2026),(743,'2026-05-08','Q2',2026),(744,'2026-05-09','Q2',2026),(745,'2026-05-12','Q2',2026),(746,'2026-05-13','Q2',2026),(747,'2026-05-19','Q2',2026),(748,'2026-05-20','Q2',2026),(749,'2026-05-23','Q2',2026),(750,'2026-05-25','Q2',2026),(751,'2026-05-26','Q2',2026),(752,'2026-05-28','Q2',2026),(753,'2026-05-29','Q2',2026),(754,'2026-05-31','Q2',2026),(755,'2026-06-02','Q2',2026),(756,'2026-06-04','Q2',2026),(757,'2026-06-05','Q2',2026),(758,'2026-06-07','Q2',2026),(759,'2026-06-10','Q2',2026),(760,'2026-06-11','Q2',2026),(761,'2026-06-12','Q2',2026),(762,'2026-06-14','Q2',2026),(763,'2026-06-16','Q2',2026),(764,'2026-06-17','Q2',2026),(765,'2026-06-18','Q2',2026),(766,'2026-06-19','Q2',2026),(767,'2026-06-21','Q2',2026),(768,'2026-06-22','Q2',2026),(769,'2026-06-24','Q2',2026),(770,'2026-06-25','Q2',2026),(771,'2026-06-26','Q2',2026),(772,'2026-06-27','Q2',2026),(773,'2026-06-30','Q2',2026),(774,'2026-07-04','Q3',2026),(775,'2026-07-10','Q3',2026),(776,'2026-07-12','Q3',2026),(777,'2026-07-14','Q3',2026),(778,'2026-07-17','Q3',2026),(779,'2026-07-18','Q3',2026),(780,'2026-07-20','Q3',2026),(781,'2026-07-22','Q3',2026),(782,'2026-07-24','Q3',2026),(783,'2026-07-27','Q3',2026),(784,'2026-07-28','Q3',2026),(785,'2026-07-30','Q3',2026),(786,'2026-08-01','Q3',2026),(787,'2026-08-03','Q3',2026),(788,'2026-08-04','Q3',2026),(789,'2026-08-05','Q3',2026),(790,'2026-08-07','Q3',2026),(791,'2026-08-08','Q3',2026),(792,'2026-08-12','Q3',2026),(793,'2026-08-13','Q3',2026),(794,'2026-08-15','Q3',2026),(795,'2026-08-17','Q3',2026),(796,'2026-08-18','Q3',2026),(797,'2026-08-20','Q3',2026),(798,'2026-08-22','Q3',2026),(799,'2026-09-01','Q3',2026),(800,'2026-09-02','Q3',2026),(801,'2026-09-03','Q3',2026),(802,'2026-09-04','Q3',2026),(803,'2026-09-05','Q3',2026),(804,'2026-09-06','Q3',2026),(805,'2026-09-07','Q3',2026),(806,'2026-09-11','Q3',2026),(807,'2026-09-12','Q3',2026),(808,'2026-09-16','Q3',2026),(809,'2026-09-18','Q3',2026),(810,'2026-09-19','Q3',2026),(811,'2026-09-20','Q3',2026),(812,'2026-09-21','Q3',2026),(813,'2026-09-24','Q3',2026),(814,'2026-09-27','Q3',2026),(815,'2026-09-30','Q3',2026),(816,'2026-10-01','Q4',2026),(817,'2026-10-05','Q4',2026),(818,'2026-10-06','Q4',2026),(819,'2026-10-07','Q4',2026),(820,'2026-10-08','Q4',2026),(821,'2026-10-09','Q4',2026),(822,'2026-10-10','Q4',2026),(823,'2026-10-11','Q4',2026),(824,'2026-10-12','Q4',2026),(825,'2026-10-13','Q4',2026),(826,'2026-10-14','Q4',2026),(827,'2026-10-16','Q4',2026),(828,'2026-10-18','Q4',2026),(829,'2026-10-19','Q4',2026),(830,'2026-10-20','Q4',2026),(831,'2026-10-21','Q4',2026),(832,'2026-10-22','Q4',2026),(833,'2026-10-23','Q4',2026),(834,'2026-10-26','Q4',2026),(835,'2026-10-28','Q4',2026),(836,'2026-11-03','Q4',2026),(837,'2026-11-04','Q4',2026),(838,'2026-11-06','Q4',2026),(839,'2026-11-07','Q4',2026),(840,'2026-11-10','Q4',2026),(841,'2026-11-11','Q4',2026),(842,'2026-11-12','Q4',2026),(843,'2026-11-15','Q4',2026),(844,'2026-11-16','Q4',2026),(845,'2026-11-17','Q4',2026),(846,'2026-11-18','Q4',2026),(847,'2026-11-19','Q4',2026),(848,'2026-11-20','Q4',2026),(849,'2026-11-21','Q4',2026),(850,'2026-11-22','Q4',2026),(851,'2026-11-23','Q4',2026),(852,'2026-11-24','Q4',2026),(853,'2026-11-26','Q4',2026),(854,'2026-11-29','Q4',2026),(855,'2026-12-01','Q4',2026),(856,'2026-12-09','Q4',2026);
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
INSERT INTO `fact_complaint` VALUES (140,804,35,1,0),(141,802,34,1,0),(142,555,37,1,0),(143,562,34,1,0),(144,562,36,1,0),(145,564,40,1,0),(146,566,35,1,0),(147,569,39,1,0),(148,570,38,1,0),(149,597,38,1,0),(150,599,35,1,0),(151,602,40,1,0),(152,608,34,1,0),(153,609,39,1,0),(154,611,37,0,1),(155,612,36,1,0),(156,626,35,1,0),(157,634,39,1,0),(158,635,40,1,0),(159,643,38,1,0),(160,644,39,0,1),(161,645,34,1,0),(162,651,36,1,0),(163,652,37,1,0),(164,673,35,1,0),(165,677,40,1,0),(166,680,34,1,0),(167,681,39,1,0),(168,683,36,0,1),(169,684,38,1,0),(170,688,39,1,0),(171,689,37,1,0),(172,689,37,1,0),(173,695,35,1,0),(174,707,37,1,0),(175,715,34,0,1),(176,717,40,1,0),(177,723,39,1,0),(178,724,36,1,0),(179,725,38,1,0),(180,743,40,1,0),(181,745,37,1,0),(182,752,40,1,0),(183,754,35,1,0),(184,763,36,1,0),(185,765,34,1,0),(186,766,38,0,1),(187,767,38,1,0),(188,769,36,1,0),(189,770,39,0,1),(190,773,34,1,0),(191,776,38,0,1),(192,786,40,1,0),(193,786,40,1,0),(194,803,35,1,0),(195,807,39,0,1),(196,808,36,0,1),(197,809,37,1,0),(198,810,34,1,0),(199,811,36,0,1),(200,812,37,1,0),(201,833,37,1,0),(202,834,36,0,1),(203,837,40,1,0),(204,837,34,0,1),(205,843,35,0,1),(206,844,39,1,0),(207,848,37,1,0),(208,852,36,0,1),(209,853,36,0,1),(210,854,38,1,0),(211,855,38,0,1),(212,856,35,0,1),(213,856,35,0,1);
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
INSERT INTO `fact_lamaran` VALUES (537,87,40,1,0),(538,87,40,1,0),(539,93,37,1,1),(540,79,34,1,0),(541,89,35,1,0),(542,86,40,1,0),(543,86,40,1,0),(544,98,38,1,0),(546,103,40,1,0),(547,92,36,1,0),(547,100,39,1,0),(548,95,37,1,0),(549,96,38,1,0),(550,76,37,1,0),(551,97,38,1,0),(552,81,34,1,0),(553,101,39,1,1),(554,80,39,1,0),(555,98,38,1,0),(556,102,40,1,0),(557,91,36,1,0),(558,75,36,1,0),(559,84,36,1,0),(561,82,34,1,0),(562,90,35,1,0),(562,99,39,1,0),(563,94,37,1,0),(564,103,40,1,0),(565,73,35,1,1),(566,78,35,1,0),(567,90,35,1,0),(568,85,36,1,0),(569,77,38,1,1),(571,82,34,1,0),(572,88,34,1,0),(573,82,34,1,0),(574,94,37,1,0),(575,89,35,1,0),(576,91,36,1,0),(577,77,38,1,0),(578,85,36,1,0),(580,88,34,1,0),(581,77,38,1,0),(582,80,39,1,0),(583,76,37,1,0),(585,76,37,1,0),(586,87,40,1,0),(586,97,38,1,0),(587,74,34,1,0),(588,81,34,1,0),(589,80,39,1,0),(590,102,40,1,0),(591,92,36,1,0),(592,89,35,1,1),(593,95,37,1,0),(594,86,40,1,0),(595,86,40,1,0),(595,98,38,1,0),(596,79,34,1,0),(596,96,38,1,0),(598,84,36,1,0),(599,73,35,1,0),(599,95,37,1,0),(600,97,38,1,0),(601,102,40,1,0),(603,93,37,1,0),(603,94,37,1,0),(604,93,37,1,0),(605,90,35,1,1),(605,99,39,1,0),(606,103,40,1,0),(607,88,34,1,0),(608,100,39,1,0),(610,78,35,1,0),(611,73,35,1,0),(611,75,36,1,1),(613,101,39,1,0),(614,103,40,1,0),(615,77,38,1,0),(616,76,37,1,0),(616,79,34,1,0),(617,95,37,1,0),(620,86,40,1,0),(621,93,37,1,0),(622,76,37,1,1),(623,73,35,1,0),(625,97,38,1,0),(627,87,40,1,0),(627,102,40,1,0),(628,73,35,1,1),(629,100,39,1,0),(630,78,35,1,1),(630,84,36,1,0),(631,82,34,1,0),(632,90,35,1,0),(633,88,34,1,0),(634,96,38,1,0),(636,101,39,1,0),(637,99,39,1,0),(638,92,36,1,1),(639,80,39,1,0),(640,90,35,1,0),(641,98,38,1,1),(642,97,38,1,0),(646,74,34,1,0),(647,78,35,1,0),(647,89,35,1,0),(648,85,36,1,1),(648,100,39,1,0),(649,89,35,1,1),(650,102,40,1,1),(651,94,37,1,0),(653,81,34,1,0),(654,91,36,1,0),(655,97,38,1,0),(656,85,36,1,0),(657,86,40,1,0),(658,90,35,1,0),(659,78,35,1,0),(660,78,35,1,0),(661,82,34,1,0),(661,93,37,1,0),(662,83,35,1,0),(662,103,40,1,0),(663,99,39,1,0),(665,81,34,1,1),(666,77,38,1,0),(667,89,35,1,0),(667,91,36,1,0),(667,94,37,1,0),(669,98,38,1,0),(670,88,34,1,0),(671,81,34,1,0),(672,74,34,1,0),(672,95,37,1,0),(673,101,39,1,0),(674,92,36,1,0),(675,96,38,1,1),(676,84,36,1,0),(676,102,40,1,1),(678,73,35,1,0),(678,80,39,1,0),(678,87,40,1,0),(679,98,38,1,0),(682,97,38,1,0),(683,99,39,1,0),(685,75,36,1,0),(686,79,34,1,0),(687,100,39,1,0),(688,76,37,1,0),(690,86,40,1,0),(690,100,39,1,0),(691,87,40,1,0),(692,96,38,1,0),(692,98,38,1,0),(693,102,40,1,1),(694,90,35,1,0),(694,101,39,1,0),(695,80,39,1,0),(696,89,35,1,0),(698,88,34,1,0),(699,91,36,1,0),(700,88,34,1,0),(701,95,37,1,0),(702,79,34,1,0),(702,82,34,1,0),(703,81,34,2,0),(703,103,40,1,0),(704,89,35,1,0),(704,92,36,1,0),(705,85,36,1,0),(706,90,35,1,0),(706,99,39,1,0),(708,76,37,1,0),(708,93,37,1,0),(709,87,40,1,1),(710,82,34,1,0),(712,94,37,1,0),(713,80,39,1,1),(714,96,38,1,0),(716,92,36,1,0),(716,97,38,1,0),(718,78,35,1,0),(719,73,35,1,0),(720,77,38,1,0),(721,73,35,1,1),(721,94,37,1,0),(722,84,36,1,0),(724,93,37,1,0),(727,77,38,1,1),(728,94,37,1,0),(728,97,38,1,0),(729,74,34,1,1),(729,96,38,1,0),(730,103,40,1,0),(731,76,37,1,1),(732,99,39,1,0),(733,87,40,1,0),(734,77,38,1,0),(735,93,37,1,1),(736,74,34,1,1),(736,78,35,1,0),(737,84,36,1,0),(737,95,37,1,0),(738,80,39,1,0),(739,103,40,1,1),(740,98,38,1,1),(741,76,37,1,0),(746,84,36,1,0),(746,86,40,1,0),(746,102,40,1,0),(748,79,34,1,0),(749,85,36,1,0),(750,92,36,1,1),(751,89,35,1,0),(753,78,35,1,0),(753,83,35,1,0),(755,101,39,1,0),(756,101,39,1,1),(757,97,38,1,0),(758,89,35,1,0),(758,93,37,1,0),(759,96,38,1,0),(760,91,36,1,0),(761,77,38,1,0),(762,100,39,1,0),(764,92,36,1,0),(764,100,39,1,1),(765,79,34,1,0),(765,90,35,1,1),(766,99,39,1,1),(768,88,34,1,0),(769,73,35,1,0),(771,81,34,1,1),(771,91,36,1,0),(772,81,34,1,1),(774,98,38,1,0),(775,87,40,1,0),(776,85,36,1,0),(777,74,34,1,0),(777,91,36,1,0),(778,97,38,1,0),(779,76,37,1,0),(781,73,35,1,0),(783,84,36,1,0),(785,86,40,1,0),(785,94,37,1,0),(786,83,35,1,0),(787,77,38,1,0),(788,88,34,1,0),(788,92,36,1,0),(789,81,34,1,0),(790,80,39,1,1),(791,95,37,1,0),(792,82,34,1,0),(793,90,35,1,0),(793,100,39,1,1),(794,81,34,1,0),(795,77,38,1,1),(795,103,40,1,0),(796,80,39,1,0),(797,81,34,1,0),(798,87,40,1,0),(799,73,35,1,1),(800,73,35,1,0),(800,79,34,1,0),(800,95,37,1,0),(801,74,34,1,0),(801,78,35,1,0),(802,80,39,1,0),(803,75,36,1,0),(804,79,34,1,0),(805,79,34,1,0),(805,90,35,1,0),(806,96,38,1,0),(807,91,36,1,1),(807,93,37,1,0),(807,96,38,1,1),(809,89,35,1,1),(810,81,34,1,0),(811,102,40,1,0),(813,99,39,1,0),(814,100,39,1,0),(815,76,37,1,0),(815,101,39,1,0),(816,87,40,1,0),(817,93,37,1,0),(818,81,34,1,0),(819,73,35,1,0),(819,103,40,1,0),(820,100,39,1,0),(821,89,35,1,0),(822,99,39,1,0),(823,75,36,1,0),(824,73,35,1,0),(824,78,35,1,0),(824,91,36,1,0),(825,77,38,1,0),(825,90,35,1,0),(826,89,35,1,0),(827,91,36,1,0),(828,82,34,1,1),(828,93,37,1,0),(828,95,37,1,0),(829,99,39,1,0),(830,86,40,1,0),(830,92,36,1,0),(831,74,34,1,0),(832,102,40,1,0),(835,77,38,1,0),(835,87,40,1,0),(836,85,36,1,0),(838,80,39,1,0),(839,79,34,1,0),(839,80,39,1,0),(839,90,35,1,0),(839,98,38,1,0),(840,81,34,1,0),(841,97,38,1,0),(842,96,38,1,0),(843,88,34,1,0),(844,79,34,1,0),(844,94,37,1,0),(845,85,36,1,0),(845,101,39,1,0),(846,75,36,1,0),(846,76,37,1,0),(847,78,35,1,0),(847,92,36,1,0),(849,86,40,1,0),(849,88,34,1,0),(850,96,38,1,0),(851,97,38,1,0);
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
INSERT INTO `fact_talent_pool` VALUES (48,73,747,0,0.00),(48,74,747,0,0.00),(48,75,747,3,75.00),(48,76,747,0,0.00),(48,77,747,0,0.00),(48,80,747,0,0.00),(48,82,747,1,33.33),(48,83,747,0,0.00),(48,86,747,0,0.00),(49,73,579,0,0.00),(49,74,579,0,0.00),(49,75,579,0,0.00),(49,76,579,0,0.00),(49,77,579,2,100.00),(49,80,579,0,0.00),(49,82,579,1,33.33),(49,83,579,0,0.00),(49,86,579,1,33.33),(50,73,780,0,0.00),(50,74,780,2,50.00),(50,75,780,1,25.00),(50,76,780,0,0.00),(50,77,780,0,0.00),(50,80,780,1,33.33),(50,82,780,2,66.67),(50,83,780,0,0.00),(50,86,780,0,0.00),(51,73,618,0,0.00),(51,74,618,0,0.00),(51,75,618,0,0.00),(51,76,618,0,0.00),(51,77,618,2,100.00),(51,80,618,0,0.00),(51,82,618,1,33.33),(51,83,618,0,0.00),(51,86,618,1,33.33),(52,73,784,2,40.00),(52,74,784,1,25.00),(52,75,784,1,25.00),(52,76,784,2,66.67),(52,77,784,0,0.00),(52,80,784,1,33.33),(52,82,784,0,0.00),(52,83,784,2,66.67),(52,86,784,0,0.00),(53,73,624,3,60.00),(53,74,624,1,25.00),(53,75,624,0,0.00),(53,76,624,1,33.33),(53,77,624,0,0.00),(53,80,624,1,33.33),(53,82,624,0,0.00),(53,83,624,3,100.00),(53,86,624,0,0.00),(54,73,584,0,0.00),(54,74,584,1,25.00),(54,75,584,1,25.00),(54,76,584,0,0.00),(54,77,584,0,0.00),(54,80,584,2,66.67),(54,82,584,2,66.67),(54,83,584,0,0.00),(54,86,584,0,0.00),(55,73,545,2,40.00),(55,74,545,0,0.00),(55,75,545,0,0.00),(55,76,545,0,0.00),(55,77,545,1,50.00),(55,80,545,0,0.00),(55,82,545,0,0.00),(55,83,545,0,0.00),(55,86,545,3,100.00),(56,73,726,0,0.00),(56,74,726,0,0.00),(56,75,726,4,100.00),(56,76,726,1,33.33),(56,77,726,0,0.00),(56,80,726,0,0.00),(56,82,726,1,33.33),(56,83,726,0,0.00),(56,86,726,0,0.00),(57,73,782,2,40.00),(57,74,782,1,25.00),(57,75,782,1,25.00),(57,76,782,3,100.00),(57,77,782,0,0.00),(57,80,782,1,33.33),(57,82,782,0,0.00),(57,83,782,2,66.67),(57,86,782,0,0.00),(58,73,666,4,80.00),(58,74,666,1,25.00),(58,75,666,0,0.00),(58,76,666,1,33.33),(58,77,666,0,0.00),(58,80,666,1,33.33),(58,82,666,0,0.00),(58,83,666,3,100.00),(58,86,666,0,0.00),(59,73,697,1,20.00),(59,74,697,2,50.00),(59,75,697,1,25.00),(59,76,697,1,33.33),(59,77,697,0,0.00),(59,80,697,3,100.00),(59,82,697,2,66.67),(59,83,697,1,33.33),(59,86,697,0,0.00),(60,73,742,2,40.00),(60,74,742,1,25.00),(60,75,742,1,25.00),(60,76,742,3,100.00),(60,77,742,0,0.00),(60,80,742,1,33.33),(60,82,742,0,0.00),(60,83,742,2,66.67),(60,86,742,0,0.00),(61,73,619,2,40.00),(61,74,619,1,25.00),(61,75,619,1,25.00),(61,76,619,3,100.00),(61,77,619,0,0.00),(61,80,619,1,33.33),(61,82,619,0,0.00),(61,83,619,2,66.67),(61,86,619,0,0.00),(62,73,664,0,0.00),(62,74,664,1,25.00),(62,75,664,1,25.00),(62,76,664,0,0.00),(62,77,664,1,50.00),(62,80,664,1,33.33),(62,82,664,3,100.00),(62,83,664,0,0.00),(62,86,664,0,0.00),(63,73,560,0,0.00),(63,74,560,0,0.00),(63,75,560,4,100.00),(63,76,560,1,33.33),(63,77,560,0,0.00),(63,80,560,0,0.00),(63,82,560,1,33.33),(63,83,560,0,0.00),(63,86,560,0,0.00),(64,73,836,3,60.00),(64,74,836,0,0.00),(64,75,836,0,0.00),(64,76,836,0,0.00),(64,77,836,0,0.00),(64,80,836,0,0.00),(64,82,836,0,0.00),(64,83,836,2,66.67),(64,86,836,1,33.33),(65,73,711,1,20.00),(65,74,711,2,50.00),(65,75,711,1,25.00),(65,76,711,1,33.33),(65,77,711,0,0.00),(65,80,711,3,100.00),(65,82,711,2,66.67),(65,83,711,1,33.33),(65,86,711,0,0.00),(66,73,744,2,40.00),(66,74,744,1,25.00),(66,75,744,1,25.00),(66,76,744,3,100.00),(66,77,744,0,0.00),(66,80,744,1,33.33),(66,82,744,0,0.00),(66,83,744,2,66.67),(66,86,744,0,0.00),(67,73,583,0,0.00),(67,74,583,0,0.00),(67,75,583,0,0.00),(67,76,583,0,0.00),(67,77,583,2,100.00),(67,80,583,0,0.00),(67,82,583,1,33.33),(67,83,583,0,0.00),(67,86,583,1,33.33),(68,73,561,0,0.00),(68,74,561,0,0.00),(68,75,561,4,100.00),(68,76,561,1,33.33),(68,77,561,0,0.00),(68,80,561,0,0.00),(68,82,561,1,33.33),(68,83,561,0,0.00),(68,86,561,0,0.00),(69,73,668,0,0.00),(69,74,668,0,0.00),(69,75,668,0,0.00),(69,76,668,0,0.00),(69,77,668,2,100.00),(69,80,668,0,0.00),(69,82,668,1,33.33),(69,83,668,0,0.00),(69,86,668,1,33.33);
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

-- Dump completed on 2026-12-10 11:18:09
