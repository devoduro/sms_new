-- MariaDB dump 10.19  Distrib 10.4.32-MariaDB, for Win64 (AMD64)
--
-- Host: localhost    Database: jhs_portal_db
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
-- Table structure for table `academic_years`
--

DROP TABLE IF EXISTS `academic_years`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `academic_years` (
  `id` bigint(20) unsigned NOT NULL AUTO_INCREMENT,
  `name` varchar(255) NOT NULL,
  `start_date` date NOT NULL,
  `end_date` date NOT NULL,
  `is_current` tinyint(1) NOT NULL DEFAULT 0,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=6 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `academic_years`
--

LOCK TABLES `academic_years` WRITE;
/*!40000 ALTER TABLE `academic_years` DISABLE KEYS */;
INSERT INTO `academic_years` VALUES (1,'2023/2024','2023-09-01','2024-07-31',0,'2026-08-16 04:21:03','2026-10-16 11:56:33'),(2,'2022/2023','2022-09-01','2023-07-31',0,'2026-08-16 04:21:03','2026-10-16 11:56:33'),(3,'2021/2022','2021-09-01','2022-07-31',0,'2026-08-16 04:21:03','2026-10-16 11:56:33'),(4,'2020/2021','2020-09-01','2021-07-31',0,'2026-08-16 04:21:03','2026-10-16 11:56:33'),(5,'2026/2027','2026-09-08','2027-07-30',1,'2026-10-16 11:56:33','2026-10-16 11:56:33');
/*!40000 ALTER TABLE `academic_years` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `activity_logs`
--

DROP TABLE IF EXISTS `activity_logs`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `activity_logs` (
  `id` bigint(20) unsigned NOT NULL AUTO_INCREMENT,
  `user_id` bigint(20) unsigned DEFAULT NULL,
  `user_type` varchar(255) DEFAULT NULL,
  `action` varchar(255) NOT NULL,
  `description` text DEFAULT NULL,
  `route_name` varchar(255) DEFAULT NULL,
  `method` varchar(10) DEFAULT NULL,
  `subject` varchar(255) DEFAULT NULL,
  `ip_address` varchar(255) DEFAULT NULL,
  `user_agent` varchar(255) DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`),
  KEY `activity_logs_user_id_user_type_index` (`user_id`,`user_type`),
  KEY `activity_logs_created_at_index` (`created_at`),
  KEY `activity_logs_action_index` (`action`)
) ENGINE=InnoDB AUTO_INCREMENT=115 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `activity_logs`
--

LOCK TABLES `activity_logs` WRITE;
/*!40000 ALTER TABLE `activity_logs` DISABLE KEYS */;
INSERT INTO `activity_logs` VALUES (1,1,'App\\Models\\User','login','Admin logged in successfully',NULL,NULL,NULL,'127.0.0.1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Claude/1.30096.5 Chrome/148.0.7778.280 Electron/42.7.0 Safari/537.36 MSIX','2026-08-16 04:22:24','2026-08-16 04:22:24'),(2,1,'App\\Models\\User','logout','Admin logged out',NULL,NULL,NULL,'127.0.0.1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Claude/1.30096.5 Chrome/148.0.7778.280 Electron/42.7.0 Safari/537.36 MSIX','2026-08-16 04:23:19','2026-08-16 04:23:19'),(3,1,'App\\Models\\User','login','Admin logged in successfully',NULL,NULL,NULL,'127.0.0.1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Claude/1.30096.5 Chrome/148.0.7778.280 Electron/42.7.0 Safari/537.36 MSIX','2026-08-16 04:24:00','2026-08-16 04:24:00'),(4,1,'App\\Models\\User','logout','Admin logged out',NULL,NULL,NULL,'127.0.0.1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Claude/1.30096.5 Chrome/148.0.7778.280 Electron/42.7.0 Safari/537.36 MSIX','2026-08-16 04:26:52','2026-08-16 04:26:52'),(5,1,'App\\Models\\User','login','Admin logged in successfully',NULL,NULL,NULL,'127.0.0.1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Claude/1.30096.5 Chrome/148.0.7778.280 Electron/42.7.0 Safari/537.36 MSIX','2026-08-16 04:27:23','2026-08-16 04:27:23'),(6,1,'App\\Models\\User','logout','Admin logged out',NULL,NULL,NULL,'127.0.0.1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Claude/1.30096.5 Chrome/148.0.7778.280 Electron/42.7.0 Safari/537.36 MSIX','2026-08-16 04:35:52','2026-08-16 04:35:52'),(7,6,'App\\Models\\User','login','Admin logged in successfully',NULL,NULL,NULL,'127.0.0.1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Claude/1.30096.5 Chrome/148.0.7778.280 Electron/42.7.0 Safari/537.36 MSIX','2026-08-16 04:36:17','2026-08-16 04:36:17'),(8,6,'App\\Models\\User','logout','Admin logged out',NULL,NULL,NULL,'127.0.0.1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Claude/1.30096.5 Chrome/148.0.7778.280 Electron/42.7.0 Safari/537.36 MSIX','2026-08-16 04:46:14','2026-08-16 04:46:14'),(9,1,'App\\Models\\User','login','Admin logged in successfully',NULL,NULL,NULL,'127.0.0.1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Claude/1.30096.5 Chrome/148.0.7778.280 Electron/42.7.0 Safari/537.36 MSIX','2026-08-16 04:46:34','2026-08-16 04:46:34'),(10,1,'App\\Models\\User','logout','Admin logged out',NULL,NULL,NULL,'127.0.0.1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Claude/1.30096.5 Chrome/148.0.7778.280 Electron/42.7.0 Safari/537.36 MSIX','2026-08-16 04:47:31','2026-08-16 04:47:31'),(11,1,'App\\Models\\User','login','Admin logged in successfully',NULL,NULL,NULL,'127.0.0.1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Claude/1.30096.5 Chrome/148.0.7778.280 Electron/42.7.0 Safari/537.36 MSIX','2026-08-16 04:48:16','2026-08-16 04:48:16'),(12,1,'App\\Models\\User','logout','Admin logged out',NULL,NULL,NULL,'127.0.0.1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Claude/1.30096.5 Chrome/148.0.7778.280 Electron/42.7.0 Safari/537.36 MSIX','2026-08-16 04:49:15','2026-08-16 04:49:15'),(13,4,'App\\Models\\User','login','Student logged in successfully',NULL,NULL,NULL,'127.0.0.1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Claude/1.30096.5 Chrome/148.0.7778.280 Electron/42.7.0 Safari/537.36 MSIX','2026-08-16 04:54:58','2026-08-16 04:54:58'),(14,1,'App\\Models\\User','login','Admin logged in successfully',NULL,NULL,NULL,'127.0.0.1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Claude/1.30096.5 Chrome/148.0.7778.280 Electron/42.7.0 Safari/537.36 MSIX','2026-08-16 07:52:30','2026-08-16 07:52:30'),(15,1,'App\\Models\\User','logout','Admin logged out',NULL,NULL,NULL,'127.0.0.1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Claude/1.30096.5 Chrome/148.0.7778.280 Electron/42.7.0 Safari/537.36 MSIX','2026-08-16 09:07:56','2026-08-16 09:07:56'),(16,7,'App\\Models\\User','login','Student logged in successfully',NULL,NULL,NULL,'127.0.0.1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Claude/1.30096.5 Chrome/148.0.7778.280 Electron/42.7.0 Safari/537.36 MSIX','2026-08-16 09:08:06','2026-08-16 09:08:06'),(17,7,'App\\Models\\User','logout','Student logged out',NULL,NULL,NULL,'127.0.0.1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Claude/1.30096.5 Chrome/148.0.7778.280 Electron/42.7.0 Safari/537.36 MSIX','2026-08-16 09:10:39','2026-08-16 09:10:39'),(18,1,'App\\Models\\User','login','Admin logged in successfully',NULL,NULL,NULL,'127.0.0.1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Claude/1.30096.5 Chrome/148.0.7778.280 Electron/42.7.0 Safari/537.36 MSIX','2026-08-16 09:10:49','2026-08-16 09:10:49'),(19,1,'App\\Models\\User','logout','Admin logged out',NULL,NULL,NULL,'127.0.0.1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Claude/1.30096.5 Chrome/148.0.7778.280 Electron/42.7.0 Safari/537.36 MSIX','2026-08-16 09:45:59','2026-08-16 09:45:59'),(20,4,'App\\Models\\User','login','Student logged in successfully',NULL,NULL,NULL,'127.0.0.1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Claude/1.30096.5 Chrome/148.0.7778.280 Electron/42.7.0 Safari/537.36 MSIX','2026-08-16 09:46:09','2026-08-16 09:46:09'),(21,4,'App\\Models\\User','logout','Student logged out',NULL,NULL,NULL,'127.0.0.1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Claude/1.30096.5 Chrome/148.0.7778.280 Electron/42.7.0 Safari/537.36 MSIX','2026-08-16 09:46:29','2026-08-16 09:46:29'),(22,1,'App\\Models\\User','login','Admin logged in successfully',NULL,NULL,NULL,'127.0.0.1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Claude/1.30096.5 Chrome/148.0.7778.280 Electron/42.7.0 Safari/537.36 MSIX','2026-08-16 09:48:48','2026-08-16 09:48:48'),(23,1,'App\\Models\\User','logout','Admin logged out',NULL,NULL,NULL,'127.0.0.1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Claude/1.30096.5 Chrome/148.0.7778.280 Electron/42.7.0 Safari/537.36 MSIX','2026-08-16 10:21:31','2026-08-16 10:21:31'),(24,4,'App\\Models\\User','login','Student logged in successfully',NULL,NULL,NULL,'127.0.0.1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Claude/1.30096.5 Chrome/148.0.7778.280 Electron/42.7.0 Safari/537.36 MSIX','2026-08-16 10:21:42','2026-08-16 10:21:42'),(25,4,'App\\Models\\User','logout','Student logged out',NULL,NULL,NULL,'127.0.0.1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Claude/1.30096.5 Chrome/148.0.7778.280 Electron/42.7.0 Safari/537.36 MSIX','2026-08-16 10:23:03','2026-08-16 10:23:03'),(26,1,'App\\Models\\User','login','Admin logged in successfully',NULL,NULL,NULL,'127.0.0.1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Claude/1.30096.5 Chrome/148.0.7778.280 Electron/42.7.0 Safari/537.36 MSIX','2026-08-16 10:23:15','2026-08-16 10:23:15'),(27,1,'App\\Models\\User','logout','Admin logged out',NULL,NULL,NULL,'127.0.0.1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Claude/1.30096.5 Chrome/148.0.7778.280 Electron/42.7.0 Safari/537.36 MSIX','2026-08-16 10:38:14','2026-08-16 10:38:14'),(28,4,'App\\Models\\User','login','Student logged in successfully',NULL,NULL,NULL,'127.0.0.1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Claude/1.30096.5 Chrome/148.0.7778.280 Electron/42.7.0 Safari/537.36 MSIX','2026-08-16 10:38:26','2026-08-16 10:38:26'),(29,4,'App\\Models\\User','logout','Student logged out',NULL,NULL,NULL,'127.0.0.1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Claude/1.30096.5 Chrome/148.0.7778.280 Electron/42.7.0 Safari/537.36 MSIX','2026-08-16 10:38:57','2026-08-16 10:38:57'),(30,1,'App\\Models\\User','login','Admin logged in successfully',NULL,NULL,NULL,'127.0.0.1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Claude/1.30096.5 Chrome/148.0.7778.280 Electron/42.7.0 Safari/537.36 MSIX','2026-08-16 10:39:09','2026-08-16 10:39:09'),(31,1,'App\\Models\\User','logout','Admin logged out',NULL,NULL,NULL,'127.0.0.1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Claude/1.30096.5 Chrome/148.0.7778.280 Electron/42.7.0 Safari/537.36 MSIX','2026-08-16 10:40:56','2026-08-16 10:40:56'),(32,4,'App\\Models\\User','login','Student logged in successfully',NULL,NULL,NULL,'127.0.0.1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Claude/1.30096.5 Chrome/148.0.7778.280 Electron/42.7.0 Safari/537.36 MSIX','2026-08-16 10:41:09','2026-08-16 10:41:09'),(33,4,'App\\Models\\User','logout','Student logged out',NULL,NULL,NULL,'127.0.0.1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Claude/1.30096.5 Chrome/148.0.7778.280 Electron/42.7.0 Safari/537.36 MSIX','2026-08-16 10:41:25','2026-08-16 10:41:25'),(34,1,'App\\Models\\User','login','Admin logged in successfully',NULL,NULL,NULL,'127.0.0.1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Claude/1.30096.5 Chrome/148.0.7778.280 Electron/42.7.0 Safari/537.36 MSIX','2026-08-16 10:51:33','2026-08-16 10:51:33'),(35,1,'App\\Models\\User','logout','Admin logged out',NULL,NULL,NULL,'127.0.0.1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Claude/1.30096.5 Chrome/148.0.7778.280 Electron/42.7.0 Safari/537.36 MSIX','2026-08-16 11:02:08','2026-08-16 11:02:08'),(36,4,'App\\Models\\User','login','Student logged in successfully',NULL,NULL,NULL,'127.0.0.1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Claude/1.30096.5 Chrome/148.0.7778.280 Electron/42.7.0 Safari/537.36 MSIX','2026-08-16 11:02:21','2026-08-16 11:02:21'),(37,4,'App\\Models\\User','logout','Student logged out',NULL,NULL,NULL,'127.0.0.1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Claude/1.30096.5 Chrome/148.0.7778.280 Electron/42.7.0 Safari/537.36 MSIX','2026-08-16 11:03:31','2026-08-16 11:03:31'),(38,6,'App\\Models\\User','login','Admin logged in successfully',NULL,NULL,NULL,'127.0.0.1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Claude/1.30096.5 Chrome/148.0.7778.280 Electron/42.7.0 Safari/537.36 MSIX','2026-08-16 11:03:54','2026-08-16 11:03:54'),(39,6,'App\\Models\\User','logout','Admin logged out',NULL,NULL,NULL,'127.0.0.1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Claude/1.30096.5 Chrome/148.0.7778.280 Electron/42.7.0 Safari/537.36 MSIX','2026-08-16 11:07:09','2026-08-16 11:07:09'),(40,4,'App\\Models\\User','login','Student logged in successfully',NULL,NULL,NULL,'127.0.0.1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Claude/1.30096.5 Chrome/148.0.7778.280 Electron/42.7.0 Safari/537.36 MSIX','2026-08-16 11:07:21','2026-08-16 11:07:21'),(41,4,'App\\Models\\User','logout','Student logged out',NULL,NULL,NULL,'127.0.0.1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Claude/1.30096.5 Chrome/148.0.7778.280 Electron/42.7.0 Safari/537.36 MSIX','2026-08-16 11:09:01','2026-08-16 11:09:01'),(42,6,'App\\Models\\User','login','Admin logged in successfully',NULL,NULL,NULL,'127.0.0.1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Claude/1.30096.5 Chrome/148.0.7778.280 Electron/42.7.0 Safari/537.36 MSIX','2026-08-16 11:09:13','2026-08-16 11:09:13'),(43,4,'App\\Models\\User','login','Student logged in successfully',NULL,NULL,NULL,'127.0.0.1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Claude/1.30096.5 Chrome/148.0.7778.280 Electron/42.7.0 Safari/537.36 MSIX','2026-08-16 11:18:37','2026-08-16 11:18:37'),(44,4,'App\\Models\\User','logout','Student logged out',NULL,NULL,NULL,'127.0.0.1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Claude/1.30096.5 Chrome/148.0.7778.280 Electron/42.7.0 Safari/537.36 MSIX','2026-08-16 11:19:44','2026-08-16 11:19:44'),(45,1,'App\\Models\\User','login','Admin logged in successfully',NULL,NULL,NULL,'127.0.0.1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Claude/1.30096.5 Chrome/148.0.7778.280 Electron/42.7.0 Safari/537.36 MSIX','2026-08-16 11:19:57','2026-08-16 11:19:57'),(46,4,'App\\Models\\User','login','Student logged in successfully',NULL,NULL,NULL,'127.0.0.1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Claude/1.32352.1 Chrome/148.0.7778.280 Electron/42.9.2 Safari/537.36 MSIX','2026-08-18 08:28:39','2026-08-18 08:28:39'),(47,1,'App\\Models\\User','login','Admin logged in successfully',NULL,NULL,NULL,'127.0.0.1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/151.0.0.0 Safari/537.36','2026-08-18 08:31:59','2026-08-18 08:31:59'),(48,4,'App\\Models\\User','login','Student logged in successfully',NULL,NULL,NULL,'127.0.0.1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/151.0.0.0 Safari/537.36','2026-08-18 08:42:47','2026-08-18 08:42:47'),(49,4,'App\\Models\\User','logout','Student logged out',NULL,NULL,NULL,'127.0.0.1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Claude/1.32352.1 Chrome/148.0.7778.280 Electron/42.9.2 Safari/537.36 MSIX','2026-08-18 09:03:09','2026-08-18 09:03:09'),(50,1,'App\\Models\\User','login','Admin logged in successfully',NULL,NULL,NULL,'127.0.0.1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Claude/1.32352.1 Chrome/148.0.7778.280 Electron/42.9.2 Safari/537.36 MSIX','2026-08-18 09:03:27','2026-08-18 09:03:27'),(51,1,'App\\Models\\User','login','Admin logged in successfully',NULL,NULL,NULL,'127.0.0.1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/153.0.0.0 Safari/537.36','2026-09-24 09:28:36','2026-09-24 09:28:36'),(52,1,'App\\Models\\User','login','Admin logged in successfully',NULL,NULL,NULL,'127.0.0.1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/154.0.0.0 Safari/537.36','2026-10-10 10:05:30','2026-10-10 10:05:30'),(53,1,'App\\Models\\User','login','Admin logged in successfully',NULL,NULL,NULL,'127.0.0.1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/154.0.0.0 Safari/537.36','2026-10-12 12:19:06','2026-10-12 12:19:06'),(54,1,'App\\Models\\User','logout','Admin logged out',NULL,NULL,NULL,'127.0.0.1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/154.0.0.0 Safari/537.36','2026-10-12 13:51:32','2026-10-12 13:51:32'),(55,1,'App\\Models\\User','login','Admin logged in successfully',NULL,NULL,NULL,'127.0.0.1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/154.0.0.0 Safari/537.36','2026-10-12 13:51:52','2026-10-12 13:51:52'),(56,1,'App\\Models\\User','login','Admin logged in successfully',NULL,NULL,NULL,'127.0.0.1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/154.0.0.0 Safari/537.36','2026-10-13 05:20:27','2026-10-13 05:20:27'),(57,1,'App\\Models\\User','login','Admin logged in successfully',NULL,NULL,NULL,'127.0.0.1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/155.0.0.0 Safari/537.36','2026-10-14 18:51:21','2026-10-14 18:51:21'),(58,1,'App\\Models\\User','logout','Admin logged out',NULL,NULL,NULL,'127.0.0.1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/155.0.0.0 Safari/537.36','2026-10-14 18:51:36','2026-10-14 18:51:36'),(59,1,'App\\Models\\User','login','Admin logged in successfully',NULL,NULL,NULL,'127.0.0.1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/155.0.0.0 Safari/537.36','2026-10-16 10:16:13','2026-10-16 10:16:13'),(60,9,'App\\Models\\User','login','Admin logged in successfully',NULL,NULL,NULL,'127.0.0.1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Claude/2.42304.0 Chrome/152.0.7977.149 Safari/537.36 MSIX','2026-10-16 12:00:12','2026-10-16 12:00:12'),(61,1,'App\\Models\\User','login','Admin logged in successfully',NULL,NULL,NULL,'127.0.0.1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/155.0.0.0 Safari/537.36','2026-10-16 12:00:17','2026-10-16 12:00:17'),(62,1,'App\\Models\\User','academic','Added teacher','teachers.store','POST',NULL,'127.0.0.1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/155.0.0.0 Safari/537.36','2026-10-16 12:07:30','2026-10-16 12:07:30'),(63,1,'App\\Models\\User','settings','Updated setting','settings.institution.update','PUT',NULL,'127.0.0.1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/155.0.0.0 Safari/537.36','2026-10-16 12:40:45','2026-10-16 12:40:45'),(64,1,'App\\Models\\User','academic','Reset password teacher: Mr. Isaac Adom','teachers.reset-password','POST','Mr. Isaac Adom','127.0.0.1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/155.0.0.0 Safari/537.36','2026-10-16 12:42:04','2026-10-16 12:42:04'),(65,1,'App\\Models\\User','logout','Admin logged out',NULL,NULL,NULL,'127.0.0.1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/155.0.0.0 Safari/537.36','2026-10-16 14:44:10','2026-10-16 14:44:10'),(66,1,'App\\Models\\User','login','Admin logged in successfully',NULL,NULL,NULL,'127.0.0.1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/155.0.0.0 Safari/537.36','2026-10-16 14:47:30','2026-10-16 14:47:30'),(67,1,'App\\Models\\User','login','Admin logged in successfully',NULL,NULL,NULL,'192.168.0.240','Mozilla/5.0 (Linux; Android 10; K) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/154.0.0.0 Mobile Safari/537.36','2026-10-16 14:51:27','2026-10-16 14:51:27'),(68,1,'App\\Models\\User','academic','Added teacher','teachers.store','POST',NULL,'127.0.0.1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/155.0.0.0 Safari/537.36','2026-10-16 14:52:24','2026-10-16 14:52:24'),(69,1,'App\\Models\\User','academic','Reset password teacher: MAXWELL ASANTE','teachers.reset-password','POST','MAXWELL ASANTE','127.0.0.1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/155.0.0.0 Safari/537.36','2026-10-16 14:53:11','2026-10-16 14:53:11'),(70,1,'App\\Models\\User','academic','Added teacher','teachers.store','POST',NULL,'192.168.0.240','Mozilla/5.0 (Linux; Android 10; K) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/154.0.0.0 Mobile Safari/537.36','2026-10-16 14:54:37','2026-10-16 14:54:37'),(71,1,'App\\Models\\User','academic','Create account teacher: Amoah Agyemang','teachers.create-account','POST','Amoah Agyemang','192.168.0.240','Mozilla/5.0 (Linux; Android 10; K) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/154.0.0.0 Mobile Safari/537.36','2026-10-16 14:55:18','2026-10-16 14:55:18'),(72,14,'App\\Models\\User','login','Admin logged in successfully',NULL,NULL,NULL,'192.168.0.226','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/154.0.0.0 Safari/537.36','2026-10-16 14:55:29','2026-10-16 14:55:29'),(73,1,'App\\Models\\User','login','Admin logged in successfully',NULL,NULL,NULL,'192.168.0.220','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/155.0.0.0 Safari/537.36','2026-10-16 14:58:34','2026-10-16 14:58:34'),(74,1,'App\\Models\\User','academic','Added teacher','teachers.store','POST',NULL,'192.168.0.240','Mozilla/5.0 (Linux; Android 10; K) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/154.0.0.0 Mobile Safari/537.36','2026-10-16 14:59:08','2026-10-16 14:59:08'),(75,1,'App\\Models\\User','academic','Create account teacher: Bimpong Oliver Baidoo','teachers.create-account','POST','Bimpong Oliver Baidoo','192.168.0.240','Mozilla/5.0 (Linux; Android 10; K) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/154.0.0.0 Mobile Safari/537.36','2026-10-16 14:59:18','2026-10-16 14:59:18'),(76,1,'App\\Models\\User','academic','Added teacher','teachers.store','POST',NULL,'192.168.0.240','Mozilla/5.0 (Linux; Android 10; K) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/154.0.0.0 Mobile Safari/537.36','2026-10-16 15:01:06','2026-10-16 15:01:06'),(77,1,'App\\Models\\User','academic','Create account teacher: Samuel Agbawu','teachers.create-account','POST','Samuel Agbawu','192.168.0.240','Mozilla/5.0 (Linux; Android 10; K) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/154.0.0.0 Mobile Safari/537.36','2026-10-16 15:01:18','2026-10-16 15:01:18'),(78,16,'App\\Models\\User','login','Admin logged in successfully',NULL,NULL,NULL,'192.168.0.185','Mozilla/5.0 (iPhone; CPU iPhone OS 18_7 like Mac OS X) AppleWebKit/605.1.15 (KHTML, like Gecko) Version/27.0.1 Mobile/15E148 Safari/604.1','2026-10-16 15:02:19','2026-10-16 15:02:19'),(79,1,'App\\Models\\User','academic','Added teacher','teachers.store','POST',NULL,'192.168.0.240','Mozilla/5.0 (Linux; Android 10; K) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/154.0.0.0 Mobile Safari/537.36','2026-10-16 15:03:28','2026-10-16 15:03:28'),(80,1,'App\\Models\\User','academic','Updated teacher: Diana Gyimah','teachers.update','PUT','Diana Gyimah','192.168.0.240','Mozilla/5.0 (Linux; Android 10; K) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/154.0.0.0 Mobile Safari/537.36','2026-10-16 15:05:38','2026-10-16 15:05:38'),(81,1,'App\\Models\\User','academic','Added teacher','teachers.store','POST',NULL,'192.168.0.240','Mozilla/5.0 (Linux; Android 10; K) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/154.0.0.0 Mobile Safari/537.36','2026-10-16 15:07:10','2026-10-16 15:07:10'),(82,1,'App\\Models\\User','academic','Create account teacher: Rebecca Atia','teachers.create-account','POST','Rebecca Atia','192.168.0.240','Mozilla/5.0 (Linux; Android 10; K) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/154.0.0.0 Mobile Safari/537.36','2026-10-16 15:07:28','2026-10-16 15:07:28'),(83,1,'App\\Models\\User','academic','Create account teacher: Rebecca Atia','teachers.create-account','POST','Rebecca Atia','192.168.0.240','Mozilla/5.0 (Linux; Android 10; K) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/154.0.0.0 Mobile Safari/537.36','2026-10-16 15:07:40','2026-10-16 15:07:40'),(84,15,'App\\Models\\User','login','Admin logged in successfully',NULL,NULL,NULL,'192.168.0.168','Mozilla/5.0 (Linux; Android 10; K) AppleWebKit/537.36 (KHTML, like Gecko) SamsungBrowser/29.0 Chrome/136.0.0.0 Mobile Safari/537.36','2026-10-16 15:08:50','2026-10-16 15:08:50'),(85,1,'App\\Models\\User','academic','Added teacher','teachers.store','POST',NULL,'127.0.0.1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/155.0.0.0 Safari/537.36','2026-10-16 15:09:18','2026-10-16 15:09:18'),(86,1,'App\\Models\\User','academic','Added teacher','teachers.store','POST',NULL,'192.168.0.220','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/155.0.0.0 Safari/537.36','2026-10-16 15:09:19','2026-10-16 15:09:19'),(87,1,'App\\Models\\User','academic','Reset password teacher: THEOPHILUS ATTA-OWUSU','teachers.reset-password','POST','THEOPHILUS ATTA-OWUSU','192.168.0.220','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/155.0.0.0 Safari/537.36','2026-10-16 15:11:18','2026-10-16 15:11:18'),(88,1,'App\\Models\\User','academic','Added teacher','teachers.store','POST',NULL,'127.0.0.1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/155.0.0.0 Safari/537.36','2026-10-16 15:12:50','2026-10-16 15:12:50'),(89,19,'App\\Models\\User','login','Admin logged in successfully',NULL,NULL,NULL,'192.168.0.31','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/155.0.0.0 Safari/537.36 Edg/155.0.0.0','2026-10-16 15:13:03','2026-10-16 15:13:03'),(90,21,'App\\Models\\User','login','Admin logged in successfully',NULL,NULL,NULL,'192.168.0.186','Mozilla/5.0 (Linux; U; Android 16; SM-A556E Build/BP4A.251205.006; wv) AppleWebKit/537.36 (KHTML, like Gecko) Version/4.0 Chrome/155.0.8059.43 Mobile Safari/537.36 OPR/99.6.2254.2363','2026-10-16 15:13:32','2026-10-16 15:13:32'),(91,1,'App\\Models\\User','academic','Create account teacher: Diana Gyimah','teachers.create-account','POST','Diana Gyimah','127.0.0.1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/155.0.0.0 Safari/537.36','2026-10-16 15:14:45','2026-10-16 15:14:45'),(92,1,'App\\Models\\User','academic','Updated teacher: Bimpong Oliver Baidoo','teachers.update','PUT','Bimpong Oliver Baidoo','127.0.0.1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/155.0.0.0 Safari/537.36','2026-10-16 15:15:39','2026-10-16 15:15:39'),(93,1,'App\\Models\\User','academic','Reset password teacher: Rebecca Atia','teachers.reset-password','POST','Rebecca Atia','127.0.0.1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/155.0.0.0 Safari/537.36','2026-10-16 15:16:10','2026-10-16 15:16:10'),(94,16,'App\\Models\\User','logout','Admin logged out',NULL,NULL,NULL,'192.168.0.185','Mozilla/5.0 (iPhone; CPU iPhone OS 18_7 like Mac OS X) AppleWebKit/605.1.15 (KHTML, like Gecko) Version/27.0.1 Mobile/15E148 Safari/604.1','2026-10-16 15:16:28','2026-10-16 15:16:28'),(95,16,'App\\Models\\User','login','Admin logged in successfully',NULL,NULL,NULL,'192.168.0.185','Mozilla/5.0 (iPhone; CPU iPhone OS 18_7 like Mac OS X) AppleWebKit/605.1.15 (KHTML, like Gecko) Version/27.0.1 Mobile/15E148 Safari/604.1','2026-10-16 15:17:31','2026-10-16 15:17:31'),(96,1,'App\\Models\\User','academic','Updated teacher: Amoah Agyemang','teachers.update','PUT','Amoah Agyemang','192.168.0.220','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/155.0.0.0 Safari/537.36','2026-10-16 15:17:44','2026-10-16 15:17:44'),(97,1,'App\\Models\\User','academic','Updated teacher: Bimpong Oliver Baidoo','teachers.update','PUT','Bimpong Oliver Baidoo','127.0.0.1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/155.0.0.0 Safari/537.36','2026-10-16 15:19:40','2026-10-16 15:19:40'),(98,16,'App\\Models\\User','login','Admin logged in successfully',NULL,NULL,NULL,'192.168.0.185','Mozilla/5.0 (iPhone; CPU iPhone OS 18_7 like Mac OS X) AppleWebKit/605.1.15 (KHTML, like Gecko) Version/27.0.1 Mobile/15E148 Safari/604.1','2026-10-16 15:20:58','2026-10-16 15:20:58'),(99,1,'App\\Models\\User','academic','Added teacher','teachers.store','POST',NULL,'192.168.0.220','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/155.0.0.0 Safari/537.36','2026-10-16 15:21:02','2026-10-16 15:21:02'),(100,1,'App\\Models\\User','academic','Reset password teacher: AGYAPONG STEPHEN','teachers.reset-password','POST','AGYAPONG STEPHEN','192.168.0.220','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/155.0.0.0 Safari/537.36','2026-10-16 15:21:46','2026-10-16 15:21:46'),(101,1,'App\\Models\\User','academic','Reset password teacher: AGYAPONG STEPHEN','teachers.reset-password','POST','AGYAPONG STEPHEN','192.168.0.220','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/155.0.0.0 Safari/537.36','2026-10-16 15:25:14','2026-10-16 15:25:14'),(102,1,'App\\Models\\User','academic','Reset password teacher: Samuel Agbawu','teachers.reset-password','POST','Samuel Agbawu','192.168.0.220','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/155.0.0.0 Safari/537.36','2026-10-16 15:25:59','2026-10-16 15:25:59'),(103,17,'App\\Models\\User','login','Admin logged in successfully',NULL,NULL,NULL,'192.168.0.172','Mozilla/5.0 (Linux; Android 10; K) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/151.0.0.0 Mobile Safari/537.36','2026-10-16 15:27:11','2026-10-16 15:27:11'),(104,1,'App\\Models\\User','academic','Updated teacher: Diana Gyimah','teachers.update','PUT','Diana Gyimah','127.0.0.1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/155.0.0.0 Safari/537.36','2026-10-16 15:30:33','2026-10-16 15:30:33'),(105,1,'App\\Models\\User','academic','Reset password teacher: MR. SOLOMON ARHIN','teachers.reset-password','POST','MR. SOLOMON ARHIN','192.168.0.220','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/155.0.0.0 Safari/537.36','2026-10-16 15:31:55','2026-10-16 15:31:55'),(106,1,'App\\Models\\User','academic','Reset password teacher: Diana Gyimah','teachers.reset-password','POST','Diana Gyimah','127.0.0.1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/155.0.0.0 Safari/537.36','2026-10-16 15:32:08','2026-10-16 15:32:08'),(107,20,'App\\Models\\User','login','Admin logged in successfully',NULL,NULL,NULL,'192.168.0.84','Mozilla/5.0 (iPhone; CPU iPhone OS 18_3 like Mac OS X) AppleWebKit/605.1.15 (KHTML, like Gecko) Version/18.3 Mobile/15E148 Safari/604.1','2026-10-16 15:33:26','2026-10-16 15:33:26'),(108,22,'App\\Models\\User','login','Admin logged in successfully',NULL,NULL,NULL,'192.168.0.15','Mozilla/5.0 (Linux; Android 10; K) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/145.0.0.0 Mobile Safari/537.36','2026-10-16 15:33:27','2026-10-16 15:33:27'),(109,1,'App\\Models\\User','academic','Updated teacher: MR. SOLOMON ARHIN','teachers.update','PUT','MR. SOLOMON ARHIN','192.168.0.220','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/155.0.0.0 Safari/537.36','2026-10-16 15:34:31','2026-10-16 15:34:31'),(110,1,'App\\Models\\User','academic','Reset password teacher: Samuel Agbawu','teachers.reset-password','POST','Samuel Agbawu','192.168.0.220','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/155.0.0.0 Safari/537.36','2026-10-16 15:35:59','2026-10-16 15:35:59'),(111,14,'App\\Models\\User','scores','Saved score sheet: Basic 3A','scores.save','POST','Basic 3A','192.168.0.226','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/154.0.0.0 Safari/537.36','2026-10-16 15:39:28','2026-10-16 15:39:28'),(112,14,'App\\Models\\User','logout','Admin logged out',NULL,NULL,NULL,'192.168.0.226','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/154.0.0.0 Safari/537.36','2026-10-16 15:45:22','2026-10-16 15:45:22'),(113,1,'App\\Models\\User','login','Admin logged in successfully',NULL,NULL,NULL,'127.0.0.1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/155.0.0.0 Safari/537.36','2026-10-17 02:20:35','2026-10-17 02:20:35'),(114,1,'App\\Models\\User','login','Admin logged in successfully',NULL,NULL,NULL,'127.0.0.1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/155.0.0.0 Safari/537.36','2026-10-19 04:13:23','2026-10-19 04:13:23');
/*!40000 ALTER TABLE `activity_logs` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `admission_applications`
--

DROP TABLE IF EXISTS `admission_applications`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `admission_applications` (
  `id` bigint(20) unsigned NOT NULL AUTO_INCREMENT,
  `index_number` varchar(255) NOT NULL,
  `full_name` varchar(255) NOT NULL,
  `academic_year_id` bigint(20) unsigned DEFAULT NULL,
  `programme_id` bigint(20) unsigned DEFAULT NULL,
  `boarding_status` enum('day','boarder') DEFAULT NULL,
  `gender` enum('Male','Female','Other') DEFAULT NULL,
  `date_of_birth` date DEFAULT NULL,
  `phone` varchar(20) DEFAULT NULL,
  `alternate_phone` varchar(20) DEFAULT NULL,
  `whatsapp_number` varchar(20) DEFAULT NULL,
  `email` varchar(255) DEFAULT NULL,
  `father_name` varchar(255) DEFAULT NULL,
  `mother_name` varchar(255) DEFAULT NULL,
  `father_occupation` varchar(255) DEFAULT NULL,
  `mother_occupation` varchar(255) DEFAULT NULL,
  `guardian_name` varchar(255) DEFAULT NULL,
  `address` text DEFAULT NULL,
  `town` varchar(255) DEFAULT NULL,
  `region` varchar(255) DEFAULT NULL,
  `district` varchar(255) DEFAULT NULL,
  `digital_address` varchar(255) DEFAULT NULL,
  `ghana_card_number` varchar(255) DEFAULT NULL,
  `jhs_attended` varchar(255) DEFAULT NULL,
  `jhs_type` enum('Public','Private') DEFAULT NULL,
  `aggregate_score` varchar(10) DEFAULT NULL,
  `nationality` varchar(255) DEFAULT NULL,
  `religion` varchar(255) DEFAULT NULL,
  `place_of_birth` varchar(255) DEFAULT NULL,
  `photo_path` varchar(255) DEFAULT NULL,
  `password` varchar(255) DEFAULT NULL,
  `status` enum('placed','payment_pending','paid','submitted','admitted','rejected') NOT NULL DEFAULT 'placed',
  `fee_amount` decimal(8,2) DEFAULT NULL,
  `paid_at` timestamp NULL DEFAULT NULL,
  `submitted_at` timestamp NULL DEFAULT NULL,
  `reviewed_by` bigint(20) unsigned DEFAULT NULL,
  `reviewed_at` timestamp NULL DEFAULT NULL,
  `review_notes` text DEFAULT NULL,
  `student_id` bigint(20) unsigned DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `admission_applications_index_number_unique` (`index_number`),
  KEY `admission_applications_academic_year_id_foreign` (`academic_year_id`),
  KEY `admission_applications_programme_id_foreign` (`programme_id`),
  KEY `admission_applications_reviewed_by_foreign` (`reviewed_by`),
  KEY `admission_applications_student_id_foreign` (`student_id`),
  CONSTRAINT `admission_applications_academic_year_id_foreign` FOREIGN KEY (`academic_year_id`) REFERENCES `academic_years` (`id`) ON DELETE SET NULL,
  CONSTRAINT `admission_applications_programme_id_foreign` FOREIGN KEY (`programme_id`) REFERENCES `programmes` (`id`) ON DELETE SET NULL,
  CONSTRAINT `admission_applications_reviewed_by_foreign` FOREIGN KEY (`reviewed_by`) REFERENCES `users` (`id`) ON DELETE SET NULL,
  CONSTRAINT `admission_applications_student_id_foreign` FOREIGN KEY (`student_id`) REFERENCES `students` (`id`) ON DELETE SET NULL
) ENGINE=InnoDB AUTO_INCREMENT=6 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `admission_applications`
--

LOCK TABLES `admission_applications` WRITE;
/*!40000 ALTER TABLE `admission_applications` DISABLE KEYS */;
INSERT INTO `admission_applications` VALUES (1,'5000001234','TEST APPLICANT ONE',1,1,'day','Female','2009-05-04','0244000000',NULL,NULL,NULL,'Kwame Test','Ama Test',NULL,NULL,NULL,'P.O. Box 123, Kumasi',NULL,NULL,NULL,NULL,NULL,'St Peter JHS','Public',NULL,'Ghanaian',NULL,NULL,NULL,'$2y$12$kWFfpyDGlSpL9Lo2G49WDecpf.4pzxhZvrTyTyoWSknEf3zf49.Xi','admitted',50.00,'2026-08-16 09:05:55','2026-08-16 09:06:18',1,'2026-08-16 09:07:26',NULL,2,'2026-08-16 09:03:09','2026-08-16 09:07:26'),(2,'5000005678','WEBHOOK TEST APPLICANT',NULL,1,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,'paid',50.00,'2026-08-16 09:09:34',NULL,NULL,NULL,NULL,NULL,'2026-08-16 09:08:52','2026-08-16 09:09:34');
/*!40000 ALTER TABLE `admission_applications` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `admission_payments`
--

DROP TABLE IF EXISTS `admission_payments`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `admission_payments` (
  `id` bigint(20) unsigned NOT NULL AUTO_INCREMENT,
  `admission_application_id` bigint(20) unsigned NOT NULL,
  `order_reference` varchar(255) NOT NULL,
  `speso_reference` varchar(255) DEFAULT NULL,
  `network` varchar(10) DEFAULT NULL,
  `mobile` varchar(20) NOT NULL,
  `amount` decimal(8,2) NOT NULL,
  `status` enum('pending','processing','completed','failed') NOT NULL DEFAULT 'pending',
  `raw_response` longtext CHARACTER SET utf8mb4 COLLATE utf8mb4_bin DEFAULT NULL CHECK (json_valid(`raw_response`)),
  `completed_at` timestamp NULL DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `admission_payments_order_reference_unique` (`order_reference`),
  KEY `admission_payments_admission_application_id_foreign` (`admission_application_id`),
  CONSTRAINT `admission_payments_admission_application_id_foreign` FOREIGN KEY (`admission_application_id`) REFERENCES `admission_applications` (`id`) ON DELETE CASCADE
) ENGINE=InnoDB AUTO_INCREMENT=4 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `admission_payments`
--

LOCK TABLES `admission_payments` WRITE;
/*!40000 ALTER TABLE `admission_payments` DISABLE KEYS */;
INSERT INTO `admission_payments` VALUES (1,1,'ADM-A41DKQGRW9',NULL,'MTN','0244000000',50.00,'failed',NULL,NULL,'2026-08-16 09:05:35','2026-08-16 09:05:35'),(2,1,'ADM-TESTPAID01','SPESO-TEST-001','MTN','0244000000',50.00,'completed',NULL,'2026-08-16 09:05:55','2026-08-16 09:05:55','2026-08-16 09:05:55'),(3,2,'ADM-WEBHOOKTEST01','SPESO-REF-999','MTN','0244000001',50.00,'completed','{\"order_id\":\"ADM-WEBHOOKTEST01\",\"speso_reference\":\"SPESO-REF-999\",\"status\":\"completed\",\"amount\":50}','2026-08-16 09:09:34','2026-08-16 09:08:52','2026-08-16 09:09:34');
/*!40000 ALTER TABLE `admission_payments` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `assessment_components`
--

DROP TABLE IF EXISTS `assessment_components`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `assessment_components` (
  `id` bigint(20) unsigned NOT NULL AUTO_INCREMENT,
  `level` smallint(5) unsigned NOT NULL,
  `label` varchar(255) NOT NULL,
  `type` varchar(10) NOT NULL DEFAULT 'class',
  `max_mark` decimal(5,2) NOT NULL,
  `position` int(10) unsigned NOT NULL DEFAULT 0,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `assessment_components_level_label_unique` (`level`,`label`),
  KEY `assessment_components_level_position_index` (`level`,`position`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `assessment_components`
--

LOCK TABLES `assessment_components` WRITE;
/*!40000 ALTER TABLE `assessment_components` DISABLE KEYS */;
/*!40000 ALTER TABLE `assessment_components` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `assignment_class_groups`
--

DROP TABLE IF EXISTS `assignment_class_groups`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `assignment_class_groups` (
  `id` bigint(20) unsigned NOT NULL AUTO_INCREMENT,
  `assignment_id` bigint(20) unsigned NOT NULL,
  `class_group_id` bigint(20) unsigned NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `assignment_class_groups_assignment_id_class_group_id_unique` (`assignment_id`,`class_group_id`),
  KEY `assignment_class_groups_class_group_id_foreign` (`class_group_id`),
  CONSTRAINT `assignment_class_groups_assignment_id_foreign` FOREIGN KEY (`assignment_id`) REFERENCES `assignments` (`id`) ON DELETE CASCADE,
  CONSTRAINT `assignment_class_groups_class_group_id_foreign` FOREIGN KEY (`class_group_id`) REFERENCES `class_groups` (`id`) ON DELETE CASCADE
) ENGINE=InnoDB AUTO_INCREMENT=2 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `assignment_class_groups`
--

LOCK TABLES `assignment_class_groups` WRITE;
/*!40000 ALTER TABLE `assignment_class_groups` DISABLE KEYS */;
INSERT INTO `assignment_class_groups` VALUES (1,1,3,NULL,NULL);
/*!40000 ALTER TABLE `assignment_class_groups` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `assignment_submissions`
--

DROP TABLE IF EXISTS `assignment_submissions`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `assignment_submissions` (
  `id` bigint(20) unsigned NOT NULL AUTO_INCREMENT,
  `assignment_id` bigint(20) unsigned NOT NULL,
  `student_id` bigint(20) unsigned NOT NULL,
  `submission_text` text DEFAULT NULL,
  `file_path` varchar(255) DEFAULT NULL,
  `file_name` varchar(255) DEFAULT NULL,
  `submitted_at` timestamp NULL DEFAULT NULL,
  `is_late` tinyint(1) NOT NULL DEFAULT 0,
  `score` decimal(8,2) DEFAULT NULL,
  `feedback` text DEFAULT NULL,
  `graded_by` bigint(20) unsigned DEFAULT NULL,
  `graded_at` timestamp NULL DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `assignment_submissions_assignment_id_student_id_unique` (`assignment_id`,`student_id`),
  KEY `assignment_submissions_student_id_foreign` (`student_id`),
  KEY `assignment_submissions_graded_by_foreign` (`graded_by`),
  CONSTRAINT `assignment_submissions_assignment_id_foreign` FOREIGN KEY (`assignment_id`) REFERENCES `assignments` (`id`) ON DELETE CASCADE,
  CONSTRAINT `assignment_submissions_graded_by_foreign` FOREIGN KEY (`graded_by`) REFERENCES `users` (`id`) ON DELETE SET NULL,
  CONSTRAINT `assignment_submissions_student_id_foreign` FOREIGN KEY (`student_id`) REFERENCES `students` (`id`) ON DELETE CASCADE
) ENGINE=InnoDB AUTO_INCREMENT=3 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `assignment_submissions`
--

LOCK TABLES `assignment_submissions` WRITE;
/*!40000 ALTER TABLE `assignment_submissions` DISABLE KEYS */;
INSERT INTO `assignment_submissions` VALUES (1,1,1,'My favourite book is \"Things Fall Apart\" by Chinua Achebe because it teaches about Igbo culture and tradition in a powerful way.',NULL,NULL,'2026-08-16 10:38:49',0,18.00,'Well written, good use of examples.',1,'2026-08-16 10:40:44','2026-08-16 10:38:49','2026-08-16 10:40:44');
/*!40000 ALTER TABLE `assignment_submissions` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `assignments`
--

DROP TABLE IF EXISTS `assignments`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `assignments` (
  `id` bigint(20) unsigned NOT NULL AUTO_INCREMENT,
  `title` varchar(255) NOT NULL,
  `description` text DEFAULT NULL,
  `attachment_path` varchar(255) DEFAULT NULL,
  `attachment_name` varchar(255) DEFAULT NULL,
  `subject_id` bigint(20) unsigned NOT NULL,
  `created_by` bigint(20) unsigned NOT NULL,
  `due_at` datetime NOT NULL,
  `allow_late_submission` tinyint(1) NOT NULL DEFAULT 0,
  `max_score` decimal(8,2) DEFAULT NULL,
  `is_active` tinyint(1) NOT NULL DEFAULT 1,
  `notified_at` timestamp NULL DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`),
  KEY `assignments_subject_id_foreign` (`subject_id`),
  KEY `assignments_created_by_foreign` (`created_by`),
  CONSTRAINT `assignments_created_by_foreign` FOREIGN KEY (`created_by`) REFERENCES `users` (`id`) ON DELETE CASCADE,
  CONSTRAINT `assignments_subject_id_foreign` FOREIGN KEY (`subject_id`) REFERENCES `subjects` (`id`) ON DELETE CASCADE
) ENGINE=InnoDB AUTO_INCREMENT=2 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `assignments`
--

LOCK TABLES `assignments` WRITE;
/*!40000 ALTER TABLE `assignments` DISABLE KEYS */;
INSERT INTO `assignments` VALUES (1,'Essay: My Favourite Book','Write a 300-word essay about your favourite book and why you enjoyed it.',NULL,NULL,2,1,'2026-08-23 10:37:00',0,NULL,1,'2026-08-16 10:37:25','2026-08-16 10:37:21','2026-08-16 10:37:25');
/*!40000 ALTER TABLE `assignments` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `biometric_devices`
--

DROP TABLE IF EXISTS `biometric_devices`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `biometric_devices` (
  `id` bigint(20) unsigned NOT NULL AUTO_INCREMENT,
  `serial_number` varchar(255) NOT NULL,
  `name` varchar(255) NOT NULL,
  `location` varchar(255) DEFAULT NULL,
  `last_seen_at` timestamp NULL DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `biometric_devices_serial_number_unique` (`serial_number`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `biometric_devices`
--

LOCK TABLES `biometric_devices` WRITE;
/*!40000 ALTER TABLE `biometric_devices` DISABLE KEYS */;
/*!40000 ALTER TABLE `biometric_devices` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `biometric_logs`
--

DROP TABLE IF EXISTS `biometric_logs`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `biometric_logs` (
  `id` bigint(20) unsigned NOT NULL AUTO_INCREMENT,
  `biometric_device_id` bigint(20) unsigned DEFAULT NULL,
  `device_user_id` varchar(255) NOT NULL,
  `punched_at` datetime NOT NULL,
  `verify_mode` varchar(255) DEFAULT NULL,
  `raw_payload` text DEFAULT NULL,
  `student_id` bigint(20) unsigned DEFAULT NULL,
  `timetable_entry_id` bigint(20) unsigned DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`),
  KEY `biometric_logs_biometric_device_id_foreign` (`biometric_device_id`),
  KEY `biometric_logs_student_id_foreign` (`student_id`),
  KEY `biometric_logs_timetable_entry_id_foreign` (`timetable_entry_id`),
  CONSTRAINT `biometric_logs_biometric_device_id_foreign` FOREIGN KEY (`biometric_device_id`) REFERENCES `biometric_devices` (`id`) ON DELETE SET NULL,
  CONSTRAINT `biometric_logs_student_id_foreign` FOREIGN KEY (`student_id`) REFERENCES `students` (`id`) ON DELETE SET NULL,
  CONSTRAINT `biometric_logs_timetable_entry_id_foreign` FOREIGN KEY (`timetable_entry_id`) REFERENCES `timetable_entries` (`id`) ON DELETE SET NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `biometric_logs`
--

LOCK TABLES `biometric_logs` WRITE;
/*!40000 ALTER TABLE `biometric_logs` DISABLE KEYS */;
/*!40000 ALTER TABLE `biometric_logs` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `biometric_registrations`
--

DROP TABLE IF EXISTS `biometric_registrations`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `biometric_registrations` (
  `id` bigint(20) unsigned NOT NULL AUTO_INCREMENT,
  `student_id` bigint(20) unsigned NOT NULL,
  `semester_id` bigint(20) unsigned NOT NULL,
  `verified_at` datetime NOT NULL,
  `source` enum('device','manual') NOT NULL DEFAULT 'device',
  `verified_by` bigint(20) unsigned DEFAULT NULL,
  `biometric_log_id` bigint(20) unsigned DEFAULT NULL,
  `notes` text DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `biometric_registrations_student_id_semester_id_unique` (`student_id`,`semester_id`),
  KEY `biometric_registrations_semester_id_foreign` (`semester_id`),
  KEY `biometric_registrations_verified_by_foreign` (`verified_by`),
  KEY `biometric_registrations_biometric_log_id_foreign` (`biometric_log_id`),
  CONSTRAINT `biometric_registrations_biometric_log_id_foreign` FOREIGN KEY (`biometric_log_id`) REFERENCES `biometric_logs` (`id`) ON DELETE SET NULL,
  CONSTRAINT `biometric_registrations_semester_id_foreign` FOREIGN KEY (`semester_id`) REFERENCES `semesters` (`id`) ON DELETE CASCADE,
  CONSTRAINT `biometric_registrations_student_id_foreign` FOREIGN KEY (`student_id`) REFERENCES `students` (`id`) ON DELETE CASCADE,
  CONSTRAINT `biometric_registrations_verified_by_foreign` FOREIGN KEY (`verified_by`) REFERENCES `users` (`id`) ON DELETE SET NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `biometric_registrations`
--

LOCK TABLES `biometric_registrations` WRITE;
/*!40000 ALTER TABLE `biometric_registrations` DISABLE KEYS */;
/*!40000 ALTER TABLE `biometric_registrations` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `ca_score_settings`
--

DROP TABLE IF EXISTS `ca_score_settings`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `ca_score_settings` (
  `id` bigint(20) unsigned NOT NULL AUTO_INCREMENT,
  `level` smallint(5) unsigned NOT NULL,
  `attendance_max` decimal(5,2) NOT NULL,
  `project_max` decimal(5,2) NOT NULL,
  `assignment_max` decimal(5,2) NOT NULL,
  `mid_semester_max` decimal(5,2) NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `ca_score_settings_level_unique` (`level`)
) ENGINE=InnoDB AUTO_INCREMENT=2 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `ca_score_settings`
--

LOCK TABLES `ca_score_settings` WRITE;
/*!40000 ALTER TABLE `ca_score_settings` DISABLE KEYS */;
INSERT INTO `ca_score_settings` VALUES (1,13,10.00,20.00,10.00,20.00,'2026-08-16 04:35:45','2026-08-16 04:35:45');
/*!40000 ALTER TABLE `ca_score_settings` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `cache`
--

DROP TABLE IF EXISTS `cache`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `cache` (
  `key` varchar(255) NOT NULL,
  `value` mediumtext NOT NULL,
  `expiration` int(11) NOT NULL,
  PRIMARY KEY (`key`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `cache`
--

LOCK TABLES `cache` WRITE;
/*!40000 ALTER TABLE `cache` DISABLE KEYS */;
INSERT INTO `cache` VALUES ('schoolmanagementsystem_cache_spatie.permission.cache','a:3:{s:5:\"alias\";a:4:{s:1:\"a\";s:2:\"id\";s:1:\"b\";s:4:\"name\";s:1:\"c\";s:10:\"guard_name\";s:1:\"r\";s:5:\"roles\";}s:11:\"permissions\";a:26:{i:0;a:4:{s:1:\"a\";i:1;s:1:\"b\";s:15:\"manage-students\";s:1:\"c\";s:3:\"web\";s:1:\"r\";a:1:{i:0;i:1;}}i:1;a:4:{s:1:\"a\";i:2;s:1:\"b\";s:22:\"view-student-directory\";s:1:\"c\";s:3:\"web\";s:1:\"r\";a:3:{i:0;i:1;i:1;i:2;i:2;i:3;}}i:2;a:3:{s:1:\"a\";i:3;s:1:\"b\";s:17:\"manage-programmes\";s:1:\"c\";s:3:\"web\";}i:3;a:4:{s:1:\"a\";i:4;s:1:\"b\";s:16:\"manage-semesters\";s:1:\"c\";s:3:\"web\";s:1:\"r\";a:1:{i:0;i:1;}}i:4;a:4:{s:1:\"a\";i:5;s:1:\"b\";s:15:\"manage-subjects\";s:1:\"c\";s:3:\"web\";s:1:\"r\";a:2:{i:0;i:1;i:1;i:4;}}i:5;a:4:{s:1:\"a\";i:6;s:1:\"b\";s:14:\"manage-results\";s:1:\"c\";s:3:\"web\";s:1:\"r\";a:2:{i:0;i:1;i:1;i:4;}}i:6;a:4:{s:1:\"a\";i:7;s:1:\"b\";s:12:\"view-results\";s:1:\"c\";s:3:\"web\";s:1:\"r\";a:4:{i:0;i:1;i:1;i:3;i:2;i:4;i:3;i:5;}}i:7;a:4:{s:1:\"a\";i:8;s:1:\"b\";s:11:\"manage-fees\";s:1:\"c\";s:3:\"web\";s:1:\"r\";a:2:{i:0;i:1;i:1;i:2;}}i:8;a:3:{s:1:\"a\";i:9;s:1:\"b\";s:18:\"manage-transcripts\";s:1:\"c\";s:3:\"web\";}i:9;a:4:{s:1:\"a\";i:10;s:1:\"b\";s:12:\"view-reports\";s:1:\"c\";s:3:\"web\";s:1:\"r\";a:3:{i:0;i:1;i:1;i:2;i:2;i:3;}}i:10;a:4:{s:1:\"a\";i:11;s:1:\"b\";s:8:\"send-sms\";s:1:\"c\";s:3:\"web\";s:1:\"r\";a:1:{i:0;i:1;}}i:11;a:4:{s:1:\"a\";i:12;s:1:\"b\";s:15:\"manage-settings\";s:1:\"c\";s:3:\"web\";s:1:\"r\";a:1:{i:0;i:1;}}i:12;a:4:{s:1:\"a\";i:13;s:1:\"b\";s:12:\"manage-users\";s:1:\"c\";s:3:\"web\";s:1:\"r\";a:1:{i:0;i:1;}}i:13;a:4:{s:1:\"a\";i:14;s:1:\"b\";s:12:\"manage-roles\";s:1:\"c\";s:3:\"web\";s:1:\"r\";a:1:{i:0;i:1;}}i:14;a:4:{s:1:\"a\";i:15;s:1:\"b\";s:18:\"view-activity-logs\";s:1:\"c\";s:3:\"web\";s:1:\"r\";a:1:{i:0;i:1;}}i:15;a:4:{s:1:\"a\";i:16;s:1:\"b\";s:20:\"manage-import-export\";s:1:\"c\";s:3:\"web\";s:1:\"r\";a:1:{i:0;i:1;}}i:16;a:3:{s:1:\"a\";i:17;s:1:\"b\";s:16:\"manage-biometric\";s:1:\"c\";s:3:\"web\";}i:17;a:4:{s:1:\"a\";i:18;s:1:\"b\";s:14:\"manage-classes\";s:1:\"c\";s:3:\"web\";s:1:\"r\";a:2:{i:0;i:1;i:1;i:4;}}i:18;a:4:{s:1:\"a\";i:19;s:1:\"b\";s:16:\"manage-timetable\";s:1:\"c\";s:3:\"web\";s:1:\"r\";a:2:{i:0;i:1;i:1;i:4;}}i:19;a:4:{s:1:\"a\";i:20;s:1:\"b\";s:28:\"manage-continuous-assessment\";s:1:\"c\";s:3:\"web\";s:1:\"r\";a:3:{i:0;i:1;i:1;i:4;i:2;i:5;}}i:20;a:3:{s:1:\"a\";i:21;s:1:\"b\";s:13:\"manage-houses\";s:1:\"c\";s:3:\"web\";}i:21;a:3:{s:1:\"a\";i:22;s:1:\"b\";s:17:\"manage-admissions\";s:1:\"c\";s:3:\"web\";}i:22;a:4:{s:1:\"a\";i:23;s:1:\"b\";s:14:\"manage-quizzes\";s:1:\"c\";s:3:\"web\";s:1:\"r\";a:3:{i:0;i:1;i:1;i:4;i:2;i:5;}}i:23;a:4:{s:1:\"a\";i:24;s:1:\"b\";s:18:\"manage-assignments\";s:1:\"c\";s:3:\"web\";s:1:\"r\";a:3:{i:0;i:1;i:1;i:4;i:2;i:5;}}i:24;a:4:{s:1:\"a\";i:25;s:1:\"b\";s:12:\"enter-scores\";s:1:\"c\";s:3:\"web\";s:1:\"r\";a:3:{i:0;i:1;i:1;i:4;i:2;i:5;}}i:25;a:4:{s:1:\"a\";i:26;s:1:\"b\";s:19:\"manage-term-reports\";s:1:\"c\";s:3:\"web\";s:1:\"r\";a:4:{i:0;i:1;i:1;i:3;i:2;i:4;i:3;i:5;}}}s:5:\"roles\";a:5:{i:0;a:3:{s:1:\"a\";i:1;s:1:\"b\";s:11:\"Super Admin\";s:1:\"c\";s:3:\"web\";}i:1;a:3:{s:1:\"a\";i:2;s:1:\"b\";s:10:\"Accountant\";s:1:\"c\";s:3:\"web\";}i:2;a:3:{s:1:\"a\";i:3;s:1:\"b\";s:12:\"Head Teacher\";s:1:\"c\";s:3:\"web\";}i:3;a:3:{s:1:\"a\";i:4;s:1:\"b\";s:13:\"Exams Officer\";s:1:\"c\";s:3:\"web\";}i:4;a:3:{s:1:\"a\";i:5;s:1:\"b\";s:7:\"Teacher\";s:1:\"c\";s:3:\"web\";}}}',1792469604),('schoolmanagementsystem_cache_staff-login|admin@demo.school|192.168.0.129','i:1;',1792163581),('schoolmanagementsystem_cache_staff-login|admin@demo.school|192.168.0.129:timer','i:1792163581;',1792163581),('schoolmanagementsystem_cache_staff-login|admin@example.com|192.168.0.129','i:4;',1792161993),('schoolmanagementsystem_cache_staff-login|admin@example.com|192.168.0.129:timer','i:1792161993;',1792161993),('schoolmanagementsystem_cache_staff-login|devoduro@gmail.com|127.0.0.1','i:1;',1792152198),('schoolmanagementsystem_cache_staff-login|devoduro@gmail.com|127.0.0.1:timer','i:1792152198;',1792152198),('schoolmanagementsystem_cache_staff-login|dianagyimah198@gmail.com|192.168.0.15','i:5;',1792164826),('schoolmanagementsystem_cache_staff-login|dianagyimah198@gmail.com|192.168.0.15:timer','i:1792164826;',1792164826),('schoolmanagementsystem_cache_staff-login|oliverbaidoo7@icloud.com|192.168.0.185','i:1;',1792163156),('schoolmanagementsystem_cache_staff-login|oliverbaidoo7@icloud.com|192.168.0.185:timer','i:1792163156;',1792163156),('schoolmanagementsystem_cache_staff-login|rebeccaatia30@gmail.com|192.168.0.182','i:2;',1792166192),('schoolmanagementsystem_cache_staff-login|rebeccaatia30@gmail.com|192.168.0.182:timer','i:1792166192;',1792166192),('schoolmanagementsystem_cache_staff-login|solomonpent1992@gmail.com|192.168.0.84','i:1;',1792165042),('schoolmanagementsystem_cache_staff-login|solomonpent1992@gmail.com|192.168.0.84:timer','i:1792165042;',1792165042);
/*!40000 ALTER TABLE `cache` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `cache_locks`
--

DROP TABLE IF EXISTS `cache_locks`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `cache_locks` (
  `key` varchar(255) NOT NULL,
  `owner` varchar(255) NOT NULL,
  `expiration` int(11) NOT NULL,
  PRIMARY KEY (`key`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `cache_locks`
--

LOCK TABLES `cache_locks` WRITE;
/*!40000 ALTER TABLE `cache_locks` DISABLE KEYS */;
/*!40000 ALTER TABLE `cache_locks` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `campus_attendances`
--

DROP TABLE IF EXISTS `campus_attendances`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `campus_attendances` (
  `id` bigint(20) unsigned NOT NULL AUTO_INCREMENT,
  `student_id` bigint(20) unsigned DEFAULT NULL,
  `biometric_device_id` bigint(20) unsigned DEFAULT NULL,
  `biometric_log_id` bigint(20) unsigned DEFAULT NULL,
  `direction` enum('in','out') NOT NULL,
  `occurred_at` datetime NOT NULL,
  `sms_log_id` bigint(20) unsigned DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`),
  KEY `campus_attendances_biometric_device_id_foreign` (`biometric_device_id`),
  KEY `campus_attendances_biometric_log_id_foreign` (`biometric_log_id`),
  KEY `campus_attendances_sms_log_id_foreign` (`sms_log_id`),
  KEY `campus_attendances_student_id_occurred_at_index` (`student_id`,`occurred_at`),
  CONSTRAINT `campus_attendances_biometric_device_id_foreign` FOREIGN KEY (`biometric_device_id`) REFERENCES `biometric_devices` (`id`) ON DELETE SET NULL,
  CONSTRAINT `campus_attendances_biometric_log_id_foreign` FOREIGN KEY (`biometric_log_id`) REFERENCES `biometric_logs` (`id`) ON DELETE SET NULL,
  CONSTRAINT `campus_attendances_sms_log_id_foreign` FOREIGN KEY (`sms_log_id`) REFERENCES `sms_logs` (`id`) ON DELETE SET NULL,
  CONSTRAINT `campus_attendances_student_id_foreign` FOREIGN KEY (`student_id`) REFERENCES `students` (`id`) ON DELETE SET NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `campus_attendances`
--

LOCK TABLES `campus_attendances` WRITE;
/*!40000 ALTER TABLE `campus_attendances` DISABLE KEYS */;
/*!40000 ALTER TABLE `campus_attendances` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `class_groups`
--

DROP TABLE IF EXISTS `class_groups`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `class_groups` (
  `id` bigint(20) unsigned NOT NULL AUTO_INCREMENT,
  `programme_id` bigint(20) unsigned DEFAULT NULL,
  `level` smallint(5) unsigned NOT NULL,
  `name` varchar(255) NOT NULL,
  `class_teacher_id` bigint(20) unsigned DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `class_groups_name_unique` (`name`),
  KEY `class_groups_class_teacher_id_foreign` (`class_teacher_id`),
  KEY `class_groups_programme_id_index` (`programme_id`),
  CONSTRAINT `class_groups_class_teacher_id_foreign` FOREIGN KEY (`class_teacher_id`) REFERENCES `teachers` (`id`) ON DELETE SET NULL,
  CONSTRAINT `class_groups_programme_id_foreign` FOREIGN KEY (`programme_id`) REFERENCES `programmes` (`id`) ON DELETE CASCADE
) ENGINE=InnoDB AUTO_INCREMENT=17 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `class_groups`
--

LOCK TABLES `class_groups` WRITE;
/*!40000 ALTER TABLE `class_groups` DISABLE KEYS */;
INSERT INTO `class_groups` VALUES (1,1,12,'Science 1A',13,'2026-08-16 04:21:20','2026-10-16 12:07:15'),(2,1,12,'Science 1B',NULL,'2026-08-16 04:24:36','2026-08-16 04:24:36'),(3,1,13,'Science 2A',13,'2026-08-16 07:51:40','2026-10-16 12:07:15'),(5,NULL,6,'BS1A',1,'2026-10-12 13:56:20','2026-10-12 13:56:20'),(6,NULL,4,'KG 1A',2,'2026-10-16 11:56:34','2026-10-16 11:56:34'),(7,NULL,5,'KG 2A',3,'2026-10-16 11:56:34','2026-10-16 11:56:34'),(8,NULL,6,'Basic 1A',4,'2026-10-16 11:56:35','2026-10-16 11:56:35'),(9,NULL,7,'Basic 2A',5,'2026-10-16 11:56:35','2026-10-16 11:56:35'),(10,NULL,8,'Basic 3A',6,'2026-10-16 11:56:35','2026-10-16 11:56:35'),(11,NULL,9,'Basic 4A',7,'2026-10-16 11:56:35','2026-10-16 11:56:35'),(12,NULL,10,'Basic 5A',8,'2026-10-16 11:56:35','2026-10-16 11:56:35'),(13,NULL,11,'Basic 6A',9,'2026-10-16 11:56:35','2026-10-16 11:56:35'),(14,NULL,12,'JHS 1A',10,'2026-10-16 11:56:35','2026-10-16 11:56:35'),(15,NULL,13,'JHS 2A',11,'2026-10-16 11:56:35','2026-10-16 11:56:35'),(16,NULL,14,'JHS 3A',12,'2026-10-16 11:56:35','2026-10-16 11:56:35');
/*!40000 ALTER TABLE `class_groups` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `continuous_assessments`
--

DROP TABLE IF EXISTS `continuous_assessments`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `continuous_assessments` (
  `id` bigint(20) unsigned NOT NULL AUTO_INCREMENT,
  `student_id` bigint(20) unsigned NOT NULL,
  `subject_id` bigint(20) unsigned NOT NULL,
  `semester_id` bigint(20) unsigned NOT NULL,
  `academic_year_id` bigint(20) unsigned NOT NULL,
  `attendance_score` decimal(5,2) DEFAULT NULL,
  `project_score` decimal(5,2) DEFAULT NULL,
  `assignment_score` decimal(5,2) DEFAULT NULL,
  `mid_semester_score` decimal(5,2) DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `ca_unique_entry` (`student_id`,`subject_id`,`semester_id`,`academic_year_id`),
  KEY `continuous_assessments_subject_id_foreign` (`subject_id`),
  KEY `continuous_assessments_semester_id_foreign` (`semester_id`),
  KEY `continuous_assessments_academic_year_id_foreign` (`academic_year_id`),
  CONSTRAINT `continuous_assessments_academic_year_id_foreign` FOREIGN KEY (`academic_year_id`) REFERENCES `academic_years` (`id`) ON DELETE CASCADE,
  CONSTRAINT `continuous_assessments_semester_id_foreign` FOREIGN KEY (`semester_id`) REFERENCES `semesters` (`id`) ON DELETE CASCADE,
  CONSTRAINT `continuous_assessments_student_id_foreign` FOREIGN KEY (`student_id`) REFERENCES `students` (`id`) ON DELETE CASCADE,
  CONSTRAINT `continuous_assessments_subject_id_foreign` FOREIGN KEY (`subject_id`) REFERENCES `subjects` (`id`) ON DELETE CASCADE
) ENGINE=InnoDB AUTO_INCREMENT=2 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `continuous_assessments`
--

LOCK TABLES `continuous_assessments` WRITE;
/*!40000 ALTER TABLE `continuous_assessments` DISABLE KEYS */;
INSERT INTO `continuous_assessments` VALUES (1,1,2,1,1,9.00,18.00,8.00,17.00,'2026-08-16 04:38:17','2026-08-16 04:38:17');
/*!40000 ALTER TABLE `continuous_assessments` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `departments`
--

DROP TABLE IF EXISTS `departments`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `departments` (
  `id` bigint(20) unsigned NOT NULL AUTO_INCREMENT,
  `name` varchar(255) NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `departments_name_unique` (`name`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `departments`
--

LOCK TABLES `departments` WRITE;
/*!40000 ALTER TABLE `departments` DISABLE KEYS */;
/*!40000 ALTER TABLE `departments` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `email_logs`
--

DROP TABLE IF EXISTS `email_logs`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `email_logs` (
  `id` bigint(20) unsigned NOT NULL AUTO_INCREMENT,
  `student_id` bigint(20) unsigned DEFAULT NULL,
  `semester_id` bigint(20) unsigned DEFAULT NULL,
  `type` varchar(20) NOT NULL,
  `email` varchar(255) NOT NULL,
  `subject` varchar(255) NOT NULL,
  `success` tinyint(1) NOT NULL DEFAULT 0,
  `error` text DEFAULT NULL,
  `sent_by` bigint(20) unsigned DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`),
  KEY `email_logs_semester_id_foreign` (`semester_id`),
  KEY `email_logs_sent_by_foreign` (`sent_by`),
  KEY `email_logs_student_id_type_index` (`student_id`,`type`),
  CONSTRAINT `email_logs_semester_id_foreign` FOREIGN KEY (`semester_id`) REFERENCES `semesters` (`id`) ON DELETE SET NULL,
  CONSTRAINT `email_logs_sent_by_foreign` FOREIGN KEY (`sent_by`) REFERENCES `users` (`id`) ON DELETE SET NULL,
  CONSTRAINT `email_logs_student_id_foreign` FOREIGN KEY (`student_id`) REFERENCES `students` (`id`) ON DELETE SET NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `email_logs`
--

LOCK TABLES `email_logs` WRITE;
/*!40000 ALTER TABLE `email_logs` DISABLE KEYS */;
/*!40000 ALTER TABLE `email_logs` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `exeats`
--

DROP TABLE IF EXISTS `exeats`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `exeats` (
  `id` bigint(20) unsigned NOT NULL AUTO_INCREMENT,
  `student_id` bigint(20) unsigned NOT NULL,
  `reason` text NOT NULL,
  `start_date` date NOT NULL,
  `end_date` date NOT NULL,
  `issued_by` bigint(20) unsigned DEFAULT NULL,
  `sms_log_id` bigint(20) unsigned DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`),
  KEY `exeats_issued_by_foreign` (`issued_by`),
  KEY `exeats_sms_log_id_foreign` (`sms_log_id`),
  KEY `exeats_student_id_start_date_index` (`student_id`,`start_date`),
  CONSTRAINT `exeats_issued_by_foreign` FOREIGN KEY (`issued_by`) REFERENCES `users` (`id`) ON DELETE SET NULL,
  CONSTRAINT `exeats_sms_log_id_foreign` FOREIGN KEY (`sms_log_id`) REFERENCES `sms_logs` (`id`) ON DELETE SET NULL,
  CONSTRAINT `exeats_student_id_foreign` FOREIGN KEY (`student_id`) REFERENCES `students` (`id`) ON DELETE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `exeats`
--

LOCK TABLES `exeats` WRITE;
/*!40000 ALTER TABLE `exeats` DISABLE KEYS */;
/*!40000 ALTER TABLE `exeats` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `failed_jobs`
--

DROP TABLE IF EXISTS `failed_jobs`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `failed_jobs` (
  `id` bigint(20) unsigned NOT NULL AUTO_INCREMENT,
  `uuid` varchar(255) NOT NULL,
  `connection` text NOT NULL,
  `queue` text NOT NULL,
  `payload` longtext NOT NULL,
  `exception` longtext NOT NULL,
  `failed_at` timestamp NOT NULL DEFAULT current_timestamp(),
  PRIMARY KEY (`id`),
  UNIQUE KEY `failed_jobs_uuid_unique` (`uuid`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `failed_jobs`
--

LOCK TABLES `failed_jobs` WRITE;
/*!40000 ALTER TABLE `failed_jobs` DISABLE KEYS */;
/*!40000 ALTER TABLE `failed_jobs` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `fee_categories`
--

DROP TABLE IF EXISTS `fee_categories`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `fee_categories` (
  `id` bigint(20) unsigned NOT NULL AUTO_INCREMENT,
  `slug` varchar(255) NOT NULL,
  `name` varchar(255) NOT NULL,
  `is_protected` tinyint(1) NOT NULL DEFAULT 0,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `fee_categories_slug_unique` (`slug`)
) ENGINE=InnoDB AUTO_INCREMENT=15 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `fee_categories`
--

LOCK TABLES `fee_categories` WRITE;
/*!40000 ALTER TABLE `fee_categories` DISABLE KEYS */;
INSERT INTO `fee_categories` VALUES (1,'tuition','Tuition / School Fees',1,'2026-08-16 04:21:00','2026-08-16 04:21:00'),(4,'feeding','Feeding Fee',0,'2026-09-24 08:11:31','2026-09-24 08:11:31'),(5,'transport','Transport / Bus Fee',0,'2026-09-24 08:11:31','2026-09-24 08:11:31'),(6,'pta-levy','PTA Levy',0,'2026-09-24 08:11:31','2026-09-24 08:11:31'),(7,'books','Books & Stationery',0,'2026-09-24 08:11:31','2026-09-24 08:11:31'),(8,'uniform','Uniform',0,'2026-09-24 08:11:31','2026-09-24 08:11:31'),(9,'ict','ICT / Computer Fee',0,'2026-09-24 08:11:31','2026-09-24 08:11:31'),(10,'exams','Examination Fee',0,'2026-09-24 08:11:31','2026-09-24 08:11:31'),(11,'extra-classes','Extra Classes',0,'2026-09-24 08:11:31','2026-09-24 08:11:31'),(12,'sports-culture','Sports & Culture',0,'2026-09-24 08:11:31','2026-09-24 08:11:31'),(13,'admission','Admission Fee',0,'2026-09-24 08:11:31','2026-09-24 08:11:31'),(14,'library-fee','Library Fee',0,'2026-10-12 13:58:31','2026-10-12 13:58:31');
/*!40000 ALTER TABLE `fee_categories` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `fee_structures`
--

DROP TABLE IF EXISTS `fee_structures`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `fee_structures` (
  `id` bigint(20) unsigned NOT NULL AUTO_INCREMENT,
  `academic_year_id` bigint(20) unsigned NOT NULL,
  `semester_id` bigint(20) unsigned DEFAULT NULL,
  `programme_id` bigint(20) unsigned DEFAULT NULL,
  `level` smallint(5) unsigned DEFAULT NULL COMMENT 'Null applies to all levels of this programme',
  `category` varchar(255) NOT NULL DEFAULT 'tuition',
  `amount` decimal(10,2) NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`),
  KEY `fee_structures_academic_year_id_foreign` (`academic_year_id`),
  KEY `fee_structures_programme_id_foreign` (`programme_id`),
  KEY `fee_structures_semester_id_foreign` (`semester_id`),
  CONSTRAINT `fee_structures_academic_year_id_foreign` FOREIGN KEY (`academic_year_id`) REFERENCES `academic_years` (`id`) ON DELETE CASCADE,
  CONSTRAINT `fee_structures_programme_id_foreign` FOREIGN KEY (`programme_id`) REFERENCES `programmes` (`id`) ON DELETE CASCADE,
  CONSTRAINT `fee_structures_semester_id_foreign` FOREIGN KEY (`semester_id`) REFERENCES `semesters` (`id`) ON DELETE CASCADE
) ENGINE=InnoDB AUTO_INCREMENT=45 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `fee_structures`
--

LOCK TABLES `fee_structures` WRITE;
/*!40000 ALTER TABLE `fee_structures` DISABLE KEYS */;
INSERT INTO `fee_structures` VALUES (1,1,NULL,1,13,'tuition',1500.00,'2026-08-16 09:49:25','2026-08-16 09:49:25'),(2,1,1,NULL,4,'admission',100.00,'2026-10-12 13:59:06','2026-10-12 13:59:06'),(3,1,1,NULL,4,'extra-classes',10.00,'2026-10-12 13:59:07','2026-10-12 13:59:07'),(4,1,1,NULL,4,'feeding',20.00,'2026-10-12 13:59:07','2026-10-12 13:59:07'),(5,5,4,NULL,4,'tuition',900.00,'2026-10-16 11:56:34','2026-10-16 11:56:34'),(6,5,4,NULL,5,'tuition',900.00,'2026-10-16 11:56:34','2026-10-16 11:56:34'),(7,5,4,NULL,6,'tuition',1100.00,'2026-10-16 11:56:34','2026-10-16 11:56:34'),(8,5,4,NULL,7,'tuition',1100.00,'2026-10-16 11:56:34','2026-10-16 11:56:34'),(9,5,4,NULL,8,'tuition',1100.00,'2026-10-16 11:56:34','2026-10-16 11:56:34'),(10,5,4,NULL,9,'tuition',1250.00,'2026-10-16 11:56:34','2026-10-16 11:56:34'),(11,5,4,NULL,10,'tuition',1250.00,'2026-10-16 11:56:34','2026-10-16 11:56:34'),(12,5,4,NULL,11,'tuition',1250.00,'2026-10-16 11:56:34','2026-10-16 11:56:34'),(13,5,4,NULL,12,'tuition',1500.00,'2026-10-16 11:56:34','2026-10-16 11:56:34'),(14,5,4,NULL,13,'tuition',1500.00,'2026-10-16 11:56:34','2026-10-16 11:56:34'),(15,5,4,NULL,14,'tuition',1650.00,'2026-10-16 11:56:34','2026-10-16 11:56:34'),(16,5,4,NULL,4,'feeding',520.00,'2026-10-16 11:56:34','2026-10-16 11:56:34'),(17,5,4,NULL,5,'feeding',520.00,'2026-10-16 11:56:34','2026-10-16 11:56:34'),(18,5,4,NULL,6,'feeding',520.00,'2026-10-16 11:56:34','2026-10-16 11:56:34'),(19,5,4,NULL,7,'feeding',520.00,'2026-10-16 11:56:34','2026-10-16 11:56:34'),(20,5,4,NULL,8,'feeding',520.00,'2026-10-16 11:56:34','2026-10-16 11:56:34'),(21,5,4,NULL,9,'feeding',520.00,'2026-10-16 11:56:34','2026-10-16 11:56:34'),(22,5,4,NULL,10,'feeding',520.00,'2026-10-16 11:56:34','2026-10-16 11:56:34'),(23,5,4,NULL,11,'feeding',520.00,'2026-10-16 11:56:34','2026-10-16 11:56:34'),(24,5,4,NULL,12,'feeding',520.00,'2026-10-16 11:56:34','2026-10-16 11:56:34'),(25,5,4,NULL,13,'feeding',520.00,'2026-10-16 11:56:34','2026-10-16 11:56:34'),(26,5,4,NULL,14,'feeding',520.00,'2026-10-16 11:56:34','2026-10-16 11:56:34'),(27,5,4,NULL,4,'pta-levy',50.00,'2026-10-16 11:56:34','2026-10-16 11:56:34'),(28,5,4,NULL,5,'pta-levy',50.00,'2026-10-16 11:56:34','2026-10-16 11:56:34'),(29,5,4,NULL,6,'pta-levy',50.00,'2026-10-16 11:56:34','2026-10-16 11:56:34'),(30,5,4,NULL,7,'pta-levy',50.00,'2026-10-16 11:56:34','2026-10-16 11:56:34'),(31,5,4,NULL,8,'pta-levy',50.00,'2026-10-16 11:56:34','2026-10-16 11:56:34'),(32,5,4,NULL,9,'pta-levy',50.00,'2026-10-16 11:56:34','2026-10-16 11:56:34'),(33,5,4,NULL,10,'pta-levy',50.00,'2026-10-16 11:56:34','2026-10-16 11:56:34'),(34,5,4,NULL,11,'pta-levy',50.00,'2026-10-16 11:56:34','2026-10-16 11:56:34'),(35,5,4,NULL,12,'pta-levy',50.00,'2026-10-16 11:56:34','2026-10-16 11:56:34'),(36,5,4,NULL,13,'pta-levy',50.00,'2026-10-16 11:56:34','2026-10-16 11:56:34'),(37,5,4,NULL,14,'pta-levy',50.00,'2026-10-16 11:56:34','2026-10-16 11:56:34'),(38,5,4,NULL,9,'books',180.00,'2026-10-16 11:56:34','2026-10-16 11:56:34'),(39,5,4,NULL,10,'books',180.00,'2026-10-16 11:56:34','2026-10-16 11:56:34'),(40,5,4,NULL,11,'books',180.00,'2026-10-16 11:56:34','2026-10-16 11:56:34'),(41,5,4,NULL,12,'books',250.00,'2026-10-16 11:56:34','2026-10-16 11:56:34'),(42,5,4,NULL,13,'books',250.00,'2026-10-16 11:56:34','2026-10-16 11:56:34'),(43,5,4,NULL,14,'books',250.00,'2026-10-16 11:56:34','2026-10-16 11:56:34'),(44,5,4,NULL,14,'exams',200.00,'2026-10-16 11:56:34','2026-10-16 11:56:34');
/*!40000 ALTER TABLE `fee_structures` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `grade_schemes`
--

DROP TABLE IF EXISTS `grade_schemes`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `grade_schemes` (
  `id` bigint(20) unsigned NOT NULL AUTO_INCREMENT,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  `name` varchar(255) NOT NULL,
  `description` text DEFAULT NULL,
  `section` varchar(255) DEFAULT NULL,
  `is_default` tinyint(1) NOT NULL DEFAULT 0,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=5 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `grade_schemes`
--

LOCK TABLES `grade_schemes` WRITE;
/*!40000 ALTER TABLE `grade_schemes` DISABLE KEYS */;
INSERT INTO `grade_schemes` VALUES (3,'2026-09-24 08:11:31','2026-10-16 11:56:33','JHS Grading (BECE 1-9)','BECE-style stanine grades used for JHS 1-3. Grade 1 is the highest; the aggregate is the sum of the 4 core subjects and the best 2 others.','jhs',0),(4,'2026-09-24 08:11:31','2026-10-16 11:56:33','Primary Grading (NaCCA)','Standards-based curriculum proficiency levels used for KG and Basic 1-6.','primary',1);
/*!40000 ALTER TABLE `grade_schemes` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `grades`
--

DROP TABLE IF EXISTS `grades`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `grades` (
  `id` bigint(20) unsigned NOT NULL AUTO_INCREMENT,
  `grade_scheme_id` bigint(20) unsigned NOT NULL,
  `grade` varchar(5) NOT NULL,
  `min_score` decimal(5,2) NOT NULL,
  `grade_value` decimal(3,2) NOT NULL,
  `remark` varchar(255) DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `grades_grade_scheme_id_grade_unique` (`grade_scheme_id`,`grade`),
  KEY `grades_min_score_index` (`min_score`),
  CONSTRAINT `grades_grade_scheme_id_foreign` FOREIGN KEY (`grade_scheme_id`) REFERENCES `grade_schemes` (`id`) ON DELETE CASCADE
) ENGINE=InnoDB AUTO_INCREMENT=24 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `grades`
--

LOCK TABLES `grades` WRITE;
/*!40000 ALTER TABLE `grades` DISABLE KEYS */;
INSERT INTO `grades` VALUES (10,3,'1',80.00,1.00,'Highest','2026-09-24 08:11:31','2026-09-24 08:11:31'),(11,3,'2',70.00,2.00,'Higher','2026-09-24 08:11:31','2026-09-24 08:11:31'),(12,3,'3',60.00,3.00,'High','2026-09-24 08:11:31','2026-09-24 08:11:31'),(13,3,'4',55.00,4.00,'High Average','2026-09-24 08:11:31','2026-09-24 08:11:31'),(14,3,'5',50.00,5.00,'Average','2026-09-24 08:11:31','2026-09-24 08:11:31'),(15,3,'6',45.00,6.00,'Low Average','2026-09-24 08:11:31','2026-09-24 08:11:31'),(16,3,'7',40.00,7.00,'Low','2026-09-24 08:11:31','2026-09-24 08:11:31'),(17,3,'8',35.00,8.00,'Lower','2026-09-24 08:11:31','2026-09-24 08:11:31'),(18,3,'9',0.00,9.00,'Lowest','2026-09-24 08:11:31','2026-09-24 08:11:31'),(19,4,'A',80.00,1.00,'Advanced','2026-09-24 08:11:31','2026-09-24 08:11:31'),(20,4,'P',68.00,2.00,'Proficient','2026-09-24 08:11:31','2026-09-24 08:11:31'),(21,4,'AP',54.00,3.00,'Approaching Proficiency','2026-09-24 08:11:31','2026-09-24 08:11:31'),(22,4,'D',40.00,4.00,'Developing','2026-09-24 08:11:31','2026-09-24 08:11:31'),(23,4,'B',0.00,5.00,'Beginning','2026-09-24 08:11:31','2026-09-24 08:11:31');
/*!40000 ALTER TABLE `grades` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `houses`
--

DROP TABLE IF EXISTS `houses`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `houses` (
  `id` bigint(20) unsigned NOT NULL AUTO_INCREMENT,
  `name` varchar(255) NOT NULL,
  `house_master_id` bigint(20) unsigned DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `houses_name_unique` (`name`),
  KEY `houses_house_master_id_foreign` (`house_master_id`),
  CONSTRAINT `houses_house_master_id_foreign` FOREIGN KEY (`house_master_id`) REFERENCES `teachers` (`id`) ON DELETE SET NULL
) ENGINE=InnoDB AUTO_INCREMENT=5 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `houses`
--

LOCK TABLES `houses` WRITE;
/*!40000 ALTER TABLE `houses` DISABLE KEYS */;
INSERT INTO `houses` VALUES (1,'Aggrey House',NULL,'2026-08-16 04:21:04','2026-08-16 04:21:04'),(2,'Nkrumah House',NULL,'2026-08-16 04:21:04','2026-08-16 04:21:04'),(3,'Azikiwe House',NULL,'2026-08-16 04:21:04','2026-08-16 04:21:04'),(4,'Danquah House',NULL,'2026-08-16 04:21:04','2026-08-16 04:21:04');
/*!40000 ALTER TABLE `houses` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `job_batches`
--

DROP TABLE IF EXISTS `job_batches`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `job_batches` (
  `id` varchar(255) NOT NULL,
  `name` varchar(255) NOT NULL,
  `total_jobs` int(11) NOT NULL,
  `pending_jobs` int(11) NOT NULL,
  `failed_jobs` int(11) NOT NULL,
  `failed_job_ids` longtext NOT NULL,
  `options` mediumtext DEFAULT NULL,
  `cancelled_at` int(11) DEFAULT NULL,
  `created_at` int(11) NOT NULL,
  `finished_at` int(11) DEFAULT NULL,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `job_batches`
--

LOCK TABLES `job_batches` WRITE;
/*!40000 ALTER TABLE `job_batches` DISABLE KEYS */;
/*!40000 ALTER TABLE `job_batches` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `jobs`
--

DROP TABLE IF EXISTS `jobs`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `jobs` (
  `id` bigint(20) unsigned NOT NULL AUTO_INCREMENT,
  `queue` varchar(255) NOT NULL,
  `payload` longtext NOT NULL,
  `attempts` tinyint(3) unsigned NOT NULL,
  `reserved_at` int(10) unsigned DEFAULT NULL,
  `available_at` int(10) unsigned NOT NULL,
  `created_at` int(10) unsigned NOT NULL,
  PRIMARY KEY (`id`),
  KEY `jobs_queue_index` (`queue`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `jobs`
--

LOCK TABLES `jobs` WRITE;
/*!40000 ALTER TABLE `jobs` DISABLE KEYS */;
/*!40000 ALTER TABLE `jobs` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `lesson_attendances`
--

DROP TABLE IF EXISTS `lesson_attendances`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `lesson_attendances` (
  `id` bigint(20) unsigned NOT NULL AUTO_INCREMENT,
  `timetable_entry_id` bigint(20) unsigned NOT NULL,
  `student_id` bigint(20) unsigned NOT NULL,
  `attendance_date` date NOT NULL,
  `biometric_log_id` bigint(20) unsigned DEFAULT NULL,
  `source` varchar(255) NOT NULL DEFAULT 'biometric',
  `recorded_by` bigint(20) unsigned DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `lesson_attendance_unique` (`timetable_entry_id`,`student_id`,`attendance_date`),
  KEY `lesson_attendances_student_id_foreign` (`student_id`),
  KEY `lesson_attendances_biometric_log_id_foreign` (`biometric_log_id`),
  KEY `lesson_attendances_recorded_by_foreign` (`recorded_by`),
  CONSTRAINT `lesson_attendances_biometric_log_id_foreign` FOREIGN KEY (`biometric_log_id`) REFERENCES `biometric_logs` (`id`) ON DELETE SET NULL,
  CONSTRAINT `lesson_attendances_recorded_by_foreign` FOREIGN KEY (`recorded_by`) REFERENCES `users` (`id`) ON DELETE SET NULL,
  CONSTRAINT `lesson_attendances_student_id_foreign` FOREIGN KEY (`student_id`) REFERENCES `students` (`id`) ON DELETE CASCADE,
  CONSTRAINT `lesson_attendances_timetable_entry_id_foreign` FOREIGN KEY (`timetable_entry_id`) REFERENCES `timetable_entries` (`id`) ON DELETE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `lesson_attendances`
--

LOCK TABLES `lesson_attendances` WRITE;
/*!40000 ALTER TABLE `lesson_attendances` DISABLE KEYS */;
/*!40000 ALTER TABLE `lesson_attendances` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `migrations`
--

DROP TABLE IF EXISTS `migrations`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `migrations` (
  `id` int(10) unsigned NOT NULL AUTO_INCREMENT,
  `migration` varchar(255) NOT NULL,
  `batch` int(11) NOT NULL,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=99 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `migrations`
--

LOCK TABLES `migrations` WRITE;
/*!40000 ALTER TABLE `migrations` DISABLE KEYS */;
INSERT INTO `migrations` VALUES (1,'0001_01_01_000000_create_users_table',1),(2,'0001_01_01_000001_create_cache_table',1),(3,'0001_01_01_000002_create_jobs_table',1),(4,'2025_06_14_050800_create_programmes_table',1),(5,'2025_06_14_050802_create_academic_years_table',1),(6,'2025_06_14_050813_create_students_table',1),(7,'2025_06_14_050839_create_semesters_table',1),(8,'2025_06_14_050852_create_subjects_table',1),(9,'2025_06_14_050903_create_results_table',1),(10,'2025_06_14_050916_create_grade_schemes_table',1),(11,'2025_06_15_025602_create_settings_table',1),(12,'2025_06_16_022729_add_prerequisite_id_to_courses_table',1),(13,'2025_06_16_035502_remove_assessment_and_exam_scores_from_results_table',1),(14,'2025_06_29_081500_add_student_id_to_users_table',1),(15,'2025_07_07_163123_create_subject_programme_table',1),(16,'2025_07_07_163208_remove_programme_id_from_courses_table',1),(17,'2025_07_07_194300_add_first_login_to_users_table',1),(18,'2025_07_07_204235_add_index_number_to_users_table',1),(19,'2025_07_08_084745_add_profile_picture_to_students_table',1),(20,'2025_07_08_094503_add_additional_fields_to_students_table',1),(21,'2025_07_08_171542_create_registrations_table',1),(22,'2025_07_09_095102_add_first_login_to_users_table',1),(23,'2025_07_10_022143_enhance_grade_schemes_table',1),(24,'2025_07_10_181651_add_first_login_to_users_table',1),(25,'2025_07_13_144844_add_password_changed_to_students_table',1),(26,'2025_07_13_160200_add_type_to_settings_table',1),(27,'2026_06_29_225612_create_sms_templates_table',1),(28,'2026_06_29_225613_create_sms_campaigns_table',1),(29,'2026_06_29_225614_create_sms_logs_table',1),(30,'2026_07_01_000001_add_level_to_students_table',1),(31,'2026_07_01_000002_add_registration_fields_to_semesters_table',1),(32,'2026_07_01_000003_create_fee_structures_table',1),(33,'2026_07_01_000004_create_student_payments_table',1),(34,'2026_07_01_045621_create_permission_tables',1),(35,'2026_07_02_000001_add_lecturer_id_to_courses_table',1),(36,'2026_07_02_000002_add_biometric_window_open_to_semesters_table',1),(37,'2026_07_02_000003_create_biometric_devices_table',1),(38,'2026_07_02_000004_create_biometric_logs_table',1),(39,'2026_07_02_000005_create_biometric_registrations_table',1),(40,'2026_07_03_000001_create_class_groups_table',1),(41,'2026_07_03_000002_add_class_group_id_to_students_table',1),(42,'2026_07_03_000003_create_timetable_entries_table',1),(43,'2026_07_03_000004_create_lesson_attendances_table',1),(44,'2026_07_03_000005_add_timetable_entry_id_to_biometric_logs_table',1),(45,'2026_07_03_000006_create_ca_score_settings_table',1),(46,'2026_07_03_000007_create_continuous_assessments_table',1),(47,'2026_07_04_000001_create_student_arrears_table',1),(48,'2026_07_05_000001_create_teachers_table',1),(49,'2026_07_05_000002_add_lecturer_id_to_users_table',1),(50,'2026_07_05_000003_repoint_lecturer_id_on_courses_table',1),(51,'2026_07_05_000004_add_lecturer_id_to_timetable_entries_table',1),(52,'2026_07_06_000001_create_departments_table',1),(53,'2026_07_06_000002_add_department_id_to_lecturers_table',1),(54,'2026_07_06_000003_drop_department_column_from_lecturers_table',1),(55,'2026_07_06_000004_create_venues_table',1),(56,'2026_07_06_000005_add_venue_id_to_timetable_entries_table',1),(57,'2026_07_06_000006_drop_venue_column_from_timetable_entries_table',1),(58,'2026_07_07_000001_add_profile_photo_to_lecturers_table',1),(59,'2026_07_08_000001_add_status_to_students_table',1),(60,'2026_07_09_000001_add_is_virtual_to_timetable_entries_table',1),(61,'2026_07_10_000001_add_max_concurrent_classes_to_venues_table',1),(62,'2026_07_11_000001_create_subject_teacher_table',1),(63,'2026_07_12_000001_add_registration_dates_to_semesters_table',1),(64,'2026_07_12_140922_add_level_to_courses_table',1),(65,'2026_07_12_165705_add_reference_number_to_students_table',1),(66,'2026_07_12_171522_add_hall_to_students_table',1),(67,'2026_07_14_000001_add_bank_to_student_payments_table',1),(68,'2026_07_14_064901_add_category_to_fee_structures_table',1),(69,'2026_07_14_064906_create_student_fee_charges_table',1),(70,'2026_07_14_070229_create_fee_categories_table',1),(71,'2026_07_25_124212_add_manual_entry_fields_to_attendance_tables',1),(72,'2026_07_25_125225_add_attendance_score_to_continuous_assessments_table',1),(73,'2026_07_26_000001_create_activity_logs_table',1),(74,'2026_07_27_000001_create_houses_table',1),(75,'2026_07_27_000002_replace_hall_with_house_id_on_students_table',1),(76,'2026_07_28_000001_create_campus_attendances_table',1),(77,'2026_07_29_000001_add_boarding_status_to_students_table',1),(78,'2026_07_29_000002_create_exeats_table',1),(79,'2026_07_30_000001_add_type_to_sms_logs_table',1),(80,'2026_08_16_000001_create_admission_applications_table',2),(81,'2026_08_16_000002_create_admission_payments_table',2),(86,'2026_08_17_000001_create_quizzes_table',3),(87,'2026_08_17_000002_create_quiz_questions_table',3),(88,'2026_08_17_000003_create_quiz_attempts_table',3),(89,'2026_08_17_000004_create_quiz_answers_table',3),(90,'2026_08_17_000005_create_assignments_table',4),(91,'2026_08_17_000006_create_assignment_submissions_table',4),(92,'2026_08_17_000007_add_graduation_year_to_students_table',5),(93,'2026_09_24_000001_convert_to_basic_school',6),(94,'2026_09_24_000002_make_pupil_date_of_birth_optional',7),(95,'2026_10_10_000001_add_phone_and_photo_to_users_table',8),(96,'2026_10_13_000001_create_assessment_components_tables',9),(97,'2026_10_14_000001_add_parent_email_and_email_logs',10),(98,'2026_10_14_000002_add_detail_to_activity_logs',11);
/*!40000 ALTER TABLE `migrations` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `model_has_permissions`
--

DROP TABLE IF EXISTS `model_has_permissions`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `model_has_permissions` (
  `permission_id` bigint(20) unsigned NOT NULL,
  `model_type` varchar(255) NOT NULL,
  `model_id` bigint(20) unsigned NOT NULL,
  PRIMARY KEY (`permission_id`,`model_id`,`model_type`),
  KEY `model_has_permissions_model_id_model_type_index` (`model_id`,`model_type`),
  CONSTRAINT `model_has_permissions_permission_id_foreign` FOREIGN KEY (`permission_id`) REFERENCES `permissions` (`id`) ON DELETE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `model_has_permissions`
--

LOCK TABLES `model_has_permissions` WRITE;
/*!40000 ALTER TABLE `model_has_permissions` DISABLE KEYS */;
/*!40000 ALTER TABLE `model_has_permissions` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `model_has_roles`
--

DROP TABLE IF EXISTS `model_has_roles`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `model_has_roles` (
  `role_id` bigint(20) unsigned NOT NULL,
  `model_type` varchar(255) NOT NULL,
  `model_id` bigint(20) unsigned NOT NULL,
  PRIMARY KEY (`role_id`,`model_id`,`model_type`),
  KEY `model_has_roles_model_id_model_type_index` (`model_id`,`model_type`),
  CONSTRAINT `model_has_roles_role_id_foreign` FOREIGN KEY (`role_id`) REFERENCES `roles` (`id`) ON DELETE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `model_has_roles`
--

LOCK TABLES `model_has_roles` WRITE;
/*!40000 ALTER TABLE `model_has_roles` DISABLE KEYS */;
INSERT INTO `model_has_roles` VALUES (1,'App\\Models\\User',1),(1,'App\\Models\\User',2),(1,'App\\Models\\User',3),(1,'App\\Models\\User',5),(1,'App\\Models\\User',12),(2,'App\\Models\\User',13),(5,'App\\Models\\User',6),(5,'App\\Models\\User',9),(5,'App\\Models\\User',10),(5,'App\\Models\\User',14),(5,'App\\Models\\User',15),(5,'App\\Models\\User',16),(5,'App\\Models\\User',17),(5,'App\\Models\\User',18),(5,'App\\Models\\User',19),(5,'App\\Models\\User',20),(5,'App\\Models\\User',21),(5,'App\\Models\\User',22),(5,'App\\Models\\User',23);
/*!40000 ALTER TABLE `model_has_roles` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `password_reset_tokens`
--

DROP TABLE IF EXISTS `password_reset_tokens`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `password_reset_tokens` (
  `email` varchar(255) NOT NULL,
  `token` varchar(255) NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`email`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `password_reset_tokens`
--

LOCK TABLES `password_reset_tokens` WRITE;
/*!40000 ALTER TABLE `password_reset_tokens` DISABLE KEYS */;
INSERT INTO `password_reset_tokens` VALUES ('kmensah@student.example.com','$2y$12$tyoAYlXj71OZTU40Zhvju.Y3dye9nGPLC9ZPXExz2xUHV602P0zLu','2026-08-16 10:42:26');
/*!40000 ALTER TABLE `password_reset_tokens` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `permissions`
--

DROP TABLE IF EXISTS `permissions`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `permissions` (
  `id` bigint(20) unsigned NOT NULL AUTO_INCREMENT,
  `name` varchar(255) NOT NULL,
  `guard_name` varchar(255) NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `permissions_name_guard_name_unique` (`name`,`guard_name`)
) ENGINE=InnoDB AUTO_INCREMENT=27 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `permissions`
--

LOCK TABLES `permissions` WRITE;
/*!40000 ALTER TABLE `permissions` DISABLE KEYS */;
INSERT INTO `permissions` VALUES (1,'manage-students','web','2026-08-16 04:21:02','2026-08-16 04:21:02'),(2,'view-student-directory','web','2026-08-16 04:21:02','2026-08-16 04:21:02'),(3,'manage-programmes','web','2026-08-16 04:21:02','2026-08-16 04:21:02'),(4,'manage-semesters','web','2026-08-16 04:21:02','2026-08-16 04:21:02'),(5,'manage-subjects','web','2026-08-16 04:21:02','2026-08-16 04:21:02'),(6,'manage-results','web','2026-08-16 04:21:02','2026-08-16 04:21:02'),(7,'view-results','web','2026-08-16 04:21:02','2026-08-16 04:21:02'),(8,'manage-fees','web','2026-08-16 04:21:02','2026-08-16 04:21:02'),(9,'manage-transcripts','web','2026-08-16 04:21:02','2026-08-16 04:21:02'),(10,'view-reports','web','2026-08-16 04:21:02','2026-08-16 04:21:02'),(11,'send-sms','web','2026-08-16 04:21:02','2026-08-16 04:21:02'),(12,'manage-settings','web','2026-08-16 04:21:02','2026-08-16 04:21:02'),(13,'manage-users','web','2026-08-16 04:21:02','2026-08-16 04:21:02'),(14,'manage-roles','web','2026-08-16 04:21:02','2026-08-16 04:21:02'),(15,'view-activity-logs','web','2026-08-16 04:21:02','2026-08-16 04:21:02'),(16,'manage-import-export','web','2026-08-16 04:21:02','2026-08-16 04:21:02'),(17,'manage-biometric','web','2026-08-16 04:21:02','2026-08-16 04:21:02'),(18,'manage-classes','web','2026-08-16 04:21:02','2026-08-16 04:21:02'),(19,'manage-timetable','web','2026-08-16 04:21:02','2026-08-16 04:21:02'),(20,'manage-continuous-assessment','web','2026-08-16 04:21:02','2026-08-16 04:21:02'),(21,'manage-houses','web','2026-08-16 04:21:02','2026-08-16 04:21:02'),(22,'manage-admissions','web','2026-08-16 08:52:26','2026-08-16 08:52:26'),(23,'manage-quizzes','web','2026-08-16 10:07:19','2026-08-16 10:07:19'),(24,'manage-assignments','web','2026-08-16 10:29:39','2026-08-16 10:29:39'),(25,'enter-scores','web','2026-09-24 08:11:48','2026-09-24 08:11:48'),(26,'manage-term-reports','web','2026-09-24 08:11:48','2026-09-24 08:11:48');
/*!40000 ALTER TABLE `permissions` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `programmes`
--

DROP TABLE IF EXISTS `programmes`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `programmes` (
  `id` bigint(20) unsigned NOT NULL AUTO_INCREMENT,
  `code` varchar(255) NOT NULL,
  `name` varchar(255) NOT NULL,
  `description` text DEFAULT NULL,
  `duration_years` int(11) NOT NULL DEFAULT 4,
  `department` varchar(255) DEFAULT NULL,
  `faculty` varchar(255) DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `programmes_code_unique` (`code`)
) ENGINE=InnoDB AUTO_INCREMENT=7 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `programmes`
--

LOCK TABLES `programmes` WRITE;
/*!40000 ALTER TABLE `programmes` DISABLE KEYS */;
INSERT INTO `programmes` VALUES (1,'GEN-SCI','General Science','Core subjects plus Physics, Chemistry, Biology, Elective Mathematics',3,'General Science','Science','2026-08-16 04:21:03','2026-08-16 04:21:03'),(2,'GEN-ARTS','General Arts','Core subjects plus Literature in English, Government, History, Christian Religious Studies',3,'General Arts','Arts','2026-08-16 04:21:03','2026-08-16 04:21:03'),(3,'BUSINESS','Business','Core subjects plus Financial Accounting, Cost Accounting, Business Management, Economics',3,'Business','Business','2026-08-16 04:21:03','2026-08-16 04:21:03'),(4,'VIS-ART','Visual Arts','Core subjects plus Graphic Design, Picture Making, Ceramics, General Knowledge in Art',3,'Visual Arts','Arts','2026-08-16 04:21:03','2026-08-16 04:21:03'),(5,'HOME-ECON','Home Economics','Core subjects plus Food and Nutrition, Management in Living, Clothing and Textiles, General Knowledge in Art',3,'Home Economics','Arts','2026-08-16 04:21:03','2026-08-16 04:21:03'),(6,'AGRIC','Agricultural Science','Core subjects plus General Agriculture, Animal Husbandry, Chemistry, Elective Mathematics',3,'Agricultural Science','Science','2026-08-16 04:21:03','2026-08-16 04:21:03');
/*!40000 ALTER TABLE `programmes` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `quiz_answers`
--

DROP TABLE IF EXISTS `quiz_answers`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `quiz_answers` (
  `id` bigint(20) unsigned NOT NULL AUTO_INCREMENT,
  `quiz_attempt_id` bigint(20) unsigned NOT NULL,
  `quiz_question_id` bigint(20) unsigned NOT NULL,
  `selected_option` varchar(255) DEFAULT NULL,
  `is_correct` tinyint(1) NOT NULL DEFAULT 0,
  `marks_awarded` decimal(8,2) NOT NULL DEFAULT 0.00,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `quiz_answers_quiz_attempt_id_quiz_question_id_unique` (`quiz_attempt_id`,`quiz_question_id`),
  KEY `quiz_answers_quiz_question_id_foreign` (`quiz_question_id`),
  CONSTRAINT `quiz_answers_quiz_attempt_id_foreign` FOREIGN KEY (`quiz_attempt_id`) REFERENCES `quiz_attempts` (`id`) ON DELETE CASCADE,
  CONSTRAINT `quiz_answers_quiz_question_id_foreign` FOREIGN KEY (`quiz_question_id`) REFERENCES `quiz_questions` (`id`) ON DELETE CASCADE
) ENGINE=InnoDB AUTO_INCREMENT=3 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `quiz_answers`
--

LOCK TABLES `quiz_answers` WRITE;
/*!40000 ALTER TABLE `quiz_answers` DISABLE KEYS */;
INSERT INTO `quiz_answers` VALUES (1,1,2,'true',1,1.00,'2026-08-16 10:22:37','2026-08-16 10:22:48'),(2,1,1,'B',0,-0.50,'2026-08-16 10:22:37','2026-08-16 10:22:48');
/*!40000 ALTER TABLE `quiz_answers` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `quiz_attempts`
--

DROP TABLE IF EXISTS `quiz_attempts`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `quiz_attempts` (
  `id` bigint(20) unsigned NOT NULL AUTO_INCREMENT,
  `quiz_id` bigint(20) unsigned NOT NULL,
  `student_id` bigint(20) unsigned NOT NULL,
  `status` enum('in_progress','completed','expired') NOT NULL DEFAULT 'in_progress',
  `started_at` datetime NOT NULL,
  `ends_at` datetime NOT NULL,
  `submitted_at` timestamp NULL DEFAULT NULL,
  `total_marks` decimal(8,2) DEFAULT NULL,
  `score` decimal(8,2) DEFAULT NULL,
  `correct_count` int(11) DEFAULT NULL,
  `percentage` decimal(5,2) DEFAULT NULL,
  `is_passed` tinyint(1) DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`),
  KEY `quiz_attempts_quiz_id_foreign` (`quiz_id`),
  KEY `quiz_attempts_student_id_foreign` (`student_id`),
  CONSTRAINT `quiz_attempts_quiz_id_foreign` FOREIGN KEY (`quiz_id`) REFERENCES `quizzes` (`id`) ON DELETE CASCADE,
  CONSTRAINT `quiz_attempts_student_id_foreign` FOREIGN KEY (`student_id`) REFERENCES `students` (`id`) ON DELETE CASCADE
) ENGINE=InnoDB AUTO_INCREMENT=2 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `quiz_attempts`
--

LOCK TABLES `quiz_attempts` WRITE;
/*!40000 ALTER TABLE `quiz_attempts` DISABLE KEYS */;
INSERT INTO `quiz_attempts` VALUES (1,1,1,'completed','2026-08-16 10:22:25','2026-08-16 10:32:25','2026-08-16 10:22:48',3.00,0.50,1,16.67,0,'2026-08-16 10:22:25','2026-08-16 10:22:48');
/*!40000 ALTER TABLE `quiz_attempts` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `quiz_questions`
--

DROP TABLE IF EXISTS `quiz_questions`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `quiz_questions` (
  `id` bigint(20) unsigned NOT NULL AUTO_INCREMENT,
  `quiz_id` bigint(20) unsigned NOT NULL,
  `question_text` text NOT NULL,
  `type` enum('mcq','true_false') NOT NULL DEFAULT 'mcq',
  `options` longtext CHARACTER SET utf8mb4 COLLATE utf8mb4_bin NOT NULL CHECK (json_valid(`options`)),
  `correct_answer` varchar(255) NOT NULL,
  `marks` decimal(8,2) NOT NULL DEFAULT 1.00,
  `explanation` text DEFAULT NULL,
  `sort_order` int(10) unsigned NOT NULL DEFAULT 0,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`),
  KEY `quiz_questions_quiz_id_foreign` (`quiz_id`),
  CONSTRAINT `quiz_questions_quiz_id_foreign` FOREIGN KEY (`quiz_id`) REFERENCES `quizzes` (`id`) ON DELETE CASCADE
) ENGINE=InnoDB AUTO_INCREMENT=4 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `quiz_questions`
--

LOCK TABLES `quiz_questions` WRITE;
/*!40000 ALTER TABLE `quiz_questions` DISABLE KEYS */;
INSERT INTO `quiz_questions` VALUES (1,1,'Which word is a synonym for \"happy\"?','mcq','{\"A\":\"Joyful\",\"B\":\"Sad\",\"C\":\"Angry\"}','A',2.00,'\"Joyful\" means the same as \"happy\".',1,'2026-08-16 10:18:30','2026-08-16 10:18:30'),(2,1,'A noun is a person, place, or thing.','true_false','{\"true\":\"True\",\"false\":\"False\"}','true',1.00,NULL,2,'2026-08-16 10:21:16','2026-08-16 10:21:16');
/*!40000 ALTER TABLE `quiz_questions` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `quizzes`
--

DROP TABLE IF EXISTS `quizzes`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `quizzes` (
  `id` bigint(20) unsigned NOT NULL AUTO_INCREMENT,
  `title` varchar(255) NOT NULL,
  `description` text DEFAULT NULL,
  `instructions` text DEFAULT NULL,
  `subject_id` bigint(20) unsigned NOT NULL,
  `class_group_id` bigint(20) unsigned DEFAULT NULL,
  `created_by` bigint(20) unsigned NOT NULL,
  `duration_minutes` int(11) NOT NULL,
  `pass_percentage` decimal(5,2) NOT NULL DEFAULT 50.00,
  `has_negative_marking` tinyint(1) NOT NULL DEFAULT 0,
  `negative_mark_value` decimal(8,2) DEFAULT NULL,
  `shuffle_questions` tinyint(1) NOT NULL DEFAULT 1,
  `allow_retake` tinyint(1) NOT NULL DEFAULT 0,
  `start_at` timestamp NULL DEFAULT NULL,
  `end_at` timestamp NULL DEFAULT NULL,
  `is_active` tinyint(1) NOT NULL DEFAULT 1,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`),
  KEY `quizzes_subject_id_foreign` (`subject_id`),
  KEY `quizzes_class_group_id_foreign` (`class_group_id`),
  KEY `quizzes_created_by_foreign` (`created_by`),
  CONSTRAINT `quizzes_class_group_id_foreign` FOREIGN KEY (`class_group_id`) REFERENCES `class_groups` (`id`) ON DELETE SET NULL,
  CONSTRAINT `quizzes_created_by_foreign` FOREIGN KEY (`created_by`) REFERENCES `users` (`id`) ON DELETE CASCADE,
  CONSTRAINT `quizzes_subject_id_foreign` FOREIGN KEY (`subject_id`) REFERENCES `subjects` (`id`) ON DELETE CASCADE
) ENGINE=InnoDB AUTO_INCREMENT=3 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `quizzes`
--

LOCK TABLES `quizzes` WRITE;
/*!40000 ALTER TABLE `quizzes` DISABLE KEYS */;
INSERT INTO `quizzes` VALUES (1,'English Grammar Quiz 1',NULL,NULL,2,NULL,1,10,50.00,1,0.50,1,0,NULL,NULL,1,'2026-08-16 10:17:45','2026-08-16 10:17:45');
/*!40000 ALTER TABLE `quizzes` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `registrations`
--

DROP TABLE IF EXISTS `registrations`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `registrations` (
  `id` bigint(20) unsigned NOT NULL AUTO_INCREMENT,
  `student_id` bigint(20) unsigned NOT NULL,
  `subject_id` bigint(20) unsigned NOT NULL,
  `semester_id` bigint(20) unsigned NOT NULL,
  `academic_year_id` bigint(20) unsigned NOT NULL,
  `status` enum('registered','dropped','completed') NOT NULL DEFAULT 'registered',
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `reg_unique_enrollment` (`student_id`,`subject_id`,`semester_id`,`academic_year_id`),
  KEY `registrations_subject_id_foreign` (`subject_id`),
  KEY `registrations_semester_id_foreign` (`semester_id`),
  KEY `registrations_academic_year_id_foreign` (`academic_year_id`),
  CONSTRAINT `registrations_academic_year_id_foreign` FOREIGN KEY (`academic_year_id`) REFERENCES `academic_years` (`id`) ON DELETE CASCADE,
  CONSTRAINT `registrations_semester_id_foreign` FOREIGN KEY (`semester_id`) REFERENCES `semesters` (`id`) ON DELETE CASCADE,
  CONSTRAINT `registrations_student_id_foreign` FOREIGN KEY (`student_id`) REFERENCES `students` (`id`) ON DELETE CASCADE,
  CONSTRAINT `registrations_subject_id_foreign` FOREIGN KEY (`subject_id`) REFERENCES `subjects` (`id`) ON DELETE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `registrations`
--

LOCK TABLES `registrations` WRITE;
/*!40000 ALTER TABLE `registrations` DISABLE KEYS */;
/*!40000 ALTER TABLE `registrations` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `result_component_scores`
--

DROP TABLE IF EXISTS `result_component_scores`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `result_component_scores` (
  `id` bigint(20) unsigned NOT NULL AUTO_INCREMENT,
  `result_id` bigint(20) unsigned NOT NULL,
  `assessment_component_id` bigint(20) unsigned NOT NULL,
  `score` decimal(5,2) DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `result_component_scores_unique` (`result_id`,`assessment_component_id`),
  KEY `result_component_scores_assessment_component_id_foreign` (`assessment_component_id`),
  CONSTRAINT `result_component_scores_assessment_component_id_foreign` FOREIGN KEY (`assessment_component_id`) REFERENCES `assessment_components` (`id`) ON DELETE CASCADE,
  CONSTRAINT `result_component_scores_result_id_foreign` FOREIGN KEY (`result_id`) REFERENCES `results` (`id`) ON DELETE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `result_component_scores`
--

LOCK TABLES `result_component_scores` WRITE;
/*!40000 ALTER TABLE `result_component_scores` DISABLE KEYS */;
/*!40000 ALTER TABLE `result_component_scores` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `results`
--

DROP TABLE IF EXISTS `results`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `results` (
  `id` bigint(20) unsigned NOT NULL AUTO_INCREMENT,
  `student_id` bigint(20) unsigned NOT NULL,
  `class_group_id` bigint(20) unsigned DEFAULT NULL,
  `subject_id` bigint(20) unsigned NOT NULL,
  `semester_id` bigint(20) unsigned NOT NULL,
  `academic_year_id` bigint(20) unsigned NOT NULL,
  `class_score` decimal(5,2) DEFAULT NULL,
  `exam_score` decimal(5,2) DEFAULT NULL,
  `grade` varchar(255) NOT NULL,
  `grade_point` decimal(3,2) NOT NULL,
  `score` decimal(5,2) DEFAULT NULL,
  `remark` varchar(255) DEFAULT NULL,
  `is_repeated` tinyint(1) NOT NULL DEFAULT 0,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `results_unique_entry` (`student_id`,`subject_id`,`semester_id`,`academic_year_id`),
  KEY `results_subject_id_foreign` (`subject_id`),
  KEY `results_semester_id_foreign` (`semester_id`),
  KEY `results_academic_year_id_foreign` (`academic_year_id`),
  KEY `results_class_group_id_foreign` (`class_group_id`),
  CONSTRAINT `results_academic_year_id_foreign` FOREIGN KEY (`academic_year_id`) REFERENCES `academic_years` (`id`) ON DELETE CASCADE,
  CONSTRAINT `results_class_group_id_foreign` FOREIGN KEY (`class_group_id`) REFERENCES `class_groups` (`id`) ON DELETE SET NULL,
  CONSTRAINT `results_semester_id_foreign` FOREIGN KEY (`semester_id`) REFERENCES `semesters` (`id`) ON DELETE CASCADE,
  CONSTRAINT `results_student_id_foreign` FOREIGN KEY (`student_id`) REFERENCES `students` (`id`) ON DELETE CASCADE,
  CONSTRAINT `results_subject_id_foreign` FOREIGN KEY (`subject_id`) REFERENCES `subjects` (`id`) ON DELETE CASCADE
) ENGINE=InnoDB AUTO_INCREMENT=766 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `results`
--

LOCK TABLES `results` WRITE;
/*!40000 ALTER TABLE `results` DISABLE KEYS */;
INSERT INTO `results` VALUES (1,1,NULL,2,1,1,NULL,78.00,'B2',2.00,78.00,NULL,0,'2026-08-16 04:46:07','2026-08-16 04:46:07'),(2,1,3,2,4,5,26.00,20.00,'6',6.00,46.00,'Low Average',0,'2026-10-16 11:56:39','2026-10-16 11:56:39'),(3,1,3,107,4,5,23.00,24.00,'6',6.00,47.00,'Low Average',0,'2026-10-16 11:56:39','2026-10-16 11:56:39'),(4,1,3,116,4,5,21.00,17.00,'8',8.00,38.00,'Lower',0,'2026-10-16 11:56:39','2026-10-16 11:56:39'),(5,1,3,125,4,5,22.00,32.00,'5',5.00,54.00,'Average',0,'2026-10-16 11:56:39','2026-10-16 11:56:39'),(6,1,3,134,4,5,19.00,29.00,'6',6.00,48.00,'Low Average',0,'2026-10-16 11:56:39','2026-10-16 11:56:39'),(7,1,3,143,4,5,26.00,13.00,'8',8.00,39.00,'Lower',0,'2026-10-16 11:56:39','2026-10-16 11:56:39'),(8,1,3,158,4,5,20.00,18.00,'8',8.00,38.00,'Lower',0,'2026-10-16 11:56:39','2026-10-16 11:56:39'),(9,1,3,164,4,5,24.00,24.00,'6',6.00,48.00,'Low Average',0,'2026-10-16 11:56:39','2026-10-16 11:56:39'),(10,1,3,167,4,5,24.00,33.00,'4',4.00,57.00,'High Average',0,'2026-10-16 11:56:39','2026-10-16 11:56:39'),(11,1,3,170,4,5,28.00,20.00,'6',6.00,48.00,'Low Average',0,'2026-10-16 11:56:39','2026-10-16 11:56:39'),(12,1,3,173,4,5,30.00,19.00,'6',6.00,49.00,'Low Average',0,'2026-10-16 11:56:39','2026-10-16 11:56:39'),(13,1,3,176,4,5,23.00,26.00,'6',6.00,49.00,'Low Average',0,'2026-10-16 11:56:39','2026-10-16 11:56:39'),(14,2,5,86,4,5,37.00,36.00,'P',2.00,73.00,'Proficient',0,'2026-10-16 11:56:39','2026-10-16 11:56:39'),(15,2,5,94,4,5,41.00,30.00,'P',2.00,71.00,'Proficient',0,'2026-10-16 11:56:39','2026-10-16 11:56:39'),(16,2,5,100,4,5,34.00,32.00,'AP',3.00,66.00,'Approaching Proficiency',0,'2026-10-16 11:56:39','2026-10-16 11:56:39'),(17,2,5,109,4,5,40.00,34.00,'P',2.00,74.00,'Proficient',0,'2026-10-16 11:56:39','2026-10-16 11:56:39'),(18,4,6,80,4,5,32.00,32.00,'AP',3.00,64.00,'Approaching Proficiency',0,'2026-10-16 11:56:39','2026-10-16 11:56:39'),(19,5,6,80,4,5,40.00,30.00,'P',2.00,70.00,'Proficient',0,'2026-10-16 11:56:39','2026-10-16 11:56:39'),(20,6,6,80,4,5,47.00,35.00,'A',1.00,82.00,'Advanced',0,'2026-10-16 11:56:39','2026-10-16 11:56:39'),(21,7,6,80,4,5,47.00,36.00,'A',1.00,83.00,'Advanced',0,'2026-10-16 11:56:39','2026-10-16 11:56:39'),(22,8,6,80,4,5,31.00,33.00,'AP',3.00,64.00,'Approaching Proficiency',0,'2026-10-16 11:56:39','2026-10-16 11:56:39'),(23,9,6,80,4,5,28.00,30.00,'AP',3.00,58.00,'Approaching Proficiency',0,'2026-10-16 11:56:39','2026-10-16 11:56:39'),(24,10,6,80,4,5,36.00,31.00,'AP',3.00,67.00,'Approaching Proficiency',0,'2026-10-16 11:56:39','2026-10-16 11:56:39'),(25,11,6,80,4,5,32.00,30.00,'AP',3.00,62.00,'Approaching Proficiency',0,'2026-10-16 11:56:39','2026-10-16 11:56:39'),(26,12,6,80,4,5,46.00,49.00,'A',1.00,95.00,'Advanced',0,'2026-10-16 11:56:39','2026-10-16 11:56:39'),(27,4,6,82,4,5,29.00,28.00,'AP',3.00,57.00,'Approaching Proficiency',0,'2026-10-16 11:56:39','2026-10-16 11:56:39'),(28,5,6,82,4,5,41.00,45.00,'A',1.00,86.00,'Advanced',0,'2026-10-16 11:56:39','2026-10-16 11:56:39'),(29,6,6,82,4,5,44.00,50.00,'A',1.00,94.00,'Advanced',0,'2026-10-16 11:56:39','2026-10-16 11:56:39'),(30,7,6,82,4,5,45.00,50.00,'A',1.00,95.00,'Advanced',0,'2026-10-16 11:56:40','2026-10-16 11:56:40'),(31,8,6,82,4,5,26.00,29.00,'AP',3.00,55.00,'Approaching Proficiency',0,'2026-10-16 11:56:40','2026-10-16 11:56:40'),(32,9,6,82,4,5,24.00,20.00,'D',4.00,44.00,'Developing',0,'2026-10-16 11:56:40','2026-10-16 11:56:40'),(33,10,6,82,4,5,34.00,43.00,'P',2.00,77.00,'Proficient',0,'2026-10-16 11:56:40','2026-10-16 11:56:40'),(34,11,6,82,4,5,42.00,35.00,'P',2.00,77.00,'Proficient',0,'2026-10-16 11:56:40','2026-10-16 11:56:40'),(35,12,6,82,4,5,47.00,35.00,'A',1.00,82.00,'Advanced',0,'2026-10-16 11:56:40','2026-10-16 11:56:40'),(36,13,7,81,4,5,40.00,48.00,'A',1.00,88.00,'Advanced',0,'2026-10-16 11:56:40','2026-10-16 11:56:40'),(37,14,7,81,4,5,26.00,33.00,'AP',3.00,59.00,'Approaching Proficiency',0,'2026-10-16 11:56:40','2026-10-16 11:56:40'),(38,15,7,81,4,5,37.00,36.00,'P',2.00,73.00,'Proficient',0,'2026-10-16 11:56:40','2026-10-16 11:56:40'),(39,16,7,81,4,5,21.00,35.00,'AP',3.00,56.00,'Approaching Proficiency',0,'2026-10-16 11:56:40','2026-10-16 11:56:40'),(40,17,7,81,4,5,40.00,33.00,'P',2.00,73.00,'Proficient',0,'2026-10-16 11:56:40','2026-10-16 11:56:40'),(41,18,7,81,4,5,22.00,34.00,'AP',3.00,56.00,'Approaching Proficiency',0,'2026-10-16 11:56:40','2026-10-16 11:56:40'),(42,19,7,81,4,5,33.00,34.00,'AP',3.00,67.00,'Approaching Proficiency',0,'2026-10-16 11:56:40','2026-10-16 11:56:40'),(43,20,7,81,4,5,34.00,28.00,'AP',3.00,62.00,'Approaching Proficiency',0,'2026-10-16 11:56:40','2026-10-16 11:56:40'),(44,21,7,81,4,5,42.00,50.00,'A',1.00,92.00,'Advanced',0,'2026-10-16 11:56:40','2026-10-16 11:56:40'),(45,13,7,83,4,5,45.00,42.00,'A',1.00,87.00,'Advanced',0,'2026-10-16 11:56:40','2026-10-16 11:56:40'),(46,14,7,83,4,5,24.00,36.00,'AP',3.00,60.00,'Approaching Proficiency',0,'2026-10-16 11:56:40','2026-10-16 11:56:40'),(47,15,7,83,4,5,38.00,35.00,'P',2.00,73.00,'Proficient',0,'2026-10-16 11:56:40','2026-10-16 11:56:40'),(48,16,7,83,4,5,30.00,31.00,'AP',3.00,61.00,'Approaching Proficiency',0,'2026-10-16 11:56:40','2026-10-16 11:56:40'),(49,17,7,83,4,5,46.00,50.00,'A',1.00,96.00,'Advanced',0,'2026-10-16 11:56:40','2026-10-16 11:56:40'),(50,18,7,83,4,5,21.00,15.00,'B',5.00,36.00,'Beginning',0,'2026-10-16 11:56:40','2026-10-16 11:56:40'),(51,19,7,83,4,5,25.00,20.00,'D',4.00,45.00,'Developing',0,'2026-10-16 11:56:40','2026-10-16 11:56:40'),(52,20,7,83,4,5,24.00,18.00,'D',4.00,42.00,'Developing',0,'2026-10-16 11:56:40','2026-10-16 11:56:40'),(53,21,7,83,4,5,47.00,39.00,'A',1.00,86.00,'Advanced',0,'2026-10-16 11:56:40','2026-10-16 11:56:40'),(54,22,8,86,4,5,50.00,47.00,'A',1.00,97.00,'Advanced',0,'2026-10-16 11:56:40','2026-10-16 11:56:40'),(55,23,8,86,4,5,28.00,22.00,'D',4.00,50.00,'Developing',0,'2026-10-16 11:56:40','2026-10-16 11:56:40'),(56,24,8,86,4,5,41.00,24.00,'AP',3.00,65.00,'Approaching Proficiency',0,'2026-10-16 11:56:40','2026-10-16 11:56:40'),(57,25,8,86,4,5,35.00,31.00,'AP',3.00,66.00,'Approaching Proficiency',0,'2026-10-16 11:56:40','2026-10-16 11:56:40'),(58,26,8,86,4,5,35.00,45.00,'A',1.00,80.00,'Advanced',0,'2026-10-16 11:56:40','2026-10-16 11:56:40'),(59,27,8,86,4,5,40.00,47.00,'A',1.00,87.00,'Advanced',0,'2026-10-16 11:56:40','2026-10-16 11:56:40'),(60,28,8,86,4,5,46.00,45.00,'A',1.00,91.00,'Advanced',0,'2026-10-16 11:56:40','2026-10-16 11:56:40'),(61,29,8,86,4,5,37.00,27.00,'AP',3.00,64.00,'Approaching Proficiency',0,'2026-10-16 11:56:40','2026-10-16 11:56:40'),(62,30,8,86,4,5,33.00,44.00,'P',2.00,77.00,'Proficient',0,'2026-10-16 11:56:40','2026-10-16 11:56:40'),(63,22,8,94,4,5,50.00,44.00,'A',1.00,94.00,'Advanced',0,'2026-10-16 11:56:40','2026-10-16 11:56:40'),(64,23,8,94,4,5,18.00,26.00,'D',4.00,44.00,'Developing',0,'2026-10-16 11:56:40','2026-10-16 11:56:40'),(65,24,8,94,4,5,35.00,37.00,'P',2.00,72.00,'Proficient',0,'2026-10-16 11:56:40','2026-10-16 11:56:40'),(66,25,8,94,4,5,42.00,25.00,'AP',3.00,67.00,'Approaching Proficiency',0,'2026-10-16 11:56:40','2026-10-16 11:56:40'),(67,26,8,94,4,5,46.00,48.00,'A',1.00,94.00,'Advanced',0,'2026-10-16 11:56:40','2026-10-16 11:56:40'),(68,27,8,94,4,5,34.00,30.00,'AP',3.00,64.00,'Approaching Proficiency',0,'2026-10-16 11:56:40','2026-10-16 11:56:40'),(69,28,8,94,4,5,42.00,50.00,'A',1.00,92.00,'Advanced',0,'2026-10-16 11:56:40','2026-10-16 11:56:40'),(70,29,8,94,4,5,40.00,34.00,'P',2.00,74.00,'Proficient',0,'2026-10-16 11:56:40','2026-10-16 11:56:40'),(71,30,8,94,4,5,38.00,43.00,'A',1.00,81.00,'Advanced',0,'2026-10-16 11:56:40','2026-10-16 11:56:40'),(72,22,8,100,4,5,50.00,46.00,'A',1.00,96.00,'Advanced',0,'2026-10-16 11:56:40','2026-10-16 11:56:40'),(73,23,8,100,4,5,24.00,16.00,'D',4.00,40.00,'Developing',0,'2026-10-16 11:56:40','2026-10-16 11:56:40'),(74,24,8,100,4,5,32.00,35.00,'AP',3.00,67.00,'Approaching Proficiency',0,'2026-10-16 11:56:40','2026-10-16 11:56:40'),(75,25,8,100,4,5,39.00,29.00,'P',2.00,68.00,'Proficient',0,'2026-10-16 11:56:40','2026-10-16 11:56:40'),(76,26,8,100,4,5,45.00,42.00,'A',1.00,87.00,'Advanced',0,'2026-10-16 11:56:40','2026-10-16 11:56:40'),(77,27,8,100,4,5,35.00,31.00,'AP',3.00,66.00,'Approaching Proficiency',0,'2026-10-16 11:56:40','2026-10-16 11:56:40'),(78,28,8,100,4,5,49.00,46.00,'A',1.00,95.00,'Advanced',0,'2026-10-16 11:56:40','2026-10-16 11:56:40'),(79,29,8,100,4,5,30.00,42.00,'P',2.00,72.00,'Proficient',0,'2026-10-16 11:56:40','2026-10-16 11:56:40'),(80,30,8,100,4,5,35.00,43.00,'P',2.00,78.00,'Proficient',0,'2026-10-16 11:56:40','2026-10-16 11:56:40'),(81,22,8,109,4,5,49.00,44.00,'A',1.00,93.00,'Advanced',0,'2026-10-16 11:56:40','2026-10-16 11:56:40'),(82,23,8,109,4,5,17.00,15.00,'B',5.00,32.00,'Beginning',0,'2026-10-16 11:56:40','2026-10-16 11:56:40'),(83,24,8,109,4,5,35.00,37.00,'P',2.00,72.00,'Proficient',0,'2026-10-16 11:56:40','2026-10-16 11:56:40'),(84,25,8,109,4,5,30.00,35.00,'AP',3.00,65.00,'Approaching Proficiency',0,'2026-10-16 11:56:40','2026-10-16 11:56:40'),(85,26,8,109,4,5,39.00,39.00,'P',2.00,78.00,'Proficient',0,'2026-10-16 11:56:40','2026-10-16 11:56:40'),(86,27,8,109,4,5,39.00,45.00,'A',1.00,84.00,'Advanced',0,'2026-10-16 11:56:40','2026-10-16 11:56:40'),(87,28,8,109,4,5,48.00,50.00,'A',1.00,98.00,'Advanced',0,'2026-10-16 11:56:40','2026-10-16 11:56:40'),(88,29,8,109,4,5,37.00,41.00,'P',2.00,78.00,'Proficient',0,'2026-10-16 11:56:40','2026-10-16 11:56:40'),(89,30,8,109,4,5,35.00,32.00,'AP',3.00,67.00,'Approaching Proficiency',0,'2026-10-16 11:56:40','2026-10-16 11:56:40'),(90,31,9,87,4,5,40.00,45.00,'A',1.00,85.00,'Advanced',0,'2026-10-16 11:56:40','2026-10-16 11:56:40'),(91,32,9,87,4,5,45.00,43.00,'A',1.00,88.00,'Advanced',0,'2026-10-16 11:56:40','2026-10-16 11:56:40'),(92,33,9,87,4,5,32.00,36.00,'P',2.00,68.00,'Proficient',0,'2026-10-16 11:56:40','2026-10-16 11:56:40'),(93,34,9,87,4,5,22.00,25.00,'D',4.00,47.00,'Developing',0,'2026-10-16 11:56:40','2026-10-16 11:56:40'),(94,35,9,87,4,5,38.00,29.00,'AP',3.00,67.00,'Approaching Proficiency',0,'2026-10-16 11:56:40','2026-10-16 11:56:40'),(95,36,9,87,4,5,40.00,41.00,'A',1.00,81.00,'Advanced',0,'2026-10-16 11:56:40','2026-10-16 11:56:40'),(96,37,9,87,4,5,16.00,22.00,'B',5.00,38.00,'Beginning',0,'2026-10-16 11:56:40','2026-10-16 11:56:40'),(97,38,9,87,4,5,31.00,35.00,'AP',3.00,66.00,'Approaching Proficiency',0,'2026-10-16 11:56:40','2026-10-16 11:56:40'),(98,39,9,87,4,5,44.00,50.00,'A',1.00,94.00,'Advanced',0,'2026-10-16 11:56:40','2026-10-16 11:56:40'),(99,31,9,95,4,5,39.00,50.00,'A',1.00,89.00,'Advanced',0,'2026-10-16 11:56:40','2026-10-16 11:56:40'),(100,32,9,95,4,5,41.00,42.00,'A',1.00,83.00,'Advanced',0,'2026-10-16 11:56:40','2026-10-16 11:56:40'),(101,33,9,95,4,5,38.00,33.00,'P',2.00,71.00,'Proficient',0,'2026-10-16 11:56:40','2026-10-16 11:56:40'),(102,34,9,95,4,5,28.00,30.00,'AP',3.00,58.00,'Approaching Proficiency',0,'2026-10-16 11:56:40','2026-10-16 11:56:40'),(103,35,9,95,4,5,34.00,49.00,'A',1.00,83.00,'Advanced',0,'2026-10-16 11:56:40','2026-10-16 11:56:40'),(104,36,9,95,4,5,41.00,33.00,'P',2.00,74.00,'Proficient',0,'2026-10-16 11:56:40','2026-10-16 11:56:40'),(105,37,9,95,4,5,17.00,24.00,'D',4.00,41.00,'Developing',0,'2026-10-16 11:56:40','2026-10-16 11:56:40'),(106,38,9,95,4,5,33.00,37.00,'P',2.00,70.00,'Proficient',0,'2026-10-16 11:56:40','2026-10-16 11:56:40'),(107,39,9,95,4,5,48.00,35.00,'A',1.00,83.00,'Advanced',0,'2026-10-16 11:56:40','2026-10-16 11:56:40'),(108,31,9,101,4,5,48.00,41.00,'A',1.00,89.00,'Advanced',0,'2026-10-16 11:56:40','2026-10-16 11:56:40'),(109,32,9,101,4,5,50.00,50.00,'A',1.00,100.00,'Advanced',0,'2026-10-16 11:56:40','2026-10-16 11:56:40'),(110,33,9,101,4,5,35.00,29.00,'AP',3.00,64.00,'Approaching Proficiency',0,'2026-10-16 11:56:40','2026-10-16 11:56:40'),(111,34,9,101,4,5,27.00,17.00,'D',4.00,44.00,'Developing',0,'2026-10-16 11:56:40','2026-10-16 11:56:40'),(112,35,9,101,4,5,41.00,47.00,'A',1.00,88.00,'Advanced',0,'2026-10-16 11:56:40','2026-10-16 11:56:40'),(113,36,9,101,4,5,44.00,44.00,'A',1.00,88.00,'Advanced',0,'2026-10-16 11:56:40','2026-10-16 11:56:40'),(114,37,9,101,4,5,17.00,20.00,'B',5.00,37.00,'Beginning',0,'2026-10-16 11:56:40','2026-10-16 11:56:40'),(115,38,9,101,4,5,40.00,39.00,'P',2.00,79.00,'Proficient',0,'2026-10-16 11:56:40','2026-10-16 11:56:40'),(116,39,9,101,4,5,50.00,50.00,'A',1.00,100.00,'Advanced',0,'2026-10-16 11:56:40','2026-10-16 11:56:40'),(117,31,9,110,4,5,42.00,42.00,'A',1.00,84.00,'Advanced',0,'2026-10-16 11:56:40','2026-10-16 11:56:40'),(118,32,9,110,4,5,47.00,36.00,'A',1.00,83.00,'Advanced',0,'2026-10-16 11:56:40','2026-10-16 11:56:40'),(119,33,9,110,4,5,33.00,23.00,'AP',3.00,56.00,'Approaching Proficiency',0,'2026-10-16 11:56:40','2026-10-16 11:56:40'),(120,34,9,110,4,5,32.00,21.00,'D',4.00,53.00,'Developing',0,'2026-10-16 11:56:40','2026-10-16 11:56:40'),(121,35,9,110,4,5,38.00,32.00,'P',2.00,70.00,'Proficient',0,'2026-10-16 11:56:40','2026-10-16 11:56:40'),(122,36,9,110,4,5,49.00,35.00,'A',1.00,84.00,'Advanced',0,'2026-10-16 11:56:40','2026-10-16 11:56:40'),(123,37,9,110,4,5,20.00,22.00,'D',4.00,42.00,'Developing',0,'2026-10-16 11:56:40','2026-10-16 11:56:40'),(124,38,9,110,4,5,31.00,39.00,'P',2.00,70.00,'Proficient',0,'2026-10-16 11:56:40','2026-10-16 11:56:40'),(125,39,9,110,4,5,47.00,37.00,'A',1.00,84.00,'Advanced',0,'2026-10-16 11:56:40','2026-10-16 11:56:40'),(126,40,10,88,4,5,17.00,16.00,'B',5.00,33.00,'Beginning',0,'2026-10-16 11:56:40','2026-10-16 11:56:40'),(127,41,10,88,4,5,29.00,32.00,'AP',3.00,61.00,'Approaching Proficiency',0,'2026-10-16 11:56:40','2026-10-16 11:56:40'),(128,42,10,88,4,5,37.00,46.00,'A',1.00,83.00,'Advanced',0,'2026-10-16 11:56:40','2026-10-16 11:56:40'),(129,43,10,88,4,5,49.00,44.00,'A',1.00,93.00,'Advanced',0,'2026-10-16 11:56:40','2026-10-16 11:56:40'),(130,44,10,88,4,5,44.00,50.00,'A',1.00,94.00,'Advanced',0,'2026-10-16 11:56:40','2026-10-16 11:56:40'),(131,45,10,88,4,5,43.00,39.00,'A',1.00,82.00,'Advanced',0,'2026-10-16 11:56:40','2026-10-16 11:56:40'),(132,46,10,88,4,5,29.00,36.00,'AP',3.00,65.00,'Approaching Proficiency',0,'2026-10-16 11:56:40','2026-10-16 11:56:40'),(133,47,10,88,4,5,27.00,30.00,'AP',3.00,57.00,'Approaching Proficiency',0,'2026-10-16 11:56:40','2026-10-16 11:56:40'),(134,48,10,88,4,5,37.00,46.00,'A',1.00,83.00,'Advanced',0,'2026-10-16 11:56:40','2026-10-16 11:56:40'),(135,40,10,96,4,5,26.00,14.00,'D',4.00,40.00,'Developing',0,'2026-10-16 11:56:40','2026-10-16 11:56:40'),(136,41,10,96,4,5,33.00,27.00,'AP',3.00,60.00,'Approaching Proficiency',0,'2026-10-16 11:56:40','2026-10-16 11:56:40'),(137,42,10,96,4,5,45.00,33.00,'P',2.00,78.00,'Proficient',0,'2026-10-16 11:56:40','2026-10-16 11:56:40'),(138,43,10,96,4,5,43.00,38.00,'A',1.00,81.00,'Advanced',0,'2026-10-16 11:56:40','2026-10-16 11:56:40'),(139,44,10,96,4,5,49.00,35.00,'A',1.00,84.00,'Advanced',0,'2026-10-16 11:56:40','2026-10-16 11:56:40'),(140,45,10,96,4,5,42.00,39.00,'A',1.00,81.00,'Advanced',0,'2026-10-16 11:56:40','2026-10-16 11:56:40'),(141,46,10,96,4,5,32.00,20.00,'D',4.00,52.00,'Developing',0,'2026-10-16 11:56:40','2026-10-16 11:56:40'),(142,47,10,96,4,5,26.00,14.00,'D',4.00,40.00,'Developing',0,'2026-10-16 11:56:40','2026-10-16 11:56:40'),(143,48,10,96,4,5,39.00,41.00,'A',1.00,80.00,'Advanced',0,'2026-10-16 11:56:40','2026-10-16 11:56:40'),(144,40,10,102,4,5,28.00,15.00,'D',4.00,43.00,'Developing',0,'2026-10-16 11:56:40','2026-10-16 11:56:40'),(145,41,10,102,4,5,31.00,31.00,'AP',3.00,62.00,'Approaching Proficiency',0,'2026-10-16 11:56:40','2026-10-16 11:56:40'),(146,42,10,102,4,5,43.00,45.00,'A',1.00,88.00,'Advanced',0,'2026-10-16 11:56:40','2026-10-16 11:56:40'),(147,43,10,102,4,5,46.00,48.00,'A',1.00,94.00,'Advanced',0,'2026-10-16 11:56:40','2026-10-16 11:56:40'),(148,44,10,102,4,5,43.00,49.00,'A',1.00,92.00,'Advanced',0,'2026-10-16 11:56:40','2026-10-16 11:56:40'),(149,45,10,102,4,5,37.00,29.00,'AP',3.00,66.00,'Approaching Proficiency',0,'2026-10-16 11:56:40','2026-10-16 11:56:40'),(150,46,10,102,4,5,22.00,36.00,'AP',3.00,58.00,'Approaching Proficiency',0,'2026-10-16 11:56:40','2026-10-16 11:56:40'),(151,47,10,102,4,5,20.00,22.00,'D',4.00,42.00,'Developing',0,'2026-10-16 11:56:40','2026-10-16 11:56:40'),(152,48,10,102,4,5,43.00,37.00,'A',1.00,80.00,'Advanced',0,'2026-10-16 11:56:40','2026-10-16 11:56:40'),(153,40,10,111,4,5,17.00,27.00,'D',4.00,44.00,'Developing',0,'2026-10-16 11:56:40','2026-10-16 11:56:40'),(154,41,10,111,4,5,37.00,42.00,'P',2.00,79.00,'Proficient',0,'2026-10-16 11:56:40','2026-10-16 11:56:40'),(155,42,10,111,4,5,33.00,30.00,'AP',3.00,63.00,'Approaching Proficiency',0,'2026-10-16 11:56:40','2026-10-16 11:56:40'),(156,43,10,111,4,5,44.00,50.00,'A',1.00,94.00,'Advanced',0,'2026-10-16 11:56:40','2026-10-16 11:56:40'),(157,44,10,111,4,5,49.00,49.00,'A',1.00,98.00,'Advanced',0,'2026-10-16 11:56:40','2026-10-16 11:56:40'),(158,45,10,111,4,5,33.00,44.00,'P',2.00,77.00,'Proficient',0,'2026-10-16 11:56:40','2026-10-16 11:56:40'),(159,46,10,111,4,5,31.00,31.00,'AP',3.00,62.00,'Approaching Proficiency',0,'2026-10-16 11:56:40','2026-10-16 11:56:40'),(160,47,10,111,4,5,21.00,10.00,'B',5.00,31.00,'Beginning',0,'2026-10-16 11:56:40','2026-10-16 11:56:40'),(161,48,10,111,4,5,44.00,32.00,'P',2.00,76.00,'Proficient',0,'2026-10-16 11:56:40','2026-10-16 11:56:40'),(162,49,11,89,4,5,31.00,24.00,'AP',3.00,55.00,'Approaching Proficiency',0,'2026-10-16 11:56:40','2026-10-16 11:56:40'),(163,50,11,89,4,5,19.00,14.00,'B',5.00,33.00,'Beginning',0,'2026-10-16 11:56:40','2026-10-16 11:56:40'),(164,51,11,89,4,5,39.00,48.00,'A',1.00,87.00,'Advanced',0,'2026-10-16 11:56:40','2026-10-16 11:56:40'),(165,52,11,89,4,5,45.00,37.00,'A',1.00,82.00,'Advanced',0,'2026-10-16 11:56:40','2026-10-16 11:56:40'),(166,53,11,89,4,5,33.00,35.00,'P',2.00,68.00,'Proficient',0,'2026-10-16 11:56:40','2026-10-16 11:56:40'),(167,54,11,89,4,5,21.00,22.00,'D',4.00,43.00,'Developing',0,'2026-10-16 11:56:40','2026-10-16 11:56:40'),(168,55,11,89,4,5,40.00,45.00,'A',1.00,85.00,'Advanced',0,'2026-10-16 11:56:40','2026-10-16 11:56:40'),(169,56,11,89,4,5,20.00,30.00,'D',4.00,50.00,'Developing',0,'2026-10-16 11:56:40','2026-10-16 11:56:40'),(170,57,11,89,4,5,36.00,28.00,'AP',3.00,64.00,'Approaching Proficiency',0,'2026-10-16 11:56:40','2026-10-16 11:56:40'),(171,49,11,97,4,5,35.00,38.00,'P',2.00,73.00,'Proficient',0,'2026-10-16 11:56:40','2026-10-16 11:56:40'),(172,50,11,97,4,5,24.00,14.00,'B',5.00,38.00,'Beginning',0,'2026-10-16 11:56:40','2026-10-16 11:56:40'),(173,51,11,97,4,5,39.00,43.00,'A',1.00,82.00,'Advanced',0,'2026-10-16 11:56:41','2026-10-16 11:56:41'),(174,52,11,97,4,5,41.00,50.00,'A',1.00,91.00,'Advanced',0,'2026-10-16 11:56:41','2026-10-16 11:56:41'),(175,53,11,97,4,5,23.00,19.00,'D',4.00,42.00,'Developing',0,'2026-10-16 11:56:41','2026-10-16 11:56:41'),(176,54,11,97,4,5,25.00,27.00,'D',4.00,52.00,'Developing',0,'2026-10-16 11:56:41','2026-10-16 11:56:41'),(177,55,11,97,4,5,46.00,45.00,'A',1.00,91.00,'Advanced',0,'2026-10-16 11:56:41','2026-10-16 11:56:41'),(178,56,11,97,4,5,20.00,17.00,'B',5.00,37.00,'Beginning',0,'2026-10-16 11:56:41','2026-10-16 11:56:41'),(179,57,11,97,4,5,34.00,29.00,'AP',3.00,63.00,'Approaching Proficiency',0,'2026-10-16 11:56:41','2026-10-16 11:56:41'),(180,49,11,103,4,5,40.00,25.00,'AP',3.00,65.00,'Approaching Proficiency',0,'2026-10-16 11:56:41','2026-10-16 11:56:41'),(181,50,11,103,4,5,30.00,18.00,'D',4.00,48.00,'Developing',0,'2026-10-16 11:56:41','2026-10-16 11:56:41'),(182,51,11,103,4,5,45.00,43.00,'A',1.00,88.00,'Advanced',0,'2026-10-16 11:56:41','2026-10-16 11:56:41'),(183,52,11,103,4,5,48.00,47.00,'A',1.00,95.00,'Advanced',0,'2026-10-16 11:56:41','2026-10-16 11:56:41'),(184,53,11,103,4,5,27.00,32.00,'AP',3.00,59.00,'Approaching Proficiency',0,'2026-10-16 11:56:41','2026-10-16 11:56:41'),(185,54,11,103,4,5,21.00,31.00,'D',4.00,52.00,'Developing',0,'2026-10-16 11:56:41','2026-10-16 11:56:41'),(186,55,11,103,4,5,44.00,29.00,'P',2.00,73.00,'Proficient',0,'2026-10-16 11:56:41','2026-10-16 11:56:41'),(187,56,11,103,4,5,26.00,14.00,'D',4.00,40.00,'Developing',0,'2026-10-16 11:56:41','2026-10-16 11:56:41'),(188,57,11,103,4,5,41.00,42.00,'A',1.00,83.00,'Advanced',0,'2026-10-16 11:56:41','2026-10-16 11:56:41'),(189,49,11,112,4,5,41.00,39.00,'A',1.00,80.00,'Advanced',0,'2026-10-16 11:56:41','2026-10-16 11:56:41'),(190,50,11,112,4,5,25.00,23.00,'D',4.00,48.00,'Developing',0,'2026-10-16 11:56:41','2026-10-16 11:56:41'),(191,51,11,112,4,5,40.00,50.00,'A',1.00,90.00,'Advanced',0,'2026-10-16 11:56:41','2026-10-16 11:56:41'),(192,52,11,112,4,5,50.00,46.00,'A',1.00,96.00,'Advanced',0,'2026-10-16 11:56:41','2026-10-16 11:56:41'),(193,53,11,112,4,5,26.00,30.00,'AP',3.00,56.00,'Approaching Proficiency',0,'2026-10-16 11:56:41','2026-10-16 11:56:41'),(194,54,11,112,4,5,22.00,27.00,'D',4.00,49.00,'Developing',0,'2026-10-16 11:56:41','2026-10-16 11:56:41'),(195,55,11,112,4,5,40.00,33.00,'P',2.00,73.00,'Proficient',0,'2026-10-16 11:56:41','2026-10-16 11:56:41'),(196,56,11,112,4,5,25.00,34.00,'AP',3.00,59.00,'Approaching Proficiency',0,'2026-10-16 11:56:41','2026-10-16 11:56:41'),(197,57,11,112,4,5,36.00,28.00,'AP',3.00,64.00,'Approaching Proficiency',0,'2026-10-16 11:56:41','2026-10-16 11:56:41'),(198,49,11,121,4,5,41.00,28.00,'P',2.00,69.00,'Proficient',0,'2026-10-16 11:56:41','2026-10-16 11:56:41'),(199,50,11,121,4,5,23.00,21.00,'D',4.00,44.00,'Developing',0,'2026-10-16 11:56:41','2026-10-16 11:56:41'),(200,51,11,121,4,5,44.00,33.00,'P',2.00,77.00,'Proficient',0,'2026-10-16 11:56:41','2026-10-16 11:56:41'),(201,52,11,121,4,5,42.00,47.00,'A',1.00,89.00,'Advanced',0,'2026-10-16 11:56:41','2026-10-16 11:56:41'),(202,53,11,121,4,5,25.00,32.00,'AP',3.00,57.00,'Approaching Proficiency',0,'2026-10-16 11:56:41','2026-10-16 11:56:41'),(203,54,11,121,4,5,17.00,15.00,'B',5.00,32.00,'Beginning',0,'2026-10-16 11:56:41','2026-10-16 11:56:41'),(204,55,11,121,4,5,37.00,38.00,'P',2.00,75.00,'Proficient',0,'2026-10-16 11:56:41','2026-10-16 11:56:41'),(205,56,11,121,4,5,26.00,26.00,'D',4.00,52.00,'Developing',0,'2026-10-16 11:56:41','2026-10-16 11:56:41'),(206,57,11,121,4,5,41.00,29.00,'P',2.00,70.00,'Proficient',0,'2026-10-16 11:56:41','2026-10-16 11:56:41'),(207,49,11,130,4,5,35.00,28.00,'AP',3.00,63.00,'Approaching Proficiency',0,'2026-10-16 11:56:41','2026-10-16 11:56:41'),(208,50,11,130,4,5,22.00,18.00,'D',4.00,40.00,'Developing',0,'2026-10-16 11:56:41','2026-10-16 11:56:41'),(209,51,11,130,4,5,42.00,48.00,'A',1.00,90.00,'Advanced',0,'2026-10-16 11:56:41','2026-10-16 11:56:41'),(210,52,11,130,4,5,42.00,50.00,'A',1.00,92.00,'Advanced',0,'2026-10-16 11:56:41','2026-10-16 11:56:41'),(211,53,11,130,4,5,26.00,30.00,'AP',3.00,56.00,'Approaching Proficiency',0,'2026-10-16 11:56:41','2026-10-16 11:56:41'),(212,54,11,130,4,5,21.00,25.00,'D',4.00,46.00,'Developing',0,'2026-10-16 11:56:41','2026-10-16 11:56:41'),(213,55,11,130,4,5,43.00,43.00,'A',1.00,86.00,'Advanced',0,'2026-10-16 11:56:41','2026-10-16 11:56:41'),(214,56,11,130,4,5,31.00,24.00,'AP',3.00,55.00,'Approaching Proficiency',0,'2026-10-16 11:56:41','2026-10-16 11:56:41'),(215,57,11,130,4,5,39.00,36.00,'P',2.00,75.00,'Proficient',0,'2026-10-16 11:56:41','2026-10-16 11:56:41'),(216,49,11,139,4,5,38.00,30.00,'P',2.00,68.00,'Proficient',0,'2026-10-16 11:56:41','2026-10-16 11:56:41'),(217,50,11,139,4,5,19.00,29.00,'D',4.00,48.00,'Developing',0,'2026-10-16 11:56:41','2026-10-16 11:56:41'),(218,51,11,139,4,5,47.00,34.00,'A',1.00,81.00,'Advanced',0,'2026-10-16 11:56:41','2026-10-16 11:56:41'),(219,52,11,139,4,5,42.00,38.00,'A',1.00,80.00,'Advanced',0,'2026-10-16 11:56:41','2026-10-16 11:56:41'),(220,53,11,139,4,5,32.00,20.00,'D',4.00,52.00,'Developing',0,'2026-10-16 11:56:41','2026-10-16 11:56:41'),(221,54,11,139,4,5,28.00,18.00,'D',4.00,46.00,'Developing',0,'2026-10-16 11:56:41','2026-10-16 11:56:41'),(222,55,11,139,4,5,35.00,39.00,'P',2.00,74.00,'Proficient',0,'2026-10-16 11:56:41','2026-10-16 11:56:41'),(223,56,11,139,4,5,25.00,14.00,'B',5.00,39.00,'Beginning',0,'2026-10-16 11:56:41','2026-10-16 11:56:41'),(224,57,11,139,4,5,42.00,45.00,'A',1.00,87.00,'Advanced',0,'2026-10-16 11:56:41','2026-10-16 11:56:41'),(225,49,11,148,4,5,39.00,25.00,'AP',3.00,64.00,'Approaching Proficiency',0,'2026-10-16 11:56:41','2026-10-16 11:56:41'),(226,50,11,148,4,5,21.00,26.00,'D',4.00,47.00,'Developing',0,'2026-10-16 11:56:41','2026-10-16 11:56:41'),(227,51,11,148,4,5,43.00,36.00,'P',2.00,79.00,'Proficient',0,'2026-10-16 11:56:41','2026-10-16 11:56:41'),(228,52,11,148,4,5,50.00,41.00,'A',1.00,91.00,'Advanced',0,'2026-10-16 11:56:41','2026-10-16 11:56:41'),(229,53,11,148,4,5,23.00,20.00,'D',4.00,43.00,'Developing',0,'2026-10-16 11:56:41','2026-10-16 11:56:41'),(230,54,11,148,4,5,21.00,16.00,'B',5.00,37.00,'Beginning',0,'2026-10-16 11:56:41','2026-10-16 11:56:41'),(231,55,11,148,4,5,45.00,36.00,'A',1.00,81.00,'Advanced',0,'2026-10-16 11:56:41','2026-10-16 11:56:41'),(232,56,11,148,4,5,27.00,26.00,'D',4.00,53.00,'Developing',0,'2026-10-16 11:56:41','2026-10-16 11:56:41'),(233,57,11,148,4,5,40.00,29.00,'P',2.00,69.00,'Proficient',0,'2026-10-16 11:56:41','2026-10-16 11:56:41'),(234,49,11,151,4,5,37.00,31.00,'P',2.00,68.00,'Proficient',0,'2026-10-16 11:56:41','2026-10-16 11:56:41'),(235,50,11,151,4,5,24.00,27.00,'D',4.00,51.00,'Developing',0,'2026-10-16 11:56:41','2026-10-16 11:56:41'),(236,51,11,151,4,5,50.00,45.00,'A',1.00,95.00,'Advanced',0,'2026-10-16 11:56:41','2026-10-16 11:56:41'),(237,52,11,151,4,5,49.00,44.00,'A',1.00,93.00,'Advanced',0,'2026-10-16 11:56:41','2026-10-16 11:56:41'),(238,53,11,151,4,5,27.00,30.00,'AP',3.00,57.00,'Approaching Proficiency',0,'2026-10-16 11:56:41','2026-10-16 11:56:41'),(239,54,11,151,4,5,25.00,12.00,'B',5.00,37.00,'Beginning',0,'2026-10-16 11:56:41','2026-10-16 11:56:41'),(240,55,11,151,4,5,43.00,44.00,'A',1.00,87.00,'Advanced',0,'2026-10-16 11:56:41','2026-10-16 11:56:41'),(241,56,11,151,4,5,23.00,20.00,'D',4.00,43.00,'Developing',0,'2026-10-16 11:56:41','2026-10-16 11:56:41'),(242,57,11,151,4,5,39.00,25.00,'AP',3.00,64.00,'Approaching Proficiency',0,'2026-10-16 11:56:41','2026-10-16 11:56:41'),(243,49,11,154,4,5,37.00,41.00,'P',2.00,78.00,'Proficient',0,'2026-10-16 11:56:41','2026-10-16 11:56:41'),(244,50,11,154,4,5,23.00,25.00,'D',4.00,48.00,'Developing',0,'2026-10-16 11:56:41','2026-10-16 11:56:41'),(245,51,11,154,4,5,41.00,40.00,'A',1.00,81.00,'Advanced',0,'2026-10-16 11:56:41','2026-10-16 11:56:41'),(246,52,11,154,4,5,45.00,50.00,'A',1.00,95.00,'Advanced',0,'2026-10-16 11:56:41','2026-10-16 11:56:41'),(247,53,11,154,4,5,32.00,26.00,'AP',3.00,58.00,'Approaching Proficiency',0,'2026-10-16 11:56:41','2026-10-16 11:56:41'),(248,54,11,154,4,5,22.00,29.00,'D',4.00,51.00,'Developing',0,'2026-10-16 11:56:41','2026-10-16 11:56:41'),(249,55,11,154,4,5,42.00,48.00,'A',1.00,90.00,'Advanced',0,'2026-10-16 11:56:41','2026-10-16 11:56:41'),(250,56,11,154,4,5,23.00,27.00,'D',4.00,50.00,'Developing',0,'2026-10-16 11:56:41','2026-10-16 11:56:41'),(251,57,11,154,4,5,40.00,41.00,'A',1.00,81.00,'Advanced',0,'2026-10-16 11:56:41','2026-10-16 11:56:41'),(252,49,11,160,4,5,32.00,43.00,'P',2.00,75.00,'Proficient',0,'2026-10-16 11:56:41','2026-10-16 11:56:41'),(253,50,11,160,4,5,26.00,29.00,'AP',3.00,55.00,'Approaching Proficiency',0,'2026-10-16 11:56:41','2026-10-16 11:56:41'),(254,51,11,160,4,5,42.00,39.00,'A',1.00,81.00,'Advanced',0,'2026-10-16 11:56:41','2026-10-16 11:56:41'),(255,52,11,160,4,5,48.00,50.00,'A',1.00,98.00,'Advanced',0,'2026-10-16 11:56:41','2026-10-16 11:56:41'),(256,53,11,160,4,5,25.00,29.00,'AP',3.00,54.00,'Approaching Proficiency',0,'2026-10-16 11:56:41','2026-10-16 11:56:41'),(257,54,11,160,4,5,20.00,32.00,'D',4.00,52.00,'Developing',0,'2026-10-16 11:56:41','2026-10-16 11:56:41'),(258,55,11,160,4,5,37.00,36.00,'P',2.00,73.00,'Proficient',0,'2026-10-16 11:56:41','2026-10-16 11:56:41'),(259,56,11,160,4,5,30.00,25.00,'AP',3.00,55.00,'Approaching Proficiency',0,'2026-10-16 11:56:41','2026-10-16 11:56:41'),(260,57,11,160,4,5,38.00,43.00,'A',1.00,81.00,'Advanced',0,'2026-10-16 11:56:41','2026-10-16 11:56:41'),(261,58,12,90,4,5,37.00,33.00,'P',2.00,70.00,'Proficient',0,'2026-10-16 11:56:41','2026-10-16 11:56:41'),(262,59,12,90,4,5,42.00,44.00,'A',1.00,86.00,'Advanced',0,'2026-10-16 11:56:41','2026-10-16 11:56:41'),(263,60,12,90,4,5,40.00,35.00,'P',2.00,75.00,'Proficient',0,'2026-10-16 11:56:41','2026-10-16 11:56:41'),(264,61,12,90,4,5,32.00,36.00,'P',2.00,68.00,'Proficient',0,'2026-10-16 11:56:41','2026-10-16 11:56:41'),(265,62,12,90,4,5,27.00,14.00,'D',4.00,41.00,'Developing',0,'2026-10-16 11:56:41','2026-10-16 11:56:41'),(266,63,12,90,4,5,20.00,26.00,'D',4.00,46.00,'Developing',0,'2026-10-16 11:56:41','2026-10-16 11:56:41'),(267,64,12,90,4,5,43.00,48.00,'A',1.00,91.00,'Advanced',0,'2026-10-16 11:56:41','2026-10-16 11:56:41'),(268,65,12,90,4,5,26.00,26.00,'D',4.00,52.00,'Developing',0,'2026-10-16 11:56:41','2026-10-16 11:56:41'),(269,66,12,90,4,5,38.00,42.00,'A',1.00,80.00,'Advanced',0,'2026-10-16 11:56:41','2026-10-16 11:56:41'),(270,58,12,98,4,5,39.00,38.00,'P',2.00,77.00,'Proficient',0,'2026-10-16 11:56:41','2026-10-16 11:56:41'),(271,59,12,98,4,5,31.00,28.00,'AP',3.00,59.00,'Approaching Proficiency',0,'2026-10-16 11:56:41','2026-10-16 11:56:41'),(272,60,12,98,4,5,49.00,48.00,'A',1.00,97.00,'Advanced',0,'2026-10-16 11:56:41','2026-10-16 11:56:41'),(273,61,12,98,4,5,33.00,25.00,'AP',3.00,58.00,'Approaching Proficiency',0,'2026-10-16 11:56:41','2026-10-16 11:56:41'),(274,62,12,98,4,5,29.00,17.00,'D',4.00,46.00,'Developing',0,'2026-10-16 11:56:41','2026-10-16 11:56:41'),(275,63,12,98,4,5,23.00,15.00,'B',5.00,38.00,'Beginning',0,'2026-10-16 11:56:41','2026-10-16 11:56:41'),(276,64,12,98,4,5,46.00,38.00,'A',1.00,84.00,'Advanced',0,'2026-10-16 11:56:41','2026-10-16 11:56:41'),(277,65,12,98,4,5,21.00,33.00,'AP',3.00,54.00,'Approaching Proficiency',0,'2026-10-16 11:56:41','2026-10-16 11:56:41'),(278,66,12,98,4,5,32.00,36.00,'P',2.00,68.00,'Proficient',0,'2026-10-16 11:56:41','2026-10-16 11:56:41'),(279,58,12,104,4,5,42.00,27.00,'P',2.00,69.00,'Proficient',0,'2026-10-16 11:56:41','2026-10-16 11:56:41'),(280,59,12,104,4,5,36.00,35.00,'P',2.00,71.00,'Proficient',0,'2026-10-16 11:56:41','2026-10-16 11:56:41'),(281,60,12,104,4,5,49.00,48.00,'A',1.00,97.00,'Advanced',0,'2026-10-16 11:56:41','2026-10-16 11:56:41'),(282,61,12,104,4,5,34.00,28.00,'AP',3.00,62.00,'Approaching Proficiency',0,'2026-10-16 11:56:41','2026-10-16 11:56:41'),(283,62,12,104,4,5,28.00,21.00,'D',4.00,49.00,'Developing',0,'2026-10-16 11:56:41','2026-10-16 11:56:41'),(284,63,12,104,4,5,27.00,23.00,'D',4.00,50.00,'Developing',0,'2026-10-16 11:56:41','2026-10-16 11:56:41'),(285,64,12,104,4,5,45.00,50.00,'A',1.00,95.00,'Advanced',0,'2026-10-16 11:56:41','2026-10-16 11:56:41'),(286,65,12,104,4,5,19.00,16.00,'B',5.00,35.00,'Beginning',0,'2026-10-16 11:56:41','2026-10-16 11:56:41'),(287,66,12,104,4,5,33.00,40.00,'P',2.00,73.00,'Proficient',0,'2026-10-16 11:56:41','2026-10-16 11:56:41'),(288,58,12,113,4,5,38.00,43.00,'A',1.00,81.00,'Advanced',0,'2026-10-16 11:56:41','2026-10-16 11:56:41'),(289,59,12,113,4,5,41.00,30.00,'P',2.00,71.00,'Proficient',0,'2026-10-16 11:56:41','2026-10-16 11:56:41'),(290,60,12,113,4,5,50.00,50.00,'A',1.00,100.00,'Advanced',0,'2026-10-16 11:56:41','2026-10-16 11:56:41'),(291,61,12,113,4,5,39.00,40.00,'P',2.00,79.00,'Proficient',0,'2026-10-16 11:56:41','2026-10-16 11:56:41'),(292,62,12,113,4,5,23.00,33.00,'AP',3.00,56.00,'Approaching Proficiency',0,'2026-10-16 11:56:41','2026-10-16 11:56:41'),(293,63,12,113,4,5,30.00,27.00,'AP',3.00,57.00,'Approaching Proficiency',0,'2026-10-16 11:56:41','2026-10-16 11:56:41'),(294,64,12,113,4,5,45.00,50.00,'A',1.00,95.00,'Advanced',0,'2026-10-16 11:56:41','2026-10-16 11:56:41'),(295,65,12,113,4,5,31.00,29.00,'AP',3.00,60.00,'Approaching Proficiency',0,'2026-10-16 11:56:41','2026-10-16 11:56:41'),(296,66,12,113,4,5,32.00,43.00,'P',2.00,75.00,'Proficient',0,'2026-10-16 11:56:41','2026-10-16 11:56:41'),(297,58,12,122,4,5,38.00,27.00,'AP',3.00,65.00,'Approaching Proficiency',0,'2026-10-16 11:56:41','2026-10-16 11:56:41'),(298,59,12,122,4,5,42.00,29.00,'P',2.00,71.00,'Proficient',0,'2026-10-16 11:56:41','2026-10-16 11:56:41'),(299,60,12,122,4,5,50.00,35.00,'A',1.00,85.00,'Advanced',0,'2026-10-16 11:56:41','2026-10-16 11:56:41'),(300,61,12,122,4,5,30.00,28.00,'AP',3.00,58.00,'Approaching Proficiency',0,'2026-10-16 11:56:42','2026-10-16 11:56:42'),(301,62,12,122,4,5,23.00,28.00,'D',4.00,51.00,'Developing',0,'2026-10-16 11:56:42','2026-10-16 11:56:42'),(302,63,12,122,4,5,24.00,27.00,'D',4.00,51.00,'Developing',0,'2026-10-16 11:56:42','2026-10-16 11:56:42'),(303,64,12,122,4,5,50.00,41.00,'A',1.00,91.00,'Advanced',0,'2026-10-16 11:56:42','2026-10-16 11:56:42'),(304,65,12,122,4,5,29.00,30.00,'AP',3.00,59.00,'Approaching Proficiency',0,'2026-10-16 11:56:42','2026-10-16 11:56:42'),(305,66,12,122,4,5,40.00,30.00,'P',2.00,70.00,'Proficient',0,'2026-10-16 11:56:42','2026-10-16 11:56:42'),(306,58,12,131,4,5,39.00,35.00,'P',2.00,74.00,'Proficient',0,'2026-10-16 11:56:42','2026-10-16 11:56:42'),(307,59,12,131,4,5,42.00,44.00,'A',1.00,86.00,'Advanced',0,'2026-10-16 11:56:42','2026-10-16 11:56:42'),(308,60,12,131,4,5,48.00,46.00,'A',1.00,94.00,'Advanced',0,'2026-10-16 11:56:42','2026-10-16 11:56:42'),(309,61,12,131,4,5,34.00,41.00,'P',2.00,75.00,'Proficient',0,'2026-10-16 11:56:42','2026-10-16 11:56:42'),(310,62,12,131,4,5,27.00,24.00,'D',4.00,51.00,'Developing',0,'2026-10-16 11:56:42','2026-10-16 11:56:42'),(311,63,12,131,4,5,22.00,35.00,'AP',3.00,57.00,'Approaching Proficiency',0,'2026-10-16 11:56:42','2026-10-16 11:56:42'),(312,64,12,131,4,5,48.00,46.00,'A',1.00,94.00,'Advanced',0,'2026-10-16 11:56:42','2026-10-16 11:56:42'),(313,65,12,131,4,5,25.00,33.00,'AP',3.00,58.00,'Approaching Proficiency',0,'2026-10-16 11:56:42','2026-10-16 11:56:42'),(314,66,12,131,4,5,41.00,42.00,'A',1.00,83.00,'Advanced',0,'2026-10-16 11:56:42','2026-10-16 11:56:42'),(315,58,12,140,4,5,31.00,38.00,'P',2.00,69.00,'Proficient',0,'2026-10-16 11:56:42','2026-10-16 11:56:42'),(316,59,12,140,4,5,30.00,38.00,'P',2.00,68.00,'Proficient',0,'2026-10-16 11:56:42','2026-10-16 11:56:42'),(317,60,12,140,4,5,47.00,44.00,'A',1.00,91.00,'Advanced',0,'2026-10-16 11:56:42','2026-10-16 11:56:42'),(318,61,12,140,4,5,36.00,40.00,'P',2.00,76.00,'Proficient',0,'2026-10-16 11:56:42','2026-10-16 11:56:42'),(319,62,12,140,4,5,29.00,17.00,'D',4.00,46.00,'Developing',0,'2026-10-16 11:56:42','2026-10-16 11:56:42'),(320,63,12,140,4,5,23.00,25.00,'D',4.00,48.00,'Developing',0,'2026-10-16 11:56:42','2026-10-16 11:56:42'),(321,64,12,140,4,5,38.00,34.00,'P',2.00,72.00,'Proficient',0,'2026-10-16 11:56:42','2026-10-16 11:56:42'),(322,65,12,140,4,5,27.00,25.00,'D',4.00,52.00,'Developing',0,'2026-10-16 11:56:42','2026-10-16 11:56:42'),(323,66,12,140,4,5,35.00,45.00,'A',1.00,80.00,'Advanced',0,'2026-10-16 11:56:42','2026-10-16 11:56:42'),(324,58,12,149,4,5,37.00,40.00,'P',2.00,77.00,'Proficient',0,'2026-10-16 11:56:42','2026-10-16 11:56:42'),(325,59,12,149,4,5,41.00,41.00,'A',1.00,82.00,'Advanced',0,'2026-10-16 11:56:42','2026-10-16 11:56:42'),(326,60,12,149,4,5,47.00,50.00,'A',1.00,97.00,'Advanced',0,'2026-10-16 11:56:42','2026-10-16 11:56:42'),(327,61,12,149,4,5,34.00,42.00,'P',2.00,76.00,'Proficient',0,'2026-10-16 11:56:42','2026-10-16 11:56:42'),(328,62,12,149,4,5,26.00,14.00,'D',4.00,40.00,'Developing',0,'2026-10-16 11:56:42','2026-10-16 11:56:42'),(329,63,12,149,4,5,30.00,34.00,'AP',3.00,64.00,'Approaching Proficiency',0,'2026-10-16 11:56:42','2026-10-16 11:56:42'),(330,64,12,149,4,5,46.00,44.00,'A',1.00,90.00,'Advanced',0,'2026-10-16 11:56:42','2026-10-16 11:56:42'),(331,65,12,149,4,5,30.00,19.00,'D',4.00,49.00,'Developing',0,'2026-10-16 11:56:42','2026-10-16 11:56:42'),(332,66,12,149,4,5,36.00,38.00,'P',2.00,74.00,'Proficient',0,'2026-10-16 11:56:42','2026-10-16 11:56:42'),(333,58,12,152,4,5,35.00,36.00,'P',2.00,71.00,'Proficient',0,'2026-10-16 11:56:42','2026-10-16 11:56:42'),(334,59,12,152,4,5,39.00,43.00,'A',1.00,82.00,'Advanced',0,'2026-10-16 11:56:42','2026-10-16 11:56:42'),(335,60,12,152,4,5,50.00,45.00,'A',1.00,95.00,'Advanced',0,'2026-10-16 11:56:42','2026-10-16 11:56:42'),(336,61,12,152,4,5,38.00,40.00,'P',2.00,78.00,'Proficient',0,'2026-10-16 11:56:42','2026-10-16 11:56:42'),(337,62,12,152,4,5,28.00,31.00,'AP',3.00,59.00,'Approaching Proficiency',0,'2026-10-16 11:56:42','2026-10-16 11:56:42'),(338,63,12,152,4,5,29.00,31.00,'AP',3.00,60.00,'Approaching Proficiency',0,'2026-10-16 11:56:42','2026-10-16 11:56:42'),(339,64,12,152,4,5,44.00,36.00,'A',1.00,80.00,'Advanced',0,'2026-10-16 11:56:42','2026-10-16 11:56:42'),(340,65,12,152,4,5,22.00,30.00,'D',4.00,52.00,'Developing',0,'2026-10-16 11:56:42','2026-10-16 11:56:42'),(341,66,12,152,4,5,39.00,28.00,'AP',3.00,67.00,'Approaching Proficiency',0,'2026-10-16 11:56:42','2026-10-16 11:56:42'),(342,58,12,155,4,5,41.00,42.00,'A',1.00,83.00,'Advanced',0,'2026-10-16 11:56:42','2026-10-16 11:56:42'),(343,59,12,155,4,5,35.00,40.00,'P',2.00,75.00,'Proficient',0,'2026-10-16 11:56:42','2026-10-16 11:56:42'),(344,60,12,155,4,5,48.00,36.00,'A',1.00,84.00,'Advanced',0,'2026-10-16 11:56:42','2026-10-16 11:56:42'),(345,61,12,155,4,5,30.00,27.00,'AP',3.00,57.00,'Approaching Proficiency',0,'2026-10-16 11:56:42','2026-10-16 11:56:42'),(346,62,12,155,4,5,20.00,19.00,'B',5.00,39.00,'Beginning',0,'2026-10-16 11:56:42','2026-10-16 11:56:42'),(347,63,12,155,4,5,23.00,19.00,'D',4.00,42.00,'Developing',0,'2026-10-16 11:56:42','2026-10-16 11:56:42'),(348,64,12,155,4,5,47.00,42.00,'A',1.00,89.00,'Advanced',0,'2026-10-16 11:56:42','2026-10-16 11:56:42'),(349,65,12,155,4,5,20.00,31.00,'D',4.00,51.00,'Developing',0,'2026-10-16 11:56:42','2026-10-16 11:56:42'),(350,66,12,155,4,5,36.00,29.00,'AP',3.00,65.00,'Approaching Proficiency',0,'2026-10-16 11:56:42','2026-10-16 11:56:42'),(351,58,12,161,4,5,36.00,40.00,'P',2.00,76.00,'Proficient',0,'2026-10-16 11:56:42','2026-10-16 11:56:42'),(352,59,12,161,4,5,42.00,42.00,'A',1.00,84.00,'Advanced',0,'2026-10-16 11:56:42','2026-10-16 11:56:42'),(353,60,12,161,4,5,44.00,39.00,'A',1.00,83.00,'Advanced',0,'2026-10-16 11:56:42','2026-10-16 11:56:42'),(354,61,12,161,4,5,41.00,42.00,'A',1.00,83.00,'Advanced',0,'2026-10-16 11:56:42','2026-10-16 11:56:42'),(355,62,12,161,4,5,22.00,14.00,'B',5.00,36.00,'Beginning',0,'2026-10-16 11:56:42','2026-10-16 11:56:42'),(356,63,12,161,4,5,26.00,21.00,'D',4.00,47.00,'Developing',0,'2026-10-16 11:56:42','2026-10-16 11:56:42'),(357,64,12,161,4,5,38.00,36.00,'P',2.00,74.00,'Proficient',0,'2026-10-16 11:56:42','2026-10-16 11:56:42'),(358,65,12,161,4,5,20.00,27.00,'D',4.00,47.00,'Developing',0,'2026-10-16 11:56:42','2026-10-16 11:56:42'),(359,66,12,161,4,5,42.00,33.00,'P',2.00,75.00,'Proficient',0,'2026-10-16 11:56:42','2026-10-16 11:56:42'),(360,67,13,91,4,5,50.00,41.00,'A',1.00,91.00,'Advanced',0,'2026-10-16 11:56:42','2026-10-16 11:56:42'),(361,68,13,91,4,5,44.00,50.00,'A',1.00,94.00,'Advanced',0,'2026-10-16 11:56:42','2026-10-16 11:56:42'),(362,69,13,91,4,5,39.00,40.00,'P',2.00,79.00,'Proficient',0,'2026-10-16 11:56:42','2026-10-16 11:56:42'),(363,70,13,91,4,5,27.00,23.00,'D',4.00,50.00,'Developing',0,'2026-10-16 11:56:42','2026-10-16 11:56:42'),(364,71,13,91,4,5,23.00,25.00,'D',4.00,48.00,'Developing',0,'2026-10-16 11:56:42','2026-10-16 11:56:42'),(365,72,13,91,4,5,34.00,33.00,'AP',3.00,67.00,'Approaching Proficiency',0,'2026-10-16 11:56:42','2026-10-16 11:56:42'),(366,73,13,91,4,5,42.00,41.00,'A',1.00,83.00,'Advanced',0,'2026-10-16 11:56:42','2026-10-16 11:56:42'),(367,74,13,91,4,5,31.00,27.00,'AP',3.00,58.00,'Approaching Proficiency',0,'2026-10-16 11:56:42','2026-10-16 11:56:42'),(368,75,13,91,4,5,41.00,46.00,'A',1.00,87.00,'Advanced',0,'2026-10-16 11:56:42','2026-10-16 11:56:42'),(369,67,13,99,4,5,46.00,50.00,'A',1.00,96.00,'Advanced',0,'2026-10-16 11:56:42','2026-10-16 11:56:42'),(370,68,13,99,4,5,41.00,42.00,'A',1.00,83.00,'Advanced',0,'2026-10-16 11:56:42','2026-10-16 11:56:42'),(371,69,13,99,4,5,47.00,50.00,'A',1.00,97.00,'Advanced',0,'2026-10-16 11:56:42','2026-10-16 11:56:42'),(372,70,13,99,4,5,20.00,20.00,'D',4.00,40.00,'Developing',0,'2026-10-16 11:56:42','2026-10-16 11:56:42'),(373,71,13,99,4,5,25.00,25.00,'D',4.00,50.00,'Developing',0,'2026-10-16 11:56:42','2026-10-16 11:56:42'),(374,72,13,99,4,5,42.00,46.00,'A',1.00,88.00,'Advanced',0,'2026-10-16 11:56:42','2026-10-16 11:56:42'),(375,73,13,99,4,5,50.00,38.00,'A',1.00,88.00,'Advanced',0,'2026-10-16 11:56:42','2026-10-16 11:56:42'),(376,74,13,99,4,5,30.00,25.00,'AP',3.00,55.00,'Approaching Proficiency',0,'2026-10-16 11:56:42','2026-10-16 11:56:42'),(377,75,13,99,4,5,40.00,44.00,'A',1.00,84.00,'Advanced',0,'2026-10-16 11:56:42','2026-10-16 11:56:42'),(378,67,13,105,4,5,44.00,39.00,'A',1.00,83.00,'Advanced',0,'2026-10-16 11:56:42','2026-10-16 11:56:42'),(379,68,13,105,4,5,39.00,33.00,'P',2.00,72.00,'Proficient',0,'2026-10-16 11:56:42','2026-10-16 11:56:42'),(380,69,13,105,4,5,47.00,43.00,'A',1.00,90.00,'Advanced',0,'2026-10-16 11:56:42','2026-10-16 11:56:42'),(381,70,13,105,4,5,20.00,20.00,'D',4.00,40.00,'Developing',0,'2026-10-16 11:56:42','2026-10-16 11:56:42'),(382,71,13,105,4,5,20.00,14.00,'B',5.00,34.00,'Beginning',0,'2026-10-16 11:56:42','2026-10-16 11:56:42'),(383,72,13,105,4,5,44.00,43.00,'A',1.00,87.00,'Advanced',0,'2026-10-16 11:56:42','2026-10-16 11:56:42'),(384,73,13,105,4,5,50.00,50.00,'A',1.00,100.00,'Advanced',0,'2026-10-16 11:56:42','2026-10-16 11:56:42'),(385,74,13,105,4,5,34.00,42.00,'P',2.00,76.00,'Proficient',0,'2026-10-16 11:56:42','2026-10-16 11:56:42'),(386,75,13,105,4,5,36.00,45.00,'A',1.00,81.00,'Advanced',0,'2026-10-16 11:56:42','2026-10-16 11:56:42'),(387,67,13,114,4,5,50.00,43.00,'A',1.00,93.00,'Advanced',0,'2026-10-16 11:56:42','2026-10-16 11:56:42'),(388,68,13,114,4,5,41.00,44.00,'A',1.00,85.00,'Advanced',0,'2026-10-16 11:56:42','2026-10-16 11:56:42'),(389,69,13,114,4,5,40.00,42.00,'A',1.00,82.00,'Advanced',0,'2026-10-16 11:56:42','2026-10-16 11:56:42'),(390,70,13,114,4,5,24.00,20.00,'D',4.00,44.00,'Developing',0,'2026-10-16 11:56:42','2026-10-16 11:56:42'),(391,71,13,114,4,5,28.00,30.00,'AP',3.00,58.00,'Approaching Proficiency',0,'2026-10-16 11:56:42','2026-10-16 11:56:42'),(392,72,13,114,4,5,36.00,47.00,'A',1.00,83.00,'Advanced',0,'2026-10-16 11:56:42','2026-10-16 11:56:42'),(393,73,13,114,4,5,48.00,48.00,'A',1.00,96.00,'Advanced',0,'2026-10-16 11:56:42','2026-10-16 11:56:42'),(394,74,13,114,4,5,31.00,41.00,'P',2.00,72.00,'Proficient',0,'2026-10-16 11:56:42','2026-10-16 11:56:42'),(395,75,13,114,4,5,38.00,42.00,'A',1.00,80.00,'Advanced',0,'2026-10-16 11:56:42','2026-10-16 11:56:42'),(396,67,13,123,4,5,45.00,50.00,'A',1.00,95.00,'Advanced',0,'2026-10-16 11:56:42','2026-10-16 11:56:42'),(397,68,13,123,4,5,49.00,41.00,'A',1.00,90.00,'Advanced',0,'2026-10-16 11:56:42','2026-10-16 11:56:42'),(398,69,13,123,4,5,42.00,46.00,'A',1.00,88.00,'Advanced',0,'2026-10-16 11:56:42','2026-10-16 11:56:42'),(399,70,13,123,4,5,27.00,29.00,'AP',3.00,56.00,'Approaching Proficiency',0,'2026-10-16 11:56:42','2026-10-16 11:56:42'),(400,71,13,123,4,5,28.00,16.00,'D',4.00,44.00,'Developing',0,'2026-10-16 11:56:42','2026-10-16 11:56:42'),(401,72,13,123,4,5,44.00,49.00,'A',1.00,93.00,'Advanced',0,'2026-10-16 11:56:42','2026-10-16 11:56:42'),(402,73,13,123,4,5,40.00,36.00,'P',2.00,76.00,'Proficient',0,'2026-10-16 11:56:42','2026-10-16 11:56:42'),(403,74,13,123,4,5,35.00,39.00,'P',2.00,74.00,'Proficient',0,'2026-10-16 11:56:42','2026-10-16 11:56:42'),(404,75,13,123,4,5,46.00,39.00,'A',1.00,85.00,'Advanced',0,'2026-10-16 11:56:42','2026-10-16 11:56:42'),(405,67,13,132,4,5,50.00,47.00,'A',1.00,97.00,'Advanced',0,'2026-10-16 11:56:42','2026-10-16 11:56:42'),(406,68,13,132,4,5,47.00,46.00,'A',1.00,93.00,'Advanced',0,'2026-10-16 11:56:42','2026-10-16 11:56:42'),(407,69,13,132,4,5,47.00,41.00,'A',1.00,88.00,'Advanced',0,'2026-10-16 11:56:42','2026-10-16 11:56:42'),(408,70,13,132,4,5,27.00,29.00,'AP',3.00,56.00,'Approaching Proficiency',0,'2026-10-16 11:56:42','2026-10-16 11:56:42'),(409,71,13,132,4,5,25.00,22.00,'D',4.00,47.00,'Developing',0,'2026-10-16 11:56:42','2026-10-16 11:56:42'),(410,72,13,132,4,5,35.00,44.00,'P',2.00,79.00,'Proficient',0,'2026-10-16 11:56:42','2026-10-16 11:56:42'),(411,73,13,132,4,5,46.00,50.00,'A',1.00,96.00,'Advanced',0,'2026-10-16 11:56:42','2026-10-16 11:56:42'),(412,74,13,132,4,5,33.00,32.00,'AP',3.00,65.00,'Approaching Proficiency',0,'2026-10-16 11:56:42','2026-10-16 11:56:42'),(413,75,13,132,4,5,39.00,41.00,'A',1.00,80.00,'Advanced',0,'2026-10-16 11:56:42','2026-10-16 11:56:42'),(414,67,13,141,4,5,50.00,39.00,'A',1.00,89.00,'Advanced',0,'2026-10-16 11:56:42','2026-10-16 11:56:42'),(415,68,13,141,4,5,48.00,36.00,'A',1.00,84.00,'Advanced',0,'2026-10-16 11:56:42','2026-10-16 11:56:42'),(416,69,13,141,4,5,46.00,45.00,'A',1.00,91.00,'Advanced',0,'2026-10-16 11:56:42','2026-10-16 11:56:42'),(417,70,13,141,4,5,17.00,23.00,'D',4.00,40.00,'Developing',0,'2026-10-16 11:56:42','2026-10-16 11:56:42'),(418,71,13,141,4,5,25.00,31.00,'AP',3.00,56.00,'Approaching Proficiency',0,'2026-10-16 11:56:42','2026-10-16 11:56:42'),(419,72,13,141,4,5,35.00,39.00,'P',2.00,74.00,'Proficient',0,'2026-10-16 11:56:42','2026-10-16 11:56:42'),(420,73,13,141,4,5,48.00,48.00,'A',1.00,96.00,'Advanced',0,'2026-10-16 11:56:42','2026-10-16 11:56:42'),(421,74,13,141,4,5,40.00,32.00,'P',2.00,72.00,'Proficient',0,'2026-10-16 11:56:42','2026-10-16 11:56:42'),(422,75,13,141,4,5,41.00,47.00,'A',1.00,88.00,'Advanced',0,'2026-10-16 11:56:42','2026-10-16 11:56:42'),(423,67,13,150,4,5,44.00,50.00,'A',1.00,94.00,'Advanced',0,'2026-10-16 11:56:42','2026-10-16 11:56:42'),(424,68,13,150,4,5,38.00,34.00,'P',2.00,72.00,'Proficient',0,'2026-10-16 11:56:42','2026-10-16 11:56:42'),(425,69,13,150,4,5,46.00,37.00,'A',1.00,83.00,'Advanced',0,'2026-10-16 11:56:43','2026-10-16 11:56:43'),(426,70,13,150,4,5,24.00,12.00,'B',5.00,36.00,'Beginning',0,'2026-10-16 11:56:43','2026-10-16 11:56:43'),(427,71,13,150,4,5,31.00,15.00,'D',4.00,46.00,'Developing',0,'2026-10-16 11:56:43','2026-10-16 11:56:43'),(428,72,13,150,4,5,46.00,49.00,'A',1.00,95.00,'Advanced',0,'2026-10-16 11:56:43','2026-10-16 11:56:43'),(429,73,13,150,4,5,43.00,49.00,'A',1.00,92.00,'Advanced',0,'2026-10-16 11:56:43','2026-10-16 11:56:43'),(430,74,13,150,4,5,41.00,31.00,'P',2.00,72.00,'Proficient',0,'2026-10-16 11:56:43','2026-10-16 11:56:43'),(431,75,13,150,4,5,41.00,45.00,'A',1.00,86.00,'Advanced',0,'2026-10-16 11:56:43','2026-10-16 11:56:43'),(432,67,13,153,4,5,43.00,39.00,'A',1.00,82.00,'Advanced',0,'2026-10-16 11:56:43','2026-10-16 11:56:43'),(433,68,13,153,4,5,41.00,50.00,'A',1.00,91.00,'Advanced',0,'2026-10-16 11:56:43','2026-10-16 11:56:43'),(434,69,13,153,4,5,43.00,41.00,'A',1.00,84.00,'Advanced',0,'2026-10-16 11:56:43','2026-10-16 11:56:43'),(435,70,13,153,4,5,19.00,32.00,'D',4.00,51.00,'Developing',0,'2026-10-16 11:56:43','2026-10-16 11:56:43'),(436,71,13,153,4,5,21.00,30.00,'D',4.00,51.00,'Developing',0,'2026-10-16 11:56:43','2026-10-16 11:56:43'),(437,72,13,153,4,5,39.00,42.00,'A',1.00,81.00,'Advanced',0,'2026-10-16 11:56:43','2026-10-16 11:56:43'),(438,73,13,153,4,5,49.00,37.00,'A',1.00,86.00,'Advanced',0,'2026-10-16 11:56:43','2026-10-16 11:56:43'),(439,74,13,153,4,5,42.00,25.00,'AP',3.00,67.00,'Approaching Proficiency',0,'2026-10-16 11:56:43','2026-10-16 11:56:43'),(440,75,13,153,4,5,34.00,44.00,'P',2.00,78.00,'Proficient',0,'2026-10-16 11:56:43','2026-10-16 11:56:43'),(441,67,13,156,4,5,42.00,37.00,'P',2.00,79.00,'Proficient',0,'2026-10-16 11:56:43','2026-10-16 11:56:43'),(442,68,13,156,4,5,41.00,36.00,'P',2.00,77.00,'Proficient',0,'2026-10-16 11:56:43','2026-10-16 11:56:43'),(443,69,13,156,4,5,39.00,46.00,'A',1.00,85.00,'Advanced',0,'2026-10-16 11:56:43','2026-10-16 11:56:43'),(444,70,13,156,4,5,29.00,31.00,'AP',3.00,60.00,'Approaching Proficiency',0,'2026-10-16 11:56:43','2026-10-16 11:56:43'),(445,71,13,156,4,5,26.00,14.00,'D',4.00,40.00,'Developing',0,'2026-10-16 11:56:43','2026-10-16 11:56:43'),(446,72,13,156,4,5,34.00,31.00,'AP',3.00,65.00,'Approaching Proficiency',0,'2026-10-16 11:56:43','2026-10-16 11:56:43'),(447,73,13,156,4,5,41.00,50.00,'A',1.00,91.00,'Advanced',0,'2026-10-16 11:56:43','2026-10-16 11:56:43'),(448,74,13,156,4,5,38.00,26.00,'AP',3.00,64.00,'Approaching Proficiency',0,'2026-10-16 11:56:43','2026-10-16 11:56:43'),(449,75,13,156,4,5,43.00,44.00,'A',1.00,87.00,'Advanced',0,'2026-10-16 11:56:43','2026-10-16 11:56:43'),(450,67,13,162,4,5,50.00,41.00,'A',1.00,91.00,'Advanced',0,'2026-10-16 11:56:43','2026-10-16 11:56:43'),(451,68,13,162,4,5,49.00,35.00,'A',1.00,84.00,'Advanced',0,'2026-10-16 11:56:43','2026-10-16 11:56:43'),(452,69,13,162,4,5,47.00,50.00,'A',1.00,97.00,'Advanced',0,'2026-10-16 11:56:43','2026-10-16 11:56:43'),(453,70,13,162,4,5,26.00,21.00,'D',4.00,47.00,'Developing',0,'2026-10-16 11:56:43','2026-10-16 11:56:43'),(454,71,13,162,4,5,29.00,21.00,'D',4.00,50.00,'Developing',0,'2026-10-16 11:56:43','2026-10-16 11:56:43'),(455,72,13,162,4,5,45.00,29.00,'P',2.00,74.00,'Proficient',0,'2026-10-16 11:56:43','2026-10-16 11:56:43'),(456,73,13,162,4,5,50.00,50.00,'A',1.00,100.00,'Advanced',0,'2026-10-16 11:56:43','2026-10-16 11:56:43'),(457,74,13,162,4,5,30.00,29.00,'AP',3.00,59.00,'Approaching Proficiency',0,'2026-10-16 11:56:43','2026-10-16 11:56:43'),(458,75,13,162,4,5,38.00,44.00,'A',1.00,82.00,'Advanced',0,'2026-10-16 11:56:43','2026-10-16 11:56:43'),(459,76,14,106,4,5,21.00,30.00,'5',5.00,51.00,'Average',0,'2026-10-16 11:56:43','2026-10-16 11:56:43'),(460,77,14,106,4,5,28.00,28.00,'4',4.00,56.00,'High Average',0,'2026-10-16 11:56:43','2026-10-16 11:56:43'),(461,78,14,106,4,5,25.00,29.00,'5',5.00,54.00,'Average',0,'2026-10-16 11:56:43','2026-10-16 11:56:43'),(462,79,14,106,4,5,21.00,13.00,'9',9.00,34.00,'Lowest',0,'2026-10-16 11:56:43','2026-10-16 11:56:43'),(463,80,14,106,4,5,38.00,35.00,'2',2.00,73.00,'Higher',0,'2026-10-16 11:56:43','2026-10-16 11:56:43'),(464,81,14,106,4,5,42.00,41.00,'1',1.00,83.00,'Highest',0,'2026-10-16 11:56:43','2026-10-16 11:56:43'),(465,82,14,106,4,5,30.00,36.00,'3',3.00,66.00,'High',0,'2026-10-16 11:56:43','2026-10-16 11:56:43'),(466,83,14,106,4,5,27.00,13.00,'7',7.00,40.00,'Low',0,'2026-10-16 11:56:43','2026-10-16 11:56:43'),(467,84,14,106,4,5,48.00,39.00,'1',1.00,87.00,'Highest',0,'2026-10-16 11:56:43','2026-10-16 11:56:43'),(468,76,14,115,4,5,24.00,21.00,'6',6.00,45.00,'Low Average',0,'2026-10-16 11:56:43','2026-10-16 11:56:43'),(469,77,14,115,4,5,34.00,27.00,'3',3.00,61.00,'High',0,'2026-10-16 11:56:43','2026-10-16 11:56:43'),(470,78,14,115,4,5,33.00,20.00,'5',5.00,53.00,'Average',0,'2026-10-16 11:56:43','2026-10-16 11:56:43'),(471,79,14,115,4,5,26.00,19.00,'6',6.00,45.00,'Low Average',0,'2026-10-16 11:56:43','2026-10-16 11:56:43'),(472,80,14,115,4,5,38.00,29.00,'3',3.00,67.00,'High',0,'2026-10-16 11:56:43','2026-10-16 11:56:43'),(473,81,14,115,4,5,38.00,46.00,'1',1.00,84.00,'Highest',0,'2026-10-16 11:56:43','2026-10-16 11:56:43'),(474,82,14,115,4,5,33.00,26.00,'4',4.00,59.00,'High Average',0,'2026-10-16 11:56:43','2026-10-16 11:56:43'),(475,83,14,115,4,5,25.00,23.00,'6',6.00,48.00,'Low Average',0,'2026-10-16 11:56:43','2026-10-16 11:56:43'),(476,84,14,115,4,5,45.00,37.00,'1',1.00,82.00,'Highest',0,'2026-10-16 11:56:43','2026-10-16 11:56:43'),(477,76,14,124,4,5,23.00,12.00,'8',8.00,35.00,'Lower',0,'2026-10-16 11:56:43','2026-10-16 11:56:43'),(478,77,14,124,4,5,27.00,38.00,'3',3.00,65.00,'High',0,'2026-10-16 11:56:43','2026-10-16 11:56:43'),(479,78,14,124,4,5,32.00,29.00,'3',3.00,61.00,'High',0,'2026-10-16 11:56:43','2026-10-16 11:56:43'),(480,79,14,124,4,5,23.00,13.00,'8',8.00,36.00,'Lower',0,'2026-10-16 11:56:43','2026-10-16 11:56:43'),(481,80,14,124,4,5,35.00,30.00,'3',3.00,65.00,'High',0,'2026-10-16 11:56:43','2026-10-16 11:56:43'),(482,81,14,124,4,5,35.00,31.00,'3',3.00,66.00,'High',0,'2026-10-16 11:56:43','2026-10-16 11:56:43'),(483,82,14,124,4,5,33.00,41.00,'2',2.00,74.00,'Higher',0,'2026-10-16 11:56:43','2026-10-16 11:56:43'),(484,83,14,124,4,5,27.00,27.00,'5',5.00,54.00,'Average',0,'2026-10-16 11:56:43','2026-10-16 11:56:43'),(485,84,14,124,4,5,48.00,34.00,'1',1.00,82.00,'Highest',0,'2026-10-16 11:56:43','2026-10-16 11:56:43'),(486,76,14,133,4,5,18.00,25.00,'7',7.00,43.00,'Low',0,'2026-10-16 11:56:43','2026-10-16 11:56:43'),(487,77,14,133,4,5,35.00,30.00,'3',3.00,65.00,'High',0,'2026-10-16 11:56:43','2026-10-16 11:56:43'),(488,78,14,133,4,5,27.00,38.00,'3',3.00,65.00,'High',0,'2026-10-16 11:56:43','2026-10-16 11:56:43'),(489,79,14,133,4,5,18.00,31.00,'6',6.00,49.00,'Low Average',0,'2026-10-16 11:56:43','2026-10-16 11:56:43'),(490,80,14,133,4,5,34.00,39.00,'2',2.00,73.00,'Higher',0,'2026-10-16 11:56:43','2026-10-16 11:56:43'),(491,81,14,133,4,5,37.00,38.00,'2',2.00,75.00,'Higher',0,'2026-10-16 11:56:43','2026-10-16 11:56:43'),(492,82,14,133,4,5,35.00,34.00,'3',3.00,69.00,'High',0,'2026-10-16 11:56:43','2026-10-16 11:56:43'),(493,83,14,133,4,5,27.00,23.00,'5',5.00,50.00,'Average',0,'2026-10-16 11:56:43','2026-10-16 11:56:43'),(494,84,14,133,4,5,49.00,39.00,'1',1.00,88.00,'Highest',0,'2026-10-16 11:56:43','2026-10-16 11:56:43'),(495,76,14,142,4,5,20.00,23.00,'7',7.00,43.00,'Low',0,'2026-10-16 11:56:43','2026-10-16 11:56:43'),(496,77,14,142,4,5,27.00,27.00,'5',5.00,54.00,'Average',0,'2026-10-16 11:56:43','2026-10-16 11:56:43'),(497,78,14,142,4,5,26.00,31.00,'4',4.00,57.00,'High Average',0,'2026-10-16 11:56:43','2026-10-16 11:56:43'),(498,79,14,142,4,5,28.00,12.00,'7',7.00,40.00,'Low',0,'2026-10-16 11:56:43','2026-10-16 11:56:43'),(499,80,14,142,4,5,45.00,38.00,'1',1.00,83.00,'Highest',0,'2026-10-16 11:56:43','2026-10-16 11:56:43'),(500,81,14,142,4,5,40.00,36.00,'2',2.00,76.00,'Higher',0,'2026-10-16 11:56:43','2026-10-16 11:56:43'),(501,82,14,142,4,5,39.00,33.00,'2',2.00,72.00,'Higher',0,'2026-10-16 11:56:43','2026-10-16 11:56:43'),(502,83,14,142,4,5,19.00,12.00,'9',9.00,31.00,'Lowest',0,'2026-10-16 11:56:43','2026-10-16 11:56:43'),(503,84,14,142,4,5,45.00,45.00,'1',1.00,90.00,'Highest',0,'2026-10-16 11:56:43','2026-10-16 11:56:43'),(504,76,14,157,4,5,19.00,22.00,'7',7.00,41.00,'Low',0,'2026-10-16 11:56:43','2026-10-16 11:56:43'),(505,77,14,157,4,5,31.00,18.00,'6',6.00,49.00,'Low Average',0,'2026-10-16 11:56:43','2026-10-16 11:56:43'),(506,78,14,157,4,5,25.00,24.00,'6',6.00,49.00,'Low Average',0,'2026-10-16 11:56:43','2026-10-16 11:56:43'),(507,79,14,157,4,5,25.00,17.00,'7',7.00,42.00,'Low',0,'2026-10-16 11:56:43','2026-10-16 11:56:43'),(508,80,14,157,4,5,37.00,31.00,'3',3.00,68.00,'High',0,'2026-10-16 11:56:43','2026-10-16 11:56:43'),(509,81,14,157,4,5,37.00,29.00,'3',3.00,66.00,'High',0,'2026-10-16 11:56:43','2026-10-16 11:56:43'),(510,82,14,157,4,5,34.00,37.00,'2',2.00,71.00,'Higher',0,'2026-10-16 11:56:43','2026-10-16 11:56:43'),(511,83,14,157,4,5,27.00,16.00,'7',7.00,43.00,'Low',0,'2026-10-16 11:56:43','2026-10-16 11:56:43'),(512,84,14,157,4,5,50.00,44.00,'1',1.00,94.00,'Highest',0,'2026-10-16 11:56:43','2026-10-16 11:56:43'),(513,76,14,163,4,5,27.00,21.00,'6',6.00,48.00,'Low Average',0,'2026-10-16 11:56:43','2026-10-16 11:56:43'),(514,77,14,163,4,5,31.00,30.00,'3',3.00,61.00,'High',0,'2026-10-16 11:56:43','2026-10-16 11:56:43'),(515,78,14,163,4,5,27.00,19.00,'6',6.00,46.00,'Low Average',0,'2026-10-16 11:56:43','2026-10-16 11:56:43'),(516,79,14,163,4,5,28.00,24.00,'5',5.00,52.00,'Average',0,'2026-10-16 11:56:43','2026-10-16 11:56:43'),(517,80,14,163,4,5,33.00,43.00,'2',2.00,76.00,'Higher',0,'2026-10-16 11:56:43','2026-10-16 11:56:43'),(518,81,14,163,4,5,42.00,42.00,'1',1.00,84.00,'Highest',0,'2026-10-16 11:56:43','2026-10-16 11:56:43'),(519,82,14,163,4,5,35.00,26.00,'3',3.00,61.00,'High',0,'2026-10-16 11:56:43','2026-10-16 11:56:43'),(520,83,14,163,4,5,28.00,20.00,'6',6.00,48.00,'Low Average',0,'2026-10-16 11:56:43','2026-10-16 11:56:43'),(521,84,14,163,4,5,41.00,40.00,'1',1.00,81.00,'Highest',0,'2026-10-16 11:56:43','2026-10-16 11:56:43'),(522,76,14,166,4,5,22.00,21.00,'7',7.00,43.00,'Low',0,'2026-10-16 11:56:43','2026-10-16 11:56:43'),(523,77,14,166,4,5,35.00,18.00,'5',5.00,53.00,'Average',0,'2026-10-16 11:56:43','2026-10-16 11:56:43'),(524,78,14,166,4,5,27.00,32.00,'4',4.00,59.00,'High Average',0,'2026-10-16 11:56:43','2026-10-16 11:56:43'),(525,79,14,166,4,5,17.00,24.00,'7',7.00,41.00,'Low',0,'2026-10-16 11:56:43','2026-10-16 11:56:43'),(526,80,14,166,4,5,36.00,41.00,'2',2.00,77.00,'Higher',0,'2026-10-16 11:56:43','2026-10-16 11:56:43'),(527,81,14,166,4,5,45.00,40.00,'1',1.00,85.00,'Highest',0,'2026-10-16 11:56:43','2026-10-16 11:56:43'),(528,82,14,166,4,5,33.00,34.00,'3',3.00,67.00,'High',0,'2026-10-16 11:56:43','2026-10-16 11:56:43'),(529,83,14,166,4,5,21.00,30.00,'5',5.00,51.00,'Average',0,'2026-10-16 11:56:43','2026-10-16 11:56:43'),(530,84,14,166,4,5,49.00,43.00,'1',1.00,92.00,'Highest',0,'2026-10-16 11:56:43','2026-10-16 11:56:43'),(531,76,14,169,4,5,23.00,29.00,'5',5.00,52.00,'Average',0,'2026-10-16 11:56:43','2026-10-16 11:56:43'),(532,77,14,169,4,5,23.00,27.00,'5',5.00,50.00,'Average',0,'2026-10-16 11:56:43','2026-10-16 11:56:43'),(533,78,14,169,4,5,28.00,33.00,'3',3.00,61.00,'High',0,'2026-10-16 11:56:43','2026-10-16 11:56:43'),(534,79,14,169,4,5,18.00,16.00,'9',9.00,34.00,'Lowest',0,'2026-10-16 11:56:43','2026-10-16 11:56:43'),(535,80,14,169,4,5,38.00,43.00,'1',1.00,81.00,'Highest',0,'2026-10-16 11:56:43','2026-10-16 11:56:43'),(536,81,14,169,4,5,39.00,47.00,'1',1.00,86.00,'Highest',0,'2026-10-16 11:56:43','2026-10-16 11:56:43'),(537,82,14,169,4,5,34.00,39.00,'2',2.00,73.00,'Higher',0,'2026-10-16 11:56:43','2026-10-16 11:56:43'),(538,83,14,169,4,5,23.00,22.00,'6',6.00,45.00,'Low Average',0,'2026-10-16 11:56:43','2026-10-16 11:56:43'),(539,84,14,169,4,5,44.00,38.00,'1',1.00,82.00,'Highest',0,'2026-10-16 11:56:43','2026-10-16 11:56:43'),(540,76,14,172,4,5,23.00,27.00,'5',5.00,50.00,'Average',0,'2026-10-16 11:56:43','2026-10-16 11:56:43'),(541,77,14,172,4,5,23.00,24.00,'6',6.00,47.00,'Low Average',0,'2026-10-16 11:56:43','2026-10-16 11:56:43'),(542,78,14,172,4,5,33.00,27.00,'3',3.00,60.00,'High',0,'2026-10-16 11:56:43','2026-10-16 11:56:43'),(543,79,14,172,4,5,20.00,12.00,'9',9.00,32.00,'Lowest',0,'2026-10-16 11:56:43','2026-10-16 11:56:43'),(544,80,14,172,4,5,35.00,32.00,'3',3.00,67.00,'High',0,'2026-10-16 11:56:43','2026-10-16 11:56:43'),(545,81,14,172,4,5,34.00,35.00,'3',3.00,69.00,'High',0,'2026-10-16 11:56:43','2026-10-16 11:56:43'),(546,82,14,172,4,5,41.00,26.00,'3',3.00,67.00,'High',0,'2026-10-16 11:56:43','2026-10-16 11:56:43'),(547,83,14,172,4,5,27.00,22.00,'6',6.00,49.00,'Low Average',0,'2026-10-16 11:56:44','2026-10-16 11:56:44'),(548,84,14,172,4,5,44.00,39.00,'1',1.00,83.00,'Highest',0,'2026-10-16 11:56:44','2026-10-16 11:56:44'),(549,76,14,175,4,5,27.00,32.00,'4',4.00,59.00,'High Average',0,'2026-10-16 11:56:44','2026-10-16 11:56:44'),(550,77,14,175,4,5,25.00,33.00,'4',4.00,58.00,'High Average',0,'2026-10-16 11:56:44','2026-10-16 11:56:44'),(551,78,14,175,4,5,34.00,31.00,'3',3.00,65.00,'High',0,'2026-10-16 11:56:44','2026-10-16 11:56:44'),(552,79,14,175,4,5,20.00,23.00,'7',7.00,43.00,'Low',0,'2026-10-16 11:56:44','2026-10-16 11:56:44'),(553,80,14,175,4,5,44.00,31.00,'2',2.00,75.00,'Higher',0,'2026-10-16 11:56:44','2026-10-16 11:56:44'),(554,81,14,175,4,5,37.00,31.00,'3',3.00,68.00,'High',0,'2026-10-16 11:56:44','2026-10-16 11:56:44'),(555,82,14,175,4,5,40.00,44.00,'1',1.00,84.00,'Highest',0,'2026-10-16 11:56:44','2026-10-16 11:56:44'),(556,83,14,175,4,5,17.00,26.00,'7',7.00,43.00,'Low',0,'2026-10-16 11:56:44','2026-10-16 11:56:44'),(557,84,14,175,4,5,48.00,39.00,'1',1.00,87.00,'Highest',0,'2026-10-16 11:56:44','2026-10-16 11:56:44'),(558,85,15,2,4,5,35.00,32.00,'3',3.00,67.00,'High',0,'2026-10-16 11:56:44','2026-10-16 11:56:44'),(559,86,15,2,4,5,28.00,32.00,'3',3.00,60.00,'High',0,'2026-10-16 11:56:44','2026-10-16 11:56:44'),(560,87,15,2,4,5,20.00,19.00,'8',8.00,39.00,'Lower',0,'2026-10-16 11:56:44','2026-10-16 11:56:44'),(561,88,15,2,4,5,31.00,29.00,'3',3.00,60.00,'High',0,'2026-10-16 11:56:44','2026-10-16 11:56:44'),(562,89,15,2,4,5,34.00,25.00,'4',4.00,59.00,'High Average',0,'2026-10-16 11:56:44','2026-10-16 11:56:44'),(563,90,15,2,4,5,29.00,26.00,'4',4.00,55.00,'High Average',0,'2026-10-16 11:56:44','2026-10-16 11:56:44'),(564,91,15,2,4,5,31.00,19.00,'5',5.00,50.00,'Average',0,'2026-10-16 11:56:44','2026-10-16 11:56:44'),(565,92,15,2,4,5,31.00,33.00,'3',3.00,64.00,'High',0,'2026-10-16 11:56:44','2026-10-16 11:56:44'),(566,93,15,2,4,5,50.00,46.00,'1',1.00,96.00,'Highest',0,'2026-10-16 11:56:44','2026-10-16 11:56:44'),(567,85,15,107,4,5,38.00,41.00,'2',2.00,79.00,'Higher',0,'2026-10-16 11:56:44','2026-10-16 11:56:44'),(568,86,15,107,4,5,31.00,23.00,'5',5.00,54.00,'Average',0,'2026-10-16 11:56:44','2026-10-16 11:56:44'),(569,87,15,107,4,5,24.00,21.00,'6',6.00,45.00,'Low Average',0,'2026-10-16 11:56:44','2026-10-16 11:56:44'),(570,88,15,107,4,5,23.00,21.00,'7',7.00,44.00,'Low',0,'2026-10-16 11:56:44','2026-10-16 11:56:44'),(571,89,15,107,4,5,25.00,30.00,'4',4.00,55.00,'High Average',0,'2026-10-16 11:56:44','2026-10-16 11:56:44'),(572,90,15,107,4,5,33.00,29.00,'3',3.00,62.00,'High',0,'2026-10-16 11:56:44','2026-10-16 11:56:44'),(573,91,15,107,4,5,24.00,35.00,'4',4.00,59.00,'High Average',0,'2026-10-16 11:56:44','2026-10-16 11:56:44'),(574,92,15,107,4,5,36.00,33.00,'3',3.00,69.00,'High',0,'2026-10-16 11:56:44','2026-10-16 11:56:44'),(575,93,15,107,4,5,41.00,36.00,'2',2.00,77.00,'Higher',0,'2026-10-16 11:56:44','2026-10-16 11:56:44'),(576,85,15,116,4,5,32.00,39.00,'2',2.00,71.00,'Higher',0,'2026-10-16 11:56:44','2026-10-16 11:56:44'),(577,86,15,116,4,5,19.00,22.00,'7',7.00,41.00,'Low',0,'2026-10-16 11:56:44','2026-10-16 11:56:44'),(578,87,15,116,4,5,29.00,19.00,'6',6.00,48.00,'Low Average',0,'2026-10-16 11:56:44','2026-10-16 11:56:44'),(579,88,15,116,4,5,25.00,37.00,'3',3.00,62.00,'High',0,'2026-10-16 11:56:44','2026-10-16 11:56:44'),(580,89,15,116,4,5,27.00,24.00,'5',5.00,51.00,'Average',0,'2026-10-16 11:56:44','2026-10-16 11:56:44'),(581,90,15,116,4,5,25.00,18.00,'7',7.00,43.00,'Low',0,'2026-10-16 11:56:44','2026-10-16 11:56:44'),(582,91,15,116,4,5,32.00,27.00,'4',4.00,59.00,'High Average',0,'2026-10-16 11:56:44','2026-10-16 11:56:44'),(583,92,15,116,4,5,26.00,36.00,'3',3.00,62.00,'High',0,'2026-10-16 11:56:44','2026-10-16 11:56:44'),(584,93,15,116,4,5,44.00,46.00,'1',1.00,90.00,'Highest',0,'2026-10-16 11:56:44','2026-10-16 11:56:44'),(585,85,15,125,4,5,35.00,34.00,'3',3.00,69.00,'High',0,'2026-10-16 11:56:44','2026-10-16 11:56:44'),(586,86,15,125,4,5,27.00,31.00,'4',4.00,58.00,'High Average',0,'2026-10-16 11:56:44','2026-10-16 11:56:44'),(587,87,15,125,4,5,29.00,19.00,'6',6.00,48.00,'Low Average',0,'2026-10-16 11:56:44','2026-10-16 11:56:44'),(588,88,15,125,4,5,23.00,28.00,'5',5.00,51.00,'Average',0,'2026-10-16 11:56:44','2026-10-16 11:56:44'),(589,89,15,125,4,5,29.00,30.00,'4',4.00,59.00,'High Average',0,'2026-10-16 11:56:44','2026-10-16 11:56:44'),(590,90,15,125,4,5,28.00,20.00,'6',6.00,48.00,'Low Average',0,'2026-10-16 11:56:44','2026-10-16 11:56:44'),(591,91,15,125,4,5,25.00,21.00,'6',6.00,46.00,'Low Average',0,'2026-10-16 11:56:44','2026-10-16 11:56:44'),(592,92,15,125,4,5,36.00,31.00,'3',3.00,67.00,'High',0,'2026-10-16 11:56:44','2026-10-16 11:56:44'),(593,93,15,125,4,5,48.00,39.00,'1',1.00,87.00,'Highest',0,'2026-10-16 11:56:44','2026-10-16 11:56:44'),(594,85,15,134,4,5,30.00,26.00,'4',4.00,56.00,'High Average',0,'2026-10-16 11:56:44','2026-10-16 11:56:44'),(595,86,15,134,4,5,26.00,27.00,'5',5.00,53.00,'Average',0,'2026-10-16 11:56:44','2026-10-16 11:56:44'),(596,87,15,134,4,5,24.00,21.00,'6',6.00,45.00,'Low Average',0,'2026-10-16 11:56:44','2026-10-16 11:56:44'),(597,88,15,134,4,5,31.00,23.00,'5',5.00,54.00,'Average',0,'2026-10-16 11:56:44','2026-10-16 11:56:44'),(598,89,15,134,4,5,23.00,23.00,'6',6.00,46.00,'Low Average',0,'2026-10-16 11:56:44','2026-10-16 11:56:44'),(599,90,15,134,4,5,21.00,19.00,'7',7.00,40.00,'Low',0,'2026-10-16 11:56:44','2026-10-16 11:56:44'),(600,91,15,134,4,5,28.00,21.00,'6',6.00,49.00,'Low Average',0,'2026-10-16 11:56:44','2026-10-16 11:56:44'),(601,92,15,134,4,5,36.00,22.00,'4',4.00,58.00,'High Average',0,'2026-10-16 11:56:44','2026-10-16 11:56:44'),(602,93,15,134,4,5,43.00,41.00,'1',1.00,84.00,'Highest',0,'2026-10-16 11:56:44','2026-10-16 11:56:44'),(603,85,15,143,4,5,26.00,35.00,'3',3.00,61.00,'High',0,'2026-10-16 11:56:44','2026-10-16 11:56:44'),(604,86,15,143,4,5,26.00,31.00,'4',4.00,57.00,'High Average',0,'2026-10-16 11:56:44','2026-10-16 11:56:44'),(605,87,15,143,4,5,27.00,33.00,'3',3.00,60.00,'High',0,'2026-10-16 11:56:44','2026-10-16 11:56:44'),(606,88,15,143,4,5,27.00,32.00,'4',4.00,59.00,'High Average',0,'2026-10-16 11:56:44','2026-10-16 11:56:44'),(607,89,15,143,4,5,34.00,21.00,'4',4.00,55.00,'High Average',0,'2026-10-16 11:56:44','2026-10-16 11:56:44'),(608,90,15,143,4,5,32.00,36.00,'3',3.00,68.00,'High',0,'2026-10-16 11:56:44','2026-10-16 11:56:44'),(609,91,15,143,4,5,28.00,32.00,'3',3.00,60.00,'High',0,'2026-10-16 11:56:44','2026-10-16 11:56:44'),(610,92,15,143,4,5,27.00,25.00,'5',5.00,52.00,'Average',0,'2026-10-16 11:56:44','2026-10-16 11:56:44'),(611,93,15,143,4,5,45.00,50.00,'1',1.00,95.00,'Highest',0,'2026-10-16 11:56:44','2026-10-16 11:56:44'),(612,85,15,158,4,5,26.00,29.00,'4',4.00,55.00,'High Average',0,'2026-10-16 11:56:44','2026-10-16 11:56:44'),(613,86,15,158,4,5,22.00,33.00,'4',4.00,55.00,'High Average',0,'2026-10-16 11:56:44','2026-10-16 11:56:44'),(614,87,15,158,4,5,23.00,25.00,'6',6.00,48.00,'Low Average',0,'2026-10-16 11:56:44','2026-10-16 11:56:44'),(615,88,15,158,4,5,26.00,21.00,'6',6.00,47.00,'Low Average',0,'2026-10-16 11:56:44','2026-10-16 11:56:44'),(616,89,15,158,4,5,23.00,33.00,'4',4.00,56.00,'High Average',0,'2026-10-16 11:56:44','2026-10-16 11:56:44'),(617,90,15,158,4,5,26.00,26.00,'5',5.00,52.00,'Average',0,'2026-10-16 11:56:44','2026-10-16 11:56:44'),(618,91,15,158,4,5,24.00,19.00,'7',7.00,43.00,'Low',0,'2026-10-16 11:56:44','2026-10-16 11:56:44'),(619,92,15,158,4,5,27.00,37.00,'3',3.00,64.00,'High',0,'2026-10-16 11:56:44','2026-10-16 11:56:44'),(620,93,15,158,4,5,43.00,50.00,'1',1.00,93.00,'Highest',0,'2026-10-16 11:56:44','2026-10-16 11:56:44'),(621,85,15,164,4,5,37.00,38.00,'2',2.00,75.00,'Higher',0,'2026-10-16 11:56:44','2026-10-16 11:56:44'),(622,86,15,164,4,5,30.00,33.00,'3',3.00,63.00,'High',0,'2026-10-16 11:56:44','2026-10-16 11:56:44'),(623,87,15,164,4,5,26.00,30.00,'4',4.00,56.00,'High Average',0,'2026-10-16 11:56:44','2026-10-16 11:56:44'),(624,88,15,164,4,5,29.00,24.00,'5',5.00,53.00,'Average',0,'2026-10-16 11:56:44','2026-10-16 11:56:44'),(625,89,15,164,4,5,35.00,31.00,'3',3.00,66.00,'High',0,'2026-10-16 11:56:44','2026-10-16 11:56:44'),(626,90,15,164,4,5,24.00,26.00,'5',5.00,50.00,'Average',0,'2026-10-16 11:56:44','2026-10-16 11:56:44'),(627,91,15,164,4,5,32.00,27.00,'4',4.00,59.00,'High Average',0,'2026-10-16 11:56:44','2026-10-16 11:56:44'),(628,92,15,164,4,5,36.00,24.00,'3',3.00,60.00,'High',0,'2026-10-16 11:56:44','2026-10-16 11:56:44'),(629,93,15,164,4,5,39.00,49.00,'1',1.00,88.00,'Highest',0,'2026-10-16 11:56:44','2026-10-16 11:56:44'),(630,85,15,167,4,5,32.00,29.00,'3',3.00,61.00,'High',0,'2026-10-16 11:56:44','2026-10-16 11:56:44'),(631,86,15,167,4,5,20.00,30.00,'5',5.00,50.00,'Average',0,'2026-10-16 11:56:44','2026-10-16 11:56:44'),(632,87,15,167,4,5,29.00,22.00,'5',5.00,51.00,'Average',0,'2026-10-16 11:56:44','2026-10-16 11:56:44'),(633,88,15,167,4,5,27.00,17.00,'7',7.00,44.00,'Low',0,'2026-10-16 11:56:44','2026-10-16 11:56:44'),(634,89,15,167,4,5,34.00,38.00,'2',2.00,72.00,'Higher',0,'2026-10-16 11:56:44','2026-10-16 11:56:44'),(635,90,15,167,4,5,24.00,26.00,'5',5.00,50.00,'Average',0,'2026-10-16 11:56:44','2026-10-16 11:56:44'),(636,91,15,167,4,5,24.00,32.00,'4',4.00,56.00,'High Average',0,'2026-10-16 11:56:44','2026-10-16 11:56:44'),(637,92,15,167,4,5,34.00,20.00,'5',5.00,54.00,'Average',0,'2026-10-16 11:56:44','2026-10-16 11:56:44'),(638,93,15,167,4,5,49.00,39.00,'1',1.00,88.00,'Highest',0,'2026-10-16 11:56:44','2026-10-16 11:56:44'),(639,85,15,170,4,5,38.00,22.00,'3',3.00,60.00,'High',0,'2026-10-16 11:56:44','2026-10-16 11:56:44'),(640,86,15,170,4,5,19.00,20.00,'8',8.00,39.00,'Lower',0,'2026-10-16 11:56:44','2026-10-16 11:56:44'),(641,87,15,170,4,5,31.00,16.00,'6',6.00,47.00,'Low Average',0,'2026-10-16 11:56:44','2026-10-16 11:56:44'),(642,88,15,170,4,5,30.00,31.00,'3',3.00,61.00,'High',0,'2026-10-16 11:56:44','2026-10-16 11:56:44'),(643,89,15,170,4,5,28.00,25.00,'5',5.00,53.00,'Average',0,'2026-10-16 11:56:44','2026-10-16 11:56:44'),(644,90,15,170,4,5,33.00,30.00,'3',3.00,63.00,'High',0,'2026-10-16 11:56:44','2026-10-16 11:56:44'),(645,91,15,170,4,5,25.00,26.00,'5',5.00,51.00,'Average',0,'2026-10-16 11:56:44','2026-10-16 11:56:44'),(646,92,15,170,4,5,35.00,23.00,'4',4.00,58.00,'High Average',0,'2026-10-16 11:56:44','2026-10-16 11:56:44'),(647,93,15,170,4,5,40.00,42.00,'1',1.00,82.00,'Highest',0,'2026-10-16 11:56:44','2026-10-16 11:56:44'),(648,85,15,173,4,5,32.00,38.00,'2',2.00,70.00,'Higher',0,'2026-10-16 11:56:44','2026-10-16 11:56:44'),(649,86,15,173,4,5,31.00,32.00,'3',3.00,63.00,'High',0,'2026-10-16 11:56:44','2026-10-16 11:56:44'),(650,87,15,173,4,5,23.00,27.00,'5',5.00,50.00,'Average',0,'2026-10-16 11:56:44','2026-10-16 11:56:44'),(651,88,15,173,4,5,29.00,30.00,'4',4.00,59.00,'High Average',0,'2026-10-16 11:56:44','2026-10-16 11:56:44'),(652,89,15,173,4,5,31.00,26.00,'4',4.00,57.00,'High Average',0,'2026-10-16 11:56:45','2026-10-16 11:56:45'),(653,90,15,173,4,5,33.00,31.00,'3',3.00,64.00,'High',0,'2026-10-16 11:56:45','2026-10-16 11:56:45'),(654,91,15,173,4,5,27.00,29.00,'4',4.00,56.00,'High Average',0,'2026-10-16 11:56:45','2026-10-16 11:56:45'),(655,92,15,173,4,5,32.00,27.00,'4',4.00,59.00,'High Average',0,'2026-10-16 11:56:45','2026-10-16 11:56:45'),(656,93,15,173,4,5,46.00,49.00,'1',1.00,95.00,'Highest',0,'2026-10-16 11:56:45','2026-10-16 11:56:45'),(657,85,15,176,4,5,27.00,26.00,'5',5.00,53.00,'Average',0,'2026-10-16 11:56:45','2026-10-16 11:56:45'),(658,86,15,176,4,5,23.00,29.00,'5',5.00,52.00,'Average',0,'2026-10-16 11:56:45','2026-10-16 11:56:45'),(659,87,15,176,4,5,23.00,15.00,'8',8.00,38.00,'Lower',0,'2026-10-16 11:56:45','2026-10-16 11:56:45'),(660,88,15,176,4,5,25.00,25.00,'5',5.00,50.00,'Average',0,'2026-10-16 11:56:45','2026-10-16 11:56:45'),(661,89,15,176,4,5,32.00,25.00,'4',4.00,57.00,'High Average',0,'2026-10-16 11:56:45','2026-10-16 11:56:45'),(662,90,15,176,4,5,29.00,34.00,'3',3.00,63.00,'High',0,'2026-10-16 11:56:45','2026-10-16 11:56:45'),(663,91,15,176,4,5,36.00,20.00,'4',4.00,56.00,'High Average',0,'2026-10-16 11:56:45','2026-10-16 11:56:45'),(664,92,15,176,4,5,25.00,22.00,'6',6.00,47.00,'Low Average',0,'2026-10-16 11:56:45','2026-10-16 11:56:45'),(665,93,15,176,4,5,46.00,34.00,'1',1.00,80.00,'Highest',0,'2026-10-16 11:56:45','2026-10-16 11:56:45'),(666,94,16,108,4,5,48.00,41.00,'1',1.00,89.00,'Highest',0,'2026-10-16 11:56:45','2026-10-16 11:56:45'),(667,95,16,108,4,5,26.00,31.00,'4',4.00,57.00,'High Average',0,'2026-10-16 11:56:45','2026-10-16 11:56:45'),(668,96,16,108,4,5,34.00,36.00,'2',2.00,70.00,'Higher',0,'2026-10-16 11:56:45','2026-10-16 11:56:45'),(669,97,16,108,4,5,24.00,31.00,'4',4.00,55.00,'High Average',0,'2026-10-16 11:56:45','2026-10-16 11:56:45'),(670,98,16,108,4,5,32.00,30.00,'3',3.00,62.00,'High',0,'2026-10-16 11:56:45','2026-10-16 11:56:45'),(671,99,16,108,4,5,50.00,50.00,'1',1.00,100.00,'Highest',0,'2026-10-16 11:56:45','2026-10-16 11:56:45'),(672,100,16,108,4,5,22.00,20.00,'7',7.00,42.00,'Low',0,'2026-10-16 11:56:45','2026-10-16 11:56:45'),(673,101,16,108,4,5,45.00,41.00,'1',1.00,86.00,'Highest',0,'2026-10-16 11:56:45','2026-10-16 11:56:45'),(674,102,16,108,4,5,40.00,32.00,'2',2.00,72.00,'Higher',0,'2026-10-16 11:56:45','2026-10-16 11:56:45'),(675,94,16,117,4,5,43.00,36.00,'2',2.00,79.00,'Higher',0,'2026-10-16 11:56:45','2026-10-16 11:56:45'),(676,95,16,117,4,5,19.00,13.00,'9',9.00,32.00,'Lowest',0,'2026-10-16 11:56:45','2026-10-16 11:56:45'),(677,96,16,117,4,5,30.00,19.00,'6',6.00,49.00,'Low Average',0,'2026-10-16 11:56:45','2026-10-16 11:56:45'),(678,97,16,117,4,5,28.00,16.00,'7',7.00,44.00,'Low',0,'2026-10-16 11:56:45','2026-10-16 11:56:45'),(679,98,16,117,4,5,40.00,40.00,'1',1.00,80.00,'Highest',0,'2026-10-16 11:56:45','2026-10-16 11:56:45'),(680,99,16,117,4,5,49.00,43.00,'1',1.00,92.00,'Highest',0,'2026-10-16 11:56:45','2026-10-16 11:56:45'),(681,100,16,117,4,5,30.00,16.00,'6',6.00,46.00,'Low Average',0,'2026-10-16 11:56:45','2026-10-16 11:56:45'),(682,101,16,117,4,5,41.00,32.00,'2',2.00,73.00,'Higher',0,'2026-10-16 11:56:45','2026-10-16 11:56:45'),(683,102,16,117,4,5,46.00,44.00,'1',1.00,90.00,'Highest',0,'2026-10-16 11:56:45','2026-10-16 11:56:45'),(684,94,16,126,4,5,41.00,49.00,'1',1.00,90.00,'Highest',0,'2026-10-16 11:56:45','2026-10-16 11:56:45'),(685,95,16,126,4,5,26.00,18.00,'7',7.00,44.00,'Low',0,'2026-10-16 11:56:45','2026-10-16 11:56:45'),(686,96,16,126,4,5,32.00,27.00,'4',4.00,59.00,'High Average',0,'2026-10-16 11:56:45','2026-10-16 11:56:45'),(687,97,16,126,4,5,17.00,32.00,'6',6.00,49.00,'Low Average',0,'2026-10-16 11:56:45','2026-10-16 11:56:45'),(688,98,16,126,4,5,38.00,38.00,'2',2.00,76.00,'Higher',0,'2026-10-16 11:56:45','2026-10-16 11:56:45'),(689,99,16,126,4,5,50.00,50.00,'1',1.00,100.00,'Highest',0,'2026-10-16 11:56:45','2026-10-16 11:56:45'),(690,100,16,126,4,5,27.00,19.00,'6',6.00,46.00,'Low Average',0,'2026-10-16 11:56:45','2026-10-16 11:56:45'),(691,101,16,126,4,5,43.00,50.00,'1',1.00,93.00,'Highest',0,'2026-10-16 11:56:45','2026-10-16 11:56:45'),(692,102,16,126,4,5,38.00,32.00,'2',2.00,70.00,'Higher',0,'2026-10-16 11:56:45','2026-10-16 11:56:45'),(693,94,16,135,4,5,48.00,44.00,'1',1.00,92.00,'Highest',0,'2026-10-16 11:56:45','2026-10-16 11:56:45'),(694,95,16,135,4,5,18.00,27.00,'6',6.00,45.00,'Low Average',0,'2026-10-16 11:56:45','2026-10-16 11:56:45'),(695,96,16,135,4,5,25.00,25.00,'5',5.00,50.00,'Average',0,'2026-10-16 11:56:45','2026-10-16 11:56:45'),(696,97,16,135,4,5,27.00,20.00,'6',6.00,47.00,'Low Average',0,'2026-10-16 11:56:45','2026-10-16 11:56:45'),(697,98,16,135,4,5,29.00,41.00,'2',2.00,70.00,'Higher',0,'2026-10-16 11:56:45','2026-10-16 11:56:45'),(698,99,16,135,4,5,50.00,43.00,'1',1.00,93.00,'Highest',0,'2026-10-16 11:56:45','2026-10-16 11:56:45'),(699,100,16,135,4,5,22.00,21.00,'7',7.00,43.00,'Low',0,'2026-10-16 11:56:45','2026-10-16 11:56:45'),(700,101,16,135,4,5,43.00,32.00,'2',2.00,75.00,'Higher',0,'2026-10-16 11:56:45','2026-10-16 11:56:45'),(701,102,16,135,4,5,38.00,50.00,'1',1.00,88.00,'Highest',0,'2026-10-16 11:56:45','2026-10-16 11:56:45'),(702,94,16,144,4,5,50.00,50.00,'1',1.00,100.00,'Highest',0,'2026-10-16 11:56:45','2026-10-16 11:56:45'),(703,95,16,144,4,5,16.00,19.00,'8',8.00,35.00,'Lower',0,'2026-10-16 11:56:45','2026-10-16 11:56:45'),(704,96,16,144,4,5,25.00,23.00,'6',6.00,48.00,'Low Average',0,'2026-10-16 11:56:45','2026-10-16 11:56:45'),(705,97,16,144,4,5,19.00,12.00,'9',9.00,31.00,'Lowest',0,'2026-10-16 11:56:45','2026-10-16 11:56:45'),(706,98,16,144,4,5,39.00,32.00,'2',2.00,71.00,'Higher',0,'2026-10-16 11:56:45','2026-10-16 11:56:45'),(707,99,16,144,4,5,45.00,50.00,'1',1.00,95.00,'Highest',0,'2026-10-16 11:56:45','2026-10-16 11:56:45'),(708,100,16,144,4,5,22.00,18.00,'7',7.00,40.00,'Low',0,'2026-10-16 11:56:45','2026-10-16 11:56:45'),(709,101,16,144,4,5,39.00,50.00,'1',1.00,89.00,'Highest',0,'2026-10-16 11:56:45','2026-10-16 11:56:45'),(710,102,16,144,4,5,40.00,35.00,'2',2.00,75.00,'Higher',0,'2026-10-16 11:56:45','2026-10-16 11:56:45'),(711,94,16,159,4,5,41.00,50.00,'1',1.00,91.00,'Highest',0,'2026-10-16 11:56:45','2026-10-16 11:56:45'),(712,95,16,159,4,5,28.00,15.00,'7',7.00,43.00,'Low',0,'2026-10-16 11:56:45','2026-10-16 11:56:45'),(713,96,16,159,4,5,35.00,23.00,'4',4.00,58.00,'High Average',0,'2026-10-16 11:56:45','2026-10-16 11:56:45'),(714,97,16,159,4,5,21.00,20.00,'7',7.00,41.00,'Low',0,'2026-10-16 11:56:45','2026-10-16 11:56:45'),(715,98,16,159,4,5,35.00,38.00,'2',2.00,73.00,'Higher',0,'2026-10-16 11:56:45','2026-10-16 11:56:45'),(716,99,16,159,4,5,50.00,46.00,'1',1.00,96.00,'Highest',0,'2026-10-16 11:56:45','2026-10-16 11:56:45'),(717,100,16,159,4,5,32.00,23.00,'4',4.00,55.00,'High Average',0,'2026-10-16 11:56:45','2026-10-16 11:56:45'),(718,101,16,159,4,5,37.00,41.00,'2',2.00,78.00,'Higher',0,'2026-10-16 11:56:45','2026-10-16 11:56:45'),(719,102,16,159,4,5,37.00,36.00,'2',2.00,73.00,'Higher',0,'2026-10-16 11:56:45','2026-10-16 11:56:45'),(720,94,16,165,4,5,50.00,43.00,'1',1.00,93.00,'Highest',0,'2026-10-16 11:56:45','2026-10-16 11:56:45'),(721,95,16,165,4,5,22.00,13.00,'8',8.00,35.00,'Lower',0,'2026-10-16 11:56:45','2026-10-16 11:56:45'),(722,96,16,165,4,5,35.00,20.00,'4',4.00,55.00,'High Average',0,'2026-10-16 11:56:45','2026-10-16 11:56:45'),(723,97,16,165,4,5,19.00,17.00,'8',8.00,36.00,'Lower',0,'2026-10-16 11:56:45','2026-10-16 11:56:45'),(724,98,16,165,4,5,39.00,35.00,'2',2.00,74.00,'Higher',0,'2026-10-16 11:56:45','2026-10-16 11:56:45'),(725,99,16,165,4,5,47.00,40.00,'1',1.00,87.00,'Highest',0,'2026-10-16 11:56:45','2026-10-16 11:56:45'),(726,100,16,165,4,5,32.00,26.00,'4',4.00,58.00,'High Average',0,'2026-10-16 11:56:45','2026-10-16 11:56:45'),(727,101,16,165,4,5,41.00,41.00,'1',1.00,82.00,'Highest',0,'2026-10-16 11:56:45','2026-10-16 11:56:45'),(728,102,16,165,4,5,41.00,33.00,'2',2.00,74.00,'Higher',0,'2026-10-16 11:56:45','2026-10-16 11:56:45'),(729,94,16,168,4,5,49.00,49.00,'1',1.00,98.00,'Highest',0,'2026-10-16 11:56:45','2026-10-16 11:56:45'),(730,95,16,168,4,5,21.00,16.00,'8',8.00,37.00,'Lower',0,'2026-10-16 11:56:45','2026-10-16 11:56:45'),(731,96,16,168,4,5,26.00,34.00,'3',3.00,60.00,'High',0,'2026-10-16 11:56:45','2026-10-16 11:56:45'),(732,97,16,168,4,5,27.00,21.00,'6',6.00,48.00,'Low Average',0,'2026-10-16 11:56:45','2026-10-16 11:56:45'),(733,98,16,168,4,5,36.00,26.00,'3',3.00,62.00,'High',0,'2026-10-16 11:56:45','2026-10-16 11:56:45'),(734,99,16,168,4,5,50.00,50.00,'1',1.00,100.00,'Highest',0,'2026-10-16 11:56:45','2026-10-16 11:56:45'),(735,100,16,168,4,5,23.00,18.00,'7',7.00,41.00,'Low',0,'2026-10-16 11:56:45','2026-10-16 11:56:45'),(736,101,16,168,4,5,38.00,38.00,'2',2.00,76.00,'Higher',0,'2026-10-16 11:56:45','2026-10-16 11:56:45'),(737,102,16,168,4,5,48.00,45.00,'1',1.00,93.00,'Highest',0,'2026-10-16 11:56:45','2026-10-16 11:56:45'),(738,94,16,171,4,5,44.00,36.00,'1',1.00,80.00,'Highest',0,'2026-10-16 11:56:45','2026-10-16 11:56:45'),(739,95,16,171,4,5,23.00,26.00,'6',6.00,49.00,'Low Average',0,'2026-10-16 11:56:45','2026-10-16 11:56:45'),(740,96,16,171,4,5,32.00,38.00,'2',2.00,70.00,'Higher',0,'2026-10-16 11:56:45','2026-10-16 11:56:45'),(741,97,16,171,4,5,18.00,17.00,'8',8.00,35.00,'Lower',0,'2026-10-16 11:56:45','2026-10-16 11:56:45'),(742,98,16,171,4,5,38.00,31.00,'3',3.00,69.00,'High',0,'2026-10-16 11:56:45','2026-10-16 11:56:45'),(743,99,16,171,4,5,50.00,45.00,'1',1.00,95.00,'Highest',0,'2026-10-16 11:56:45','2026-10-16 11:56:45'),(744,100,16,171,4,5,32.00,21.00,'5',5.00,53.00,'Average',0,'2026-10-16 11:56:45','2026-10-16 11:56:45'),(745,101,16,171,4,5,48.00,41.00,'1',1.00,89.00,'Highest',0,'2026-10-16 11:56:45','2026-10-16 11:56:45'),(746,102,16,171,4,5,37.00,42.00,'2',2.00,79.00,'Higher',0,'2026-10-16 11:56:45','2026-10-16 11:56:45'),(747,94,16,174,4,5,46.00,45.00,'1',1.00,91.00,'Highest',0,'2026-10-16 11:56:45','2026-10-16 11:56:45'),(748,95,16,174,4,5,16.00,23.00,'8',8.00,39.00,'Lower',0,'2026-10-16 11:56:45','2026-10-16 11:56:45'),(749,96,16,174,4,5,27.00,30.00,'4',4.00,57.00,'High Average',0,'2026-10-16 11:56:45','2026-10-16 11:56:45'),(750,97,16,174,4,5,28.00,22.00,'5',5.00,50.00,'Average',0,'2026-10-16 11:56:45','2026-10-16 11:56:45'),(751,98,16,174,4,5,35.00,39.00,'2',2.00,74.00,'Higher',0,'2026-10-16 11:56:45','2026-10-16 11:56:45'),(752,99,16,174,4,5,44.00,50.00,'1',1.00,94.00,'Highest',0,'2026-10-16 11:56:45','2026-10-16 11:56:45'),(753,100,16,174,4,5,21.00,18.00,'8',8.00,39.00,'Lower',0,'2026-10-16 11:56:45','2026-10-16 11:56:45'),(754,101,16,174,4,5,41.00,39.00,'1',1.00,80.00,'Highest',0,'2026-10-16 11:56:45','2026-10-16 11:56:45'),(755,102,16,174,4,5,43.00,45.00,'1',1.00,88.00,'Highest',0,'2026-10-16 11:56:45','2026-10-16 11:56:45'),(756,94,16,177,4,5,42.00,50.00,'1',1.00,92.00,'Highest',0,'2026-10-16 11:56:45','2026-10-16 11:56:45'),(757,95,16,177,4,5,16.00,22.00,'8',8.00,38.00,'Lower',0,'2026-10-16 11:56:45','2026-10-16 11:56:45'),(758,96,16,177,4,5,34.00,31.00,'3',3.00,65.00,'High',0,'2026-10-16 11:56:45','2026-10-16 11:56:45'),(759,97,16,177,4,5,26.00,22.00,'6',6.00,48.00,'Low Average',0,'2026-10-16 11:56:46','2026-10-16 11:56:46'),(760,98,16,177,4,5,29.00,38.00,'3',3.00,67.00,'High',0,'2026-10-16 11:56:46','2026-10-16 11:56:46'),(761,99,16,177,4,5,50.00,45.00,'1',1.00,95.00,'Highest',0,'2026-10-16 11:56:46','2026-10-16 11:56:46'),(762,100,16,177,4,5,26.00,19.00,'6',6.00,45.00,'Low Average',0,'2026-10-16 11:56:46','2026-10-16 11:56:46'),(763,101,16,177,4,5,41.00,35.00,'2',2.00,76.00,'Higher',0,'2026-10-16 11:56:46','2026-10-16 11:56:46'),(764,102,16,177,4,5,37.00,41.00,'2',2.00,78.00,'Higher',0,'2026-10-16 11:56:46','2026-10-16 11:56:46'),(765,46,10,120,4,5,44.00,34.00,'P',2.00,78.00,'Proficient',0,'2026-10-16 15:39:28','2026-10-16 15:39:28');
/*!40000 ALTER TABLE `results` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `role_has_permissions`
--

DROP TABLE IF EXISTS `role_has_permissions`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `role_has_permissions` (
  `permission_id` bigint(20) unsigned NOT NULL,
  `role_id` bigint(20) unsigned NOT NULL,
  PRIMARY KEY (`permission_id`,`role_id`),
  KEY `role_has_permissions_role_id_foreign` (`role_id`),
  CONSTRAINT `role_has_permissions_permission_id_foreign` FOREIGN KEY (`permission_id`) REFERENCES `permissions` (`id`) ON DELETE CASCADE,
  CONSTRAINT `role_has_permissions_role_id_foreign` FOREIGN KEY (`role_id`) REFERENCES `roles` (`id`) ON DELETE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `role_has_permissions`
--

LOCK TABLES `role_has_permissions` WRITE;
/*!40000 ALTER TABLE `role_has_permissions` DISABLE KEYS */;
INSERT INTO `role_has_permissions` VALUES (1,1),(2,1),(2,2),(2,3),(4,1),(5,1),(5,4),(6,1),(6,4),(7,1),(7,3),(7,4),(7,5),(8,1),(8,2),(10,1),(10,2),(10,3),(11,1),(12,1),(13,1),(14,1),(15,1),(16,1),(18,1),(18,4),(19,1),(19,4),(20,1),(20,4),(20,5),(23,1),(23,4),(23,5),(24,1),(24,4),(24,5),(25,1),(25,4),(25,5),(26,1),(26,3),(26,4),(26,5);
/*!40000 ALTER TABLE `role_has_permissions` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `roles`
--

DROP TABLE IF EXISTS `roles`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `roles` (
  `id` bigint(20) unsigned NOT NULL AUTO_INCREMENT,
  `name` varchar(255) NOT NULL,
  `guard_name` varchar(255) NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `roles_name_guard_name_unique` (`name`,`guard_name`)
) ENGINE=InnoDB AUTO_INCREMENT=6 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `roles`
--

LOCK TABLES `roles` WRITE;
/*!40000 ALTER TABLE `roles` DISABLE KEYS */;
INSERT INTO `roles` VALUES (1,'Super Admin','web','2026-08-16 04:21:02','2026-08-16 04:21:02'),(2,'Accountant','web','2026-08-16 04:21:03','2026-08-16 04:21:03'),(3,'Head Teacher','web','2026-08-16 04:21:03','2026-08-16 04:21:03'),(4,'Exams Officer','web','2026-08-16 04:21:03','2026-08-16 04:21:03'),(5,'Teacher','web','2026-08-16 04:21:03','2026-08-16 04:21:03');
/*!40000 ALTER TABLE `roles` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `semesters`
--

DROP TABLE IF EXISTS `semesters`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `semesters` (
  `id` bigint(20) unsigned NOT NULL AUTO_INCREMENT,
  `academic_year_id` bigint(20) unsigned NOT NULL,
  `name` varchar(255) NOT NULL,
  `semester_number` int(11) NOT NULL,
  `start_date` date NOT NULL,
  `end_date` date NOT NULL,
  `vacation_date` date DEFAULT NULL,
  `next_term_begins` date DEFAULT NULL,
  `attendance_days` smallint(5) unsigned DEFAULT NULL,
  `is_current` tinyint(1) NOT NULL DEFAULT 0,
  `required_payment_percentage` decimal(5,2) DEFAULT NULL,
  `registration_open` tinyint(1) NOT NULL DEFAULT 0,
  `registration_start_date` date DEFAULT NULL,
  `registration_end_date` date DEFAULT NULL,
  `biometric_window_open` tinyint(1) NOT NULL DEFAULT 0,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`),
  KEY `semesters_academic_year_id_foreign` (`academic_year_id`),
  CONSTRAINT `semesters_academic_year_id_foreign` FOREIGN KEY (`academic_year_id`) REFERENCES `academic_years` (`id`) ON DELETE CASCADE
) ENGINE=InnoDB AUTO_INCREMENT=7 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `semesters`
--

LOCK TABLES `semesters` WRITE;
/*!40000 ALTER TABLE `semesters` DISABLE KEYS */;
INSERT INTO `semesters` VALUES (1,1,'First Term',1,'2024-11-01','2025-05-30',NULL,NULL,NULL,0,NULL,0,NULL,NULL,0,'2026-08-16 04:21:03','2026-10-16 11:56:33'),(2,1,'Second Term',2,'2025-06-01','2025-10-30',NULL,NULL,NULL,0,NULL,0,NULL,NULL,0,'2026-08-16 04:21:03','2026-10-16 11:56:33'),(3,1,'Third Term',3,'2023-09-01','2024-07-31',NULL,NULL,NULL,0,NULL,0,NULL,NULL,0,'2026-09-24 08:11:31','2026-10-16 11:56:33'),(4,5,'First Term',1,'2026-09-08','2026-12-18','2026-12-18','2027-01-12',68,1,NULL,0,NULL,NULL,0,'2026-10-16 11:56:33','2026-10-16 11:56:33'),(5,5,'Second Term',2,'2027-01-12','2027-04-09','2027-04-09','2027-05-04',68,0,NULL,0,NULL,NULL,0,'2026-10-16 11:56:33','2026-10-16 11:56:33'),(6,5,'Third Term',3,'2027-05-04','2027-07-30','2027-07-30','2027-09-07',68,0,NULL,0,NULL,NULL,0,'2026-10-16 11:56:33','2026-10-16 11:56:33');
/*!40000 ALTER TABLE `semesters` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `sessions`
--

DROP TABLE IF EXISTS `sessions`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `sessions` (
  `id` varchar(255) NOT NULL,
  `user_id` bigint(20) unsigned DEFAULT NULL,
  `ip_address` varchar(45) DEFAULT NULL,
  `user_agent` text DEFAULT NULL,
  `payload` longtext NOT NULL,
  `last_activity` int(11) NOT NULL,
  PRIMARY KEY (`id`),
  KEY `sessions_user_id_index` (`user_id`),
  KEY `sessions_last_activity_index` (`last_activity`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `sessions`
--

LOCK TABLES `sessions` WRITE;
/*!40000 ALTER TABLE `sessions` DISABLE KEYS */;
INSERT INTO `sessions` VALUES ('486RvU2XdOu4cMgCXZjaW7GAu9b1UeFdbv38NM7e',NULL,'192.168.0.182','Mozilla/5.0 (Linux; Android 13.0; SE2) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/79.0.3945.116 Safari/537.36','YTozOntzOjY6Il90b2tlbiI7czo0MDoieE1xa0diQlpIYkZaQlQ3d2N0Sm8zYjdsVDBxRTJIS1F5c0taRVlyQiI7czo5OiJfcHJldmlvdXMiO2E6MTp7czozOiJ1cmwiO3M6NDQ6Imh0dHA6Ly8xOTIuMTY4LjAuMTI5L2poc19wb3J0YWwvcHVibGljL2xvZ2luIjt9czo2OiJfZmxhc2giO2E6Mjp7czozOiJvbGQiO2E6MDp7fXM6MzoibmV3IjthOjA6e319fQ==',1792165919),('4eJGzT7uAKmZnz8Xoaj5zzOACqmmHEznyuKKY8UO',16,'192.168.0.185','Mozilla/5.0 (iPhone; CPU iPhone OS 18_7 like Mac OS X) AppleWebKit/605.1.15 (KHTML, like Gecko) Version/27.0.1 Mobile/15E148 Safari/604.1','YTo2OntzOjY6Il90b2tlbiI7czo0MDoiMk5IaGREaHN2NGF3SGd4NWZMWXdaMGs0T0tnZlVqQUdtZlZ3RVd3ZSI7czo2OiJfZmxhc2giO2E6Mjp7czozOiJvbGQiO2E6MDp7fXM6MzoibmV3IjthOjA6e319czo5OiJfcHJldmlvdXMiO2E6MTp7czozOiJ1cmwiO3M6NDg6Imh0dHA6Ly8xOTIuMTY4LjAuMTI5L2poc19wb3J0YWwvcHVibGljL2Rhc2hib2FyZCI7fXM6MzoidXJsIjthOjA6e31zOjUwOiJsb2dpbl93ZWJfNTliYTM2YWRkYzJiMmY5NDAxNTgwZjAxNGM3ZjU4ZWE0ZTMwOTg5ZCI7aToxNjtzOjEzOiJsYXN0X2FjdGl2aXR5IjtpOjE3OTIxNjM4NTE7fQ==',1792163987),('54MfEIreNepkF309ZfXwFbMKLrKUVY8mUjSSjMAg',NULL,'192.168.0.226','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/154.0.0.0 Safari/537.36','YTozOntzOjY6Il90b2tlbiI7czo0MDoiczlpZjd2d0RvQ1JsUnJyZXJNZnNJQTFlVkZvZ25pSzVqeHo2OWtxMyI7czo2OiJfZmxhc2giO2E6Mjp7czozOiJvbGQiO2E6MDp7fXM6MzoibmV3IjthOjA6e319czo5OiJfcHJldmlvdXMiO2E6MTp7czozOiJ1cmwiO3M6Mzg6Imh0dHA6Ly8xOTIuMTY4LjAuMTI5L2poc19wb3J0YWwvcHVibGljIjt9fQ==',1792165524),('5faSBNsUeCdwRRdBwDPHgR9zQrqIKamkOYonBcPT',1,'192.168.0.220','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/155.0.0.0 Safari/537.36','YTo1OntzOjY6Il90b2tlbiI7czo0MDoiSUlVVEt0Y2xVV0x2bjBCWG5uRG9qNkZOR1lLUmFqVU5hR0pEclR5MSI7czo5OiJfcHJldmlvdXMiO2E6MTp7czozOiJ1cmwiO3M6NTA6Imh0dHA6Ly8xOTIuMTY4LjAuMTI5L2poc19wb3J0YWwvcHVibGljL3RlYWNoZXJzLzE3Ijt9czo2OiJfZmxhc2giO2E6Mjp7czozOiJvbGQiO2E6MDp7fXM6MzoibmV3IjthOjA6e319czo1MDoibG9naW5fd2ViXzU5YmEzNmFkZGMyYjJmOTQwMTU4MGYwMTRjN2Y1OGVhNGUzMDk4OWQiO2k6MTtzOjEzOiJsYXN0X2FjdGl2aXR5IjtpOjE3OTIxNjI3MTQ7fQ==',1792164959),('7l5yNtn7Xednf1CVZBTMRInjBMveLgXZvbjq6QpK',1,'127.0.0.1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/155.0.0.0 Safari/537.36','YTo2OntzOjY6Il90b2tlbiI7czo0MDoiVFJUTFZVYWo4WFBPcDBpS2ZTZFVZdkpmdGxiaWRWMWlXUENyb212cyI7czozOiJ1cmwiO2E6MDp7fXM6OToiX3ByZXZpb3VzIjthOjE6e3M6MzoidXJsIjtzOjMxOiJodHRwOi8vMTI3LjAuMC4xOjgwMDAvZGFzaGJvYXJkIjt9czo2OiJfZmxhc2giO2E6Mjp7czozOiJvbGQiO2E6MDp7fXM6MzoibmV3IjthOjA6e319czo1MDoibG9naW5fd2ViXzU5YmEzNmFkZGMyYjJmOTQwMTU4MGYwMTRjN2Y1OGVhNGUzMDk4OWQiO2k6MTtzOjEzOiJsYXN0X2FjdGl2aXR5IjtpOjE3OTIyMDM2MzU7fQ==',1792203637),('8jYi2ilikiOybP8l5l2yYMP3kdOeoiBbhvjJE0Tw',NULL,'192.168.0.220','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/155.0.0.0 Safari/537.36 Edg/155.0.0.0','YTo0OntzOjY6Il90b2tlbiI7czo0MDoiZWpjYVVMa2RReWtnM3NnZFFGNno2TkhVeVpjdU5yMkQwTUhFZW45ZiI7czozOiJ1cmwiO2E6MTp7czo4OiJpbnRlbmRlZCI7czo1MDoiaHR0cDovLzE5Mi4xNjguMC4xMjkvamhzX3BvcnRhbC9wdWJsaWMvdGVhY2hlcnMvMTciO31zOjk6Il9wcmV2aW91cyI7YToxOntzOjM6InVybCI7czo0NDoiaHR0cDovLzE5Mi4xNjguMC4xMjkvamhzX3BvcnRhbC9wdWJsaWMvbG9naW4iO31zOjY6Il9mbGFzaCI7YToyOntzOjM6Im9sZCI7YTowOnt9czozOiJuZXciO2E6MDp7fX19',1792164533),('bmfJ0puXlMWdXdqv6Vo3iMxpoKH9cfJHVnlWOPKk',21,'192.168.0.186','Mozilla/5.0 (Linux; U; Android 16; SM-A556E Build/BP4A.251205.006; wv) AppleWebKit/537.36 (KHTML, like Gecko) Version/4.0 Chrome/155.0.8059.43 Mobile Safari/537.36 OPR/99.6.2254.2363','YTo1OntzOjY6Il90b2tlbiI7czo0MDoiSlVFbWVBUld4RjhQc2Nxa3NPeXI5RmI5Z2lranVROGJrb3p5REJVSiI7czo5OiJfcHJldmlvdXMiO2E6MTp7czozOiJ1cmwiO3M6NTE6Imh0dHA6Ly8xOTIuMTY4LjAuMTI5L2poc19wb3J0YWwvcHVibGljL215LXRpbWV0YWJsZSI7fXM6NjoiX2ZsYXNoIjthOjI6e3M6Mzoib2xkIjthOjA6e31zOjM6Im5ldyI7YTowOnt9fXM6NTA6ImxvZ2luX3dlYl81OWJhMzZhZGRjMmIyZjk0MDE1ODBmMDE0YzdmNThlYTRlMzA5ODlkIjtpOjIxO3M6MTM6Imxhc3RfYWN0aXZpdHkiO2k6MTc5MjE2MzYxMjt9',1792163784),('eWDysLdP6w9JT0a3OsQDWlMUAwrJw1cTNqOWGg0N',15,'192.168.0.168','Mozilla/5.0 (Linux; Android 10; K) AppleWebKit/537.36 (KHTML, like Gecko) SamsungBrowser/29.0 Chrome/136.0.0.0 Mobile Safari/537.36','YTo1OntzOjY6Il90b2tlbiI7czo0MDoiMWVVZWJ5bWpOYjFMSUxtOE04alFlZzZidVhWR2pVTndXRDhCYkI0dSI7czo5OiJfcHJldmlvdXMiO2E6MTp7czozOiJ1cmwiO3M6NTc6Imh0dHA6Ly8xOTIuMTY4LjAuMTI5L2poc19wb3J0YWwvcHVibGljL2NsYXNzLWxpc3RzLzgvZmlsZSI7fXM6NjoiX2ZsYXNoIjthOjI6e3M6Mzoib2xkIjthOjA6e31zOjM6Im5ldyI7YTowOnt9fXM6NTA6ImxvZ2luX3dlYl81OWJhMzZhZGRjMmIyZjk0MDE1ODBmMDE0YzdmNThlYTRlMzA5ODlkIjtpOjE1O3M6MTM6Imxhc3RfYWN0aXZpdHkiO2k6MTc5MjE2MzMzMDt9',1792165066),('khZsXDvntaAVKM0wAq067zL9JGLKYEYnmW4adRgi',17,'192.168.0.172','Mozilla/5.0 (Linux; Android 10; K) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/151.0.0.0 Mobile Safari/537.36','YTo1OntzOjY6Il90b2tlbiI7czo0MDoiYXg0ckU2RE1oTXNDcHp1Uks5eFhvNkxBQ3NtSUZuMmNEOENoUkpWeiI7czo5OiJfcHJldmlvdXMiO2E6MTp7czozOiJ1cmwiO3M6NzI6Imh0dHA6Ly8xOTIuMTY4LjAuMTI5L2poc19wb3J0YWwvcHVibGljL3Njb3Jlcy85L2Jyb2Fkc2hlZXQ/c2VtZXN0ZXJfaWQ9NCI7fXM6NjoiX2ZsYXNoIjthOjI6e3M6Mzoib2xkIjthOjA6e31zOjM6Im5ldyI7YTowOnt9fXM6NTA6ImxvZ2luX3dlYl81OWJhMzZhZGRjMmIyZjk0MDE1ODBmMDE0YzdmNThlYTRlMzA5ODlkIjtpOjE3O3M6MTM6Imxhc3RfYWN0aXZpdHkiO2k6MTc5MjE2NDQzMTt9',1792165517),('kwggBLcp2fO7nu8x0msSxaj7oRb4h0xPekywcRKT',19,'192.168.0.31','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/155.0.0.0 Safari/537.36 Edg/155.0.0.0','YTo1OntzOjY6Il90b2tlbiI7czo0MDoiZFRPMGJRM0hiRzZjamk1MjhkVEl1WDJzNGFJSG5qVlViajhldEhRbyI7czo5OiJfcHJldmlvdXMiO2E6MTp7czozOiJ1cmwiO3M6NDg6Imh0dHA6Ly8xOTIuMTY4LjAuMTI5L2poc19wb3J0YWwvcHVibGljL2Rhc2hib2FyZCI7fXM6NjoiX2ZsYXNoIjthOjI6e3M6Mzoib2xkIjthOjA6e31zOjM6Im5ldyI7YTowOnt9fXM6NTA6ImxvZ2luX3dlYl81OWJhMzZhZGRjMmIyZjk0MDE1ODBmMDE0YzdmNThlYTRlMzA5ODlkIjtpOjE5O3M6MTM6Imxhc3RfYWN0aXZpdHkiO2k6MTc5MjE2MzU4Mzt9',1792163837),('lqIFUF2z62xeLT4bLENofGsYdqpIC4AtHyL2lKF4',NULL,'192.168.0.56','Mozilla/5.0 (Linux; Android 10; K) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/145.0.0.0 Mobile Safari/537.36','YTozOntzOjY6Il90b2tlbiI7czo0MDoiT2ZSdm1sYWRmNmppcWtPZ1JZUDdNY0VUTW5TdkdISzB2NGJFZVcyQSI7czo5OiJfcHJldmlvdXMiO2E6MTp7czozOiJ1cmwiO3M6NDQ6Imh0dHA6Ly8xOTIuMTY4LjAuMTI5L2poc19wb3J0YWwvcHVibGljL2xvZ2luIjt9czo2OiJfZmxhc2giO2E6Mjp7czozOiJvbGQiO2E6MDp7fXM6MzoibmV3IjthOjA6e319fQ==',1792165514),('lqxBK0CcrxBMVp64YKBmz4eaP74a1AcKuG69Fbrp',1,'127.0.0.1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/155.0.0.0 Safari/537.36','YTo1OntzOjY6Il90b2tlbiI7czo0MDoidjlVU2tFYlNlQUpibU1wUGtmVmZtQWRjbXd1NXhYMjU4TU1KNjJ3YSI7czo2OiJfZmxhc2giO2E6Mjp7czozOiJvbGQiO2E6MDp7fXM6MzoibmV3IjthOjA6e319czo5OiJfcHJldmlvdXMiO2E6MTp7czozOiJ1cmwiO3M6Njg6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC90ZWFjaGVycz9kZXBhcnRtZW50X2lkPSZzZWFyY2g9cmViJnN1YmplY3RfaWQ9Ijt9czo1MDoibG9naW5fd2ViXzU5YmEzNmFkZGMyYjJmOTQwMTU4MGYwMTRjN2Y1OGVhNGUzMDk4OWQiO2k6MTtzOjEzOiJsYXN0X2FjdGl2aXR5IjtpOjE3OTIxNjIwNTA7fQ==',1792165653),('ma5Ps2uzTb6gfbSwn0sFrP0AiBY5LqmlVAs2jWxC',NULL,'192.168.0.143','Mozilla/5.0 (iPhone; CPU iPhone OS 18_7 like Mac OS X) AppleWebKit/605.1.15 (KHTML, like Gecko) Version/26.5 Mobile/15E148 Safari/604.1','YTozOntzOjY6Il90b2tlbiI7czo0MDoiSTZhOU1qb3NCUG5MVHBxdHJKbWhkZmNHVDlKdzJZSGhab2dadUkzUiI7czo5OiJfcHJldmlvdXMiO2E6MTp7czozOiJ1cmwiO3M6NDQ6Imh0dHA6Ly8xOTIuMTY4LjAuMTI5L2poc19wb3J0YWwvcHVibGljL2xvZ2luIjt9czo2OiJfZmxhc2giO2E6Mjp7czozOiJvbGQiO2E6MDp7fXM6MzoibmV3IjthOjA6e319fQ==',1792161413),('OHkWzAYiEONMGKK5RAQdcWd51cwdPxebf94PsMxj',22,'192.168.0.15','Mozilla/5.0 (Linux; Android 10; K) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/145.0.0.0 Mobile Safari/537.36','YTo1OntzOjY6Il90b2tlbiI7czo0MDoiaWVlRmhOV1NDakpFTHlIckRDYXVmaDg5QmRTRGZFYWFrcnNLdHg1bSI7czo5OiJfcHJldmlvdXMiO2E6MTp7czozOiJ1cmwiO3M6NDg6Imh0dHA6Ly8xOTIuMTY4LjAuMTI5L2poc19wb3J0YWwvcHVibGljL2Rhc2hib2FyZCI7fXM6NjoiX2ZsYXNoIjthOjI6e3M6Mzoib2xkIjthOjA6e31zOjM6Im5ldyI7YTowOnt9fXM6NTA6ImxvZ2luX3dlYl81OWJhMzZhZGRjMmIyZjk0MDE1ODBmMDE0YzdmNThlYTRlMzA5ODlkIjtpOjIyO3M6MTM6Imxhc3RfYWN0aXZpdHkiO2k6MTc5MjE2NDgwNzt9',1792164920),('or275A0lvjXt0RV6R9h1s5lemGVFxBDMN9dnAj4t',NULL,'::1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Claude/2.42304.0 Chrome/152.0.7977.149 Safari/537.36 MSIX','YTozOntzOjY6Il90b2tlbiI7czo0MDoiUkE5dnQ4cFBpN2czU09tV1BTd2dWOW1obHJodnJTUDVrdkFmYmFQWSI7czo5OiJfcHJldmlvdXMiO2E6MTp7czozOiJ1cmwiO3M6NDA6Imh0dHA6Ly9sb2NhbGhvc3QvamhzX3BvcnRhbC9wdWJsaWMvbG9naW4iO31zOjY6Il9mbGFzaCI7YToyOntzOjM6Im9sZCI7YTowOnt9czozOiJuZXciO2E6MDp7fX19',1792317423),('pN47jESLhg8lktWAfLKMezMerOziUX9G9vefCpzY',16,'192.168.0.185','Mozilla/5.0 (iPhone; CPU iPhone OS 18_7 like Mac OS X) AppleWebKit/605.1.15 (KHTML, like Gecko) Version/27.0.1 Mobile/15E148 Safari/604.1','YTo2OntzOjY6Il90b2tlbiI7czo0MDoiVExNSWdRM0EzcUo3SzI5UUQ3alljWTFCUWs2cWQzYnZOQ1Q4YUZzbiI7czozOiJ1cmwiO2E6MDp7fXM6OToiX3ByZXZpb3VzIjthOjE6e3M6MzoidXJsIjtzOjc3OiJodHRwOi8vMTkyLjE2OC4wLjEyOS9qaHNfcG9ydGFsL3B1YmxpYy9zY29yZXM/Y2xhc3NfZ3JvdXBfaWQ9MTEmc2VtZXN0ZXJfaWQ9NCI7fXM6NjoiX2ZsYXNoIjthOjI6e3M6Mzoib2xkIjthOjA6e31zOjM6Im5ldyI7YTowOnt9fXM6NTA6ImxvZ2luX3dlYl81OWJhMzZhZGRjMmIyZjk0MDE1ODBmMDE0YzdmNThlYTRlMzA5ODlkIjtpOjE2O3M6MTM6Imxhc3RfYWN0aXZpdHkiO2k6MTc5MjE2NDA1ODt9',1792164119),('QDOwLe6uHaSgonnuT1CbvC04veScFFYv2qNLzruW',1,'127.0.0.1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/155.0.0.0 Safari/537.36','YTo1OntzOjY6Il90b2tlbiI7czo0MDoiUTN4MnYzTHZzZTg0MkhHbVNqdlhnVDdwODQ2dFhJbkM5a2c0YTNKMSI7czo5OiJfcHJldmlvdXMiO2E6MTp7czozOiJ1cmwiO3M6Mzc6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hZG1pbi9kYXNoYm9hcmQiO31zOjY6Il9mbGFzaCI7YToyOntzOjM6Im9sZCI7YTowOnt9czozOiJuZXciO2E6MDp7fX1zOjUwOiJsb2dpbl93ZWJfNTliYTM2YWRkYzJiMmY5NDAxNTgwZjAxNGM3ZjU4ZWE0ZTMwOTg5ZCI7aToxO3M6MTM6Imxhc3RfYWN0aXZpdHkiO2k6MTc5MjM4MzIwMzt9',1792383540),('qLdPxsLCW0XwWAsy7mmjfRKgciXbx2KDC5fGYIvD',20,'192.168.0.84','Mozilla/5.0 (iPhone; CPU iPhone OS 18_3 like Mac OS X) AppleWebKit/605.1.15 (KHTML, like Gecko) Version/18.3 Mobile/15E148 Safari/604.1','YTo1OntzOjY6Il90b2tlbiI7czo0MDoiRXN5NE96dEJkd2FjZk8za1ZSNFEybGJXN0c0Zmp6c0VkS3p0MzRkUyI7czo5OiJfcHJldmlvdXMiO2E6MTp7czozOiJ1cmwiO3M6NDg6Imh0dHA6Ly8xOTIuMTY4LjAuMTI5L2poc19wb3J0YWwvcHVibGljL2Rhc2hib2FyZCI7fXM6NjoiX2ZsYXNoIjthOjI6e3M6Mzoib2xkIjthOjA6e31zOjM6Im5ldyI7YTowOnt9fXM6NTA6ImxvZ2luX3dlYl81OWJhMzZhZGRjMmIyZjk0MDE1ODBmMDE0YzdmNThlYTRlMzA5ODlkIjtpOjIwO3M6MTM6Imxhc3RfYWN0aXZpdHkiO2k6MTc5MjE2NDgwNjt9',1792164890),('QtMoUmjZ7ChmvE5jSsdCXmKmz3v8TNpnDBFolAfB',1,'192.168.0.240','Mozilla/5.0 (Linux; Android 10; K) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/154.0.0.0 Mobile Safari/537.36','YTo1OntzOjY6Il90b2tlbiI7czo0MDoiREhSN3JGMTRZS25EeTlPSnp5YlF6cG9tSDN4VjdESUhXd2ZoUFFadyI7czo5OiJfcHJldmlvdXMiO2E6MTp7czozOiJ1cmwiO3M6NTA6Imh0dHA6Ly8xOTIuMTY4LjAuMTI5L2poc19wb3J0YWwvcHVibGljL3RlYWNoZXJzLzE5Ijt9czo2OiJfZmxhc2giO2E6Mjp7czozOiJvbGQiO2E6MDp7fXM6MzoibmV3IjthOjA6e319czo1MDoibG9naW5fd2ViXzU5YmEzNmFkZGMyYjJmOTQwMTU4MGYwMTRjN2Y1OGVhNGUzMDk4OWQiO2k6MTtzOjEzOiJsYXN0X2FjdGl2aXR5IjtpOjE3OTIxNjIyODc7fQ==',1792163609),('u9v8WdfaSG0nGkDBX1yIMzlNH3PsTERdJiLb4q8H',NULL,'192.168.0.129','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/155.0.0.0 Safari/537.36','YTozOntzOjY6Il90b2tlbiI7czo0MDoiQUgzcDZsU2NnSzhjdEN6V0JPaDNpRXVweEl3ZGk4TWRJNVpmWWhuZCI7czo5OiJfcHJldmlvdXMiO2E6MTp7czozOiJ1cmwiO3M6NDU6Imh0dHBzOi8vMTkyLjE2OC4wLjEyOS9qaHNfcG9ydGFsL3B1YmxpYy9sb2dpbiI7fXM6NjoiX2ZsYXNoIjthOjI6e3M6Mzoib2xkIjthOjA6e31zOjM6Im5ldyI7YTowOnt9fX0=',1792163281),('VrS1RzD9ypYpLbjWoPoO2mFSWXqGBGRFwbnS39hm',NULL,'127.0.0.1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/155.0.0.0 Safari/537.36','YTozOntzOjY6Il90b2tlbiI7czo0MDoiekVPWTBEM3M1bXVFU3FrNlY2T2R5SDZmVHlKakxmQ1Y1a21vZndGbCI7czo5OiJfcHJldmlvdXMiO2E6MTp7czozOiJ1cmwiO3M6Mjc6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9sb2dpbiI7fXM6NjoiX2ZsYXNoIjthOjI6e3M6Mzoib2xkIjthOjA6e31zOjM6Im5ldyI7YTowOnt9fX0=',1792160859);
/*!40000 ALTER TABLE `sessions` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `settings`
--

DROP TABLE IF EXISTS `settings`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `settings` (
  `id` bigint(20) unsigned NOT NULL AUTO_INCREMENT,
  `key` varchar(255) NOT NULL,
  `category` varchar(255) NOT NULL,
  `type` varchar(255) DEFAULT NULL COMMENT 'Type of setting: text, file, image, etc.',
  `value` text DEFAULT NULL,
  `description` text DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `settings_key_category_unique` (`key`,`category`),
  KEY `settings_key_index` (`key`),
  KEY `settings_category_index` (`category`)
) ENGINE=InnoDB AUTO_INCREMENT=22 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `settings`
--

LOCK TABLES `settings` WRITE;
/*!40000 ALTER TABLE `settings` DISABLE KEYS */;
INSERT INTO `settings` VALUES (1,'institution_name','system',NULL,'[Your School Name]','Name of the institution','2026-08-16 04:21:05','2026-08-16 04:21:05'),(2,'institution_code','system',NULL,'SCH','Institution code','2026-08-16 04:21:05','2026-09-24 08:11:33'),(3,'institution_address','system',NULL,'[Your School Address]','Institution address','2026-08-16 04:21:05','2026-08-16 04:21:05'),(4,'institution_contact','system',NULL,'[Your School Phone Number]','Institution contact number','2026-08-16 04:21:05','2026-08-16 04:21:05'),(5,'transcript_prefix','system',NULL,'TR','Prefix for transcript numbers','2026-08-16 04:21:05','2026-08-16 04:21:05'),(6,'transcript_footer','system',NULL,'This transcript is not valid without the school seal and signature.','Text to appear at the bottom of transcripts','2026-08-16 04:21:05','2026-08-16 04:21:05'),(7,'transcript_signature','system',NULL,'Head Teacher','Title of the signing authority','2026-08-16 04:21:05','2026-09-24 08:11:33'),(8,'email_from_address','system',NULL,'info@example.com','Email address used for sending system emails','2026-08-16 04:21:05','2026-08-16 04:21:05'),(9,'email_from_name','system',NULL,'[Your School Name]','Name used for sending system emails','2026-08-16 04:21:05','2026-08-16 04:21:05'),(10,'institution_name','institution','text','Fening School','Name of the institution','2026-08-16 04:21:05','2026-08-16 04:21:05'),(11,'institution_slogan','institution','text','IN ALL THINGS WE THANK GOD','Institution slogan or motto','2026-08-16 04:21:05','2026-08-16 04:21:05'),(12,'institution_address','institution','text','kUMASI APIRE','Institution address','2026-08-16 04:21:05','2026-08-16 04:21:05'),(13,'institution_phone','institution','text','0208175962','Institution phone number','2026-08-16 04:21:05','2026-08-16 04:21:05'),(14,'institution_email','institution','text','info@example.com','Institution email address','2026-08-16 04:21:05','2026-08-16 04:21:05'),(15,'institution_website','institution','text',NULL,'Institution website URL','2026-08-16 04:21:05','2026-08-16 04:21:05'),(16,'class_score_max','academic',NULL,'50','Maximum class score (continuous assessment) on the terminal report','2026-09-24 08:11:33','2026-09-24 08:11:33'),(17,'exam_score_max','academic',NULL,'50','Maximum end-of-term exam score on the terminal report','2026-09-24 08:11:33','2026-09-24 08:11:33'),(18,'levels_offered','academic',NULL,'4,5,6,7,8,9,10,11,12,13,14','Class levels this school runs','2026-09-24 08:11:33','2026-09-24 08:11:33'),(19,'head_title','institution',NULL,'Head Teacher','Title printed under the head\'s signature on reports','2026-09-24 08:11:33','2026-09-24 08:11:33'),(20,'report_show_fees','academic',NULL,'1','Show the fee balance on terminal reports','2026-09-24 08:11:33','2026-09-24 08:11:33'),(21,'institution_logo','institution','image','logos/SSu0gPJKyR4VVjl82HQpFtgwXnpKH7YIjNceypox.png',NULL,NULL,NULL);
/*!40000 ALTER TABLE `settings` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `sms_campaigns`
--

DROP TABLE IF EXISTS `sms_campaigns`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `sms_campaigns` (
  `id` bigint(20) unsigned NOT NULL AUTO_INCREMENT,
  `message` text NOT NULL,
  `filters` longtext CHARACTER SET utf8mb4 COLLATE utf8mb4_bin DEFAULT NULL CHECK (json_valid(`filters`)),
  `total_recipients` int(10) unsigned NOT NULL DEFAULT 0,
  `success_count` int(10) unsigned NOT NULL DEFAULT 0,
  `failed_count` int(10) unsigned NOT NULL DEFAULT 0,
  `sent_by` bigint(20) unsigned DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`),
  KEY `sms_campaigns_sent_by_foreign` (`sent_by`),
  CONSTRAINT `sms_campaigns_sent_by_foreign` FOREIGN KEY (`sent_by`) REFERENCES `users` (`id`) ON DELETE SET NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `sms_campaigns`
--

LOCK TABLES `sms_campaigns` WRITE;
/*!40000 ALTER TABLE `sms_campaigns` DISABLE KEYS */;
/*!40000 ALTER TABLE `sms_campaigns` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `sms_logs`
--

DROP TABLE IF EXISTS `sms_logs`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `sms_logs` (
  `id` bigint(20) unsigned NOT NULL AUTO_INCREMENT,
  `sms_campaign_id` bigint(20) unsigned DEFAULT NULL,
  `type` varchar(255) DEFAULT NULL,
  `student_id` bigint(20) unsigned DEFAULT NULL,
  `phone` varchar(255) NOT NULL,
  `message` text NOT NULL,
  `success` tinyint(1) NOT NULL DEFAULT 0,
  `response_code` varchar(255) DEFAULT NULL,
  `response_message` varchar(255) DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`),
  KEY `sms_logs_sms_campaign_id_foreign` (`sms_campaign_id`),
  KEY `sms_logs_student_id_foreign` (`student_id`),
  CONSTRAINT `sms_logs_sms_campaign_id_foreign` FOREIGN KEY (`sms_campaign_id`) REFERENCES `sms_campaigns` (`id`) ON DELETE CASCADE,
  CONSTRAINT `sms_logs_student_id_foreign` FOREIGN KEY (`student_id`) REFERENCES `students` (`id`) ON DELETE SET NULL
) ENGINE=InnoDB AUTO_INCREMENT=3 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `sms_logs`
--

LOCK TABLES `sms_logs` WRITE;
/*!40000 ALTER TABLE `sms_logs` DISABLE KEYS */;
INSERT INTO `sms_logs` VALUES (1,NULL,'grades',1,'+233 24 987 6543','Dear Parent/Guardian, Kwesi Mensah\'s (525SHS001) results for First Semester are ready. 1 subject(s) graded so far. View the full report card: http://localhost:8000/report-card/1?expires=1788065216&signature=8844c30a200031f17ce77085a32a17066326295bce0cadedf5bd6e68ee91b9d0 - [Your School Name]',1,'1000','Message submitted successfully','2026-08-16 04:47:00','2026-08-16 04:47:00'),(2,NULL,'grades',1,'+233 24 987 6543','Dear Parent/Guardian, Kwesi Mensah\'s (525SHS001) results for First Semester are ready. 1 subject(s) graded so far. View the full report card: http://localhost:8000/report-card/1?expires=1788065328&signature=767a2d09d4abc3b9c98d1be53ef0ca8435cd4ea66852c498bfda4f34736c4d0b - [Your School Name]',1,'1000','Message submitted successfully','2026-08-16 04:48:52','2026-08-16 04:48:52');
/*!40000 ALTER TABLE `sms_logs` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `sms_templates`
--

DROP TABLE IF EXISTS `sms_templates`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `sms_templates` (
  `id` bigint(20) unsigned NOT NULL AUTO_INCREMENT,
  `name` varchar(255) NOT NULL,
  `message` text NOT NULL,
  `created_by` bigint(20) unsigned DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`),
  KEY `sms_templates_created_by_foreign` (`created_by`),
  CONSTRAINT `sms_templates_created_by_foreign` FOREIGN KEY (`created_by`) REFERENCES `users` (`id`) ON DELETE SET NULL
) ENGINE=InnoDB AUTO_INCREMENT=8 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `sms_templates`
--

LOCK TABLES `sms_templates` WRITE;
/*!40000 ALTER TABLE `sms_templates` DISABLE KEYS */;
INSERT INTO `sms_templates` VALUES (1,'Fees reminder','Dear {parent}, this is a reminder that {pupil} ({class}) has an outstanding fees balance of {balance}. Kindly pay at the school office. Thank you. - {school}',NULL,'2026-10-10 07:11:34','2026-10-10 07:11:34'),(2,'PTA meeting','Dear {parent}, you are invited to the PTA meeting on [day, date] at [time] at the school. Your presence is important. - {school}',NULL,'2026-10-10 07:11:34','2026-10-10 07:11:34'),(3,'Vacation notice','Dear {parent}, school vacates on [date]. Terminal reports will be given out on that day. Next term begins on [date]. - {school}',NULL,'2026-10-10 07:11:34','2026-10-10 07:11:34'),(4,'Reopening reminder','Dear {parent}, school reopens on [date]. Please ensure {first_name} reports early with all items needed. - {school}',NULL,'2026-10-10 07:11:34','2026-10-10 07:11:34'),(5,'Exams timetable','Dear {parent}, end-of-term examinations start on [date]. Please help {first_name} prepare well. - {school}',NULL,'2026-10-10 07:11:34','2026-10-10 07:11:34'),(6,'Holiday / closure','Dear {parent}, please note that school will be closed on [date] for [reason]. Classes resume on [date]. - {school}',NULL,'2026-10-10 07:11:34','2026-10-10 07:11:34'),(7,'Staff meeting','Dear {name}, there will be a staff meeting on [day] at [time] in the staff common room. - {school}',NULL,'2026-10-10 07:11:34','2026-10-10 07:11:34');
/*!40000 ALTER TABLE `sms_templates` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `student_arrears`
--

DROP TABLE IF EXISTS `student_arrears`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `student_arrears` (
  `id` bigint(20) unsigned NOT NULL AUTO_INCREMENT,
  `student_id` bigint(20) unsigned NOT NULL,
  `academic_year_id` bigint(20) unsigned NOT NULL,
  `amount` decimal(10,2) NOT NULL,
  `notes` text DEFAULT NULL,
  `recorded_by` bigint(20) unsigned DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `student_arrears_student_id_academic_year_id_unique` (`student_id`,`academic_year_id`),
  KEY `student_arrears_academic_year_id_foreign` (`academic_year_id`),
  KEY `student_arrears_recorded_by_foreign` (`recorded_by`),
  CONSTRAINT `student_arrears_academic_year_id_foreign` FOREIGN KEY (`academic_year_id`) REFERENCES `academic_years` (`id`) ON DELETE CASCADE,
  CONSTRAINT `student_arrears_recorded_by_foreign` FOREIGN KEY (`recorded_by`) REFERENCES `users` (`id`) ON DELETE SET NULL,
  CONSTRAINT `student_arrears_student_id_foreign` FOREIGN KEY (`student_id`) REFERENCES `students` (`id`) ON DELETE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `student_arrears`
--

LOCK TABLES `student_arrears` WRITE;
/*!40000 ALTER TABLE `student_arrears` DISABLE KEYS */;
/*!40000 ALTER TABLE `student_arrears` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `student_fee_charges`
--

DROP TABLE IF EXISTS `student_fee_charges`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `student_fee_charges` (
  `id` bigint(20) unsigned NOT NULL AUTO_INCREMENT,
  `student_id` bigint(20) unsigned NOT NULL,
  `academic_year_id` bigint(20) unsigned NOT NULL,
  `semester_id` bigint(20) unsigned DEFAULT NULL,
  `category` varchar(255) NOT NULL,
  `amount` decimal(10,2) NOT NULL,
  `notes` text DEFAULT NULL,
  `recorded_by` bigint(20) unsigned DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `student_fee_charges_student_term_category_unique` (`student_id`,`semester_id`,`category`),
  KEY `student_fee_charges_academic_year_id_foreign` (`academic_year_id`),
  KEY `student_fee_charges_recorded_by_foreign` (`recorded_by`),
  KEY `student_fee_charges_semester_id_foreign` (`semester_id`),
  CONSTRAINT `student_fee_charges_academic_year_id_foreign` FOREIGN KEY (`academic_year_id`) REFERENCES `academic_years` (`id`) ON DELETE CASCADE,
  CONSTRAINT `student_fee_charges_recorded_by_foreign` FOREIGN KEY (`recorded_by`) REFERENCES `users` (`id`) ON DELETE SET NULL,
  CONSTRAINT `student_fee_charges_semester_id_foreign` FOREIGN KEY (`semester_id`) REFERENCES `semesters` (`id`) ON DELETE SET NULL,
  CONSTRAINT `student_fee_charges_student_id_foreign` FOREIGN KEY (`student_id`) REFERENCES `students` (`id`) ON DELETE CASCADE
) ENGINE=InnoDB AUTO_INCREMENT=368 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `student_fee_charges`
--

LOCK TABLES `student_fee_charges` WRITE;
/*!40000 ALTER TABLE `student_fee_charges` DISABLE KEYS */;
INSERT INTO `student_fee_charges` VALUES (1,1,5,4,'tuition',1500.00,'Term bill',NULL,'2026-10-16 11:56:36','2026-10-16 11:56:36'),(2,1,5,4,'feeding',520.00,'Term bill',NULL,'2026-10-16 11:56:36','2026-10-16 11:56:36'),(3,1,5,4,'pta-levy',50.00,'Term bill',NULL,'2026-10-16 11:56:36','2026-10-16 11:56:36'),(4,1,5,4,'books',250.00,'Term bill',NULL,'2026-10-16 11:56:36','2026-10-16 11:56:36'),(5,2,5,4,'tuition',1100.00,'Term bill',NULL,'2026-10-16 11:56:36','2026-10-16 11:56:36'),(6,2,5,4,'feeding',520.00,'Term bill',NULL,'2026-10-16 11:56:36','2026-10-16 11:56:36'),(7,2,5,4,'pta-levy',50.00,'Term bill',NULL,'2026-10-16 11:56:36','2026-10-16 11:56:36'),(8,4,5,4,'tuition',900.00,'Term bill',NULL,'2026-10-16 11:56:36','2026-10-16 11:56:36'),(9,4,5,4,'feeding',520.00,'Term bill',NULL,'2026-10-16 11:56:36','2026-10-16 11:56:36'),(10,4,5,4,'pta-levy',50.00,'Term bill',NULL,'2026-10-16 11:56:36','2026-10-16 11:56:36'),(11,5,5,4,'tuition',900.00,'Term bill',NULL,'2026-10-16 11:56:36','2026-10-16 11:56:36'),(12,5,5,4,'feeding',520.00,'Term bill',NULL,'2026-10-16 11:56:36','2026-10-16 11:56:36'),(13,5,5,4,'pta-levy',50.00,'Term bill',NULL,'2026-10-16 11:56:36','2026-10-16 11:56:36'),(14,6,5,4,'tuition',900.00,'Term bill',NULL,'2026-10-16 11:56:36','2026-10-16 11:56:36'),(15,6,5,4,'feeding',520.00,'Term bill',NULL,'2026-10-16 11:56:36','2026-10-16 11:56:36'),(16,6,5,4,'pta-levy',50.00,'Term bill',NULL,'2026-10-16 11:56:36','2026-10-16 11:56:36'),(17,7,5,4,'tuition',900.00,'Term bill',NULL,'2026-10-16 11:56:36','2026-10-16 11:56:36'),(18,7,5,4,'feeding',520.00,'Term bill',NULL,'2026-10-16 11:56:36','2026-10-16 11:56:36'),(19,7,5,4,'pta-levy',50.00,'Term bill',NULL,'2026-10-16 11:56:36','2026-10-16 11:56:36'),(20,8,5,4,'tuition',900.00,'Term bill',NULL,'2026-10-16 11:56:36','2026-10-16 11:56:36'),(21,8,5,4,'feeding',520.00,'Term bill',NULL,'2026-10-16 11:56:36','2026-10-16 11:56:36'),(22,8,5,4,'pta-levy',50.00,'Term bill',NULL,'2026-10-16 11:56:36','2026-10-16 11:56:36'),(23,9,5,4,'tuition',900.00,'Term bill',NULL,'2026-10-16 11:56:36','2026-10-16 11:56:36'),(24,9,5,4,'feeding',520.00,'Term bill',NULL,'2026-10-16 11:56:36','2026-10-16 11:56:36'),(25,9,5,4,'pta-levy',50.00,'Term bill',NULL,'2026-10-16 11:56:36','2026-10-16 11:56:36'),(26,10,5,4,'tuition',900.00,'Term bill',NULL,'2026-10-16 11:56:36','2026-10-16 11:56:36'),(27,10,5,4,'feeding',520.00,'Term bill',NULL,'2026-10-16 11:56:36','2026-10-16 11:56:36'),(28,10,5,4,'pta-levy',50.00,'Term bill',NULL,'2026-10-16 11:56:36','2026-10-16 11:56:36'),(29,11,5,4,'tuition',900.00,'Term bill',NULL,'2026-10-16 11:56:36','2026-10-16 11:56:36'),(30,11,5,4,'feeding',520.00,'Term bill',NULL,'2026-10-16 11:56:36','2026-10-16 11:56:36'),(31,11,5,4,'pta-levy',50.00,'Term bill',NULL,'2026-10-16 11:56:36','2026-10-16 11:56:36'),(32,12,5,4,'tuition',900.00,'Term bill',NULL,'2026-10-16 11:56:36','2026-10-16 11:56:36'),(33,12,5,4,'feeding',520.00,'Term bill',NULL,'2026-10-16 11:56:36','2026-10-16 11:56:36'),(34,12,5,4,'pta-levy',50.00,'Term bill',NULL,'2026-10-16 11:56:36','2026-10-16 11:56:36'),(35,13,5,4,'tuition',900.00,'Term bill',NULL,'2026-10-16 11:56:36','2026-10-16 11:56:36'),(36,13,5,4,'feeding',520.00,'Term bill',NULL,'2026-10-16 11:56:36','2026-10-16 11:56:36'),(37,13,5,4,'pta-levy',50.00,'Term bill',NULL,'2026-10-16 11:56:36','2026-10-16 11:56:36'),(38,14,5,4,'tuition',900.00,'Term bill',NULL,'2026-10-16 11:56:36','2026-10-16 11:56:36'),(39,14,5,4,'feeding',520.00,'Term bill',NULL,'2026-10-16 11:56:36','2026-10-16 11:56:36'),(40,14,5,4,'pta-levy',50.00,'Term bill',NULL,'2026-10-16 11:56:36','2026-10-16 11:56:36'),(41,15,5,4,'tuition',900.00,'Term bill',NULL,'2026-10-16 11:56:36','2026-10-16 11:56:36'),(42,15,5,4,'feeding',520.00,'Term bill',NULL,'2026-10-16 11:56:36','2026-10-16 11:56:36'),(43,15,5,4,'pta-levy',50.00,'Term bill',NULL,'2026-10-16 11:56:36','2026-10-16 11:56:36'),(44,16,5,4,'tuition',900.00,'Term bill',NULL,'2026-10-16 11:56:36','2026-10-16 11:56:36'),(45,16,5,4,'feeding',520.00,'Term bill',NULL,'2026-10-16 11:56:36','2026-10-16 11:56:36'),(46,16,5,4,'pta-levy',50.00,'Term bill',NULL,'2026-10-16 11:56:36','2026-10-16 11:56:36'),(47,17,5,4,'tuition',900.00,'Term bill',NULL,'2026-10-16 11:56:36','2026-10-16 11:56:36'),(48,17,5,4,'feeding',520.00,'Term bill',NULL,'2026-10-16 11:56:36','2026-10-16 11:56:36'),(49,17,5,4,'pta-levy',50.00,'Term bill',NULL,'2026-10-16 11:56:36','2026-10-16 11:56:36'),(50,18,5,4,'tuition',900.00,'Term bill',NULL,'2026-10-16 11:56:36','2026-10-16 11:56:36'),(51,18,5,4,'feeding',520.00,'Term bill',NULL,'2026-10-16 11:56:36','2026-10-16 11:56:36'),(52,18,5,4,'pta-levy',50.00,'Term bill',NULL,'2026-10-16 11:56:36','2026-10-16 11:56:36'),(53,19,5,4,'tuition',900.00,'Term bill',NULL,'2026-10-16 11:56:36','2026-10-16 11:56:36'),(54,19,5,4,'feeding',520.00,'Term bill',NULL,'2026-10-16 11:56:36','2026-10-16 11:56:36'),(55,19,5,4,'pta-levy',50.00,'Term bill',NULL,'2026-10-16 11:56:36','2026-10-16 11:56:36'),(56,20,5,4,'tuition',900.00,'Term bill',NULL,'2026-10-16 11:56:36','2026-10-16 11:56:36'),(57,20,5,4,'feeding',520.00,'Term bill',NULL,'2026-10-16 11:56:36','2026-10-16 11:56:36'),(58,20,5,4,'pta-levy',50.00,'Term bill',NULL,'2026-10-16 11:56:36','2026-10-16 11:56:36'),(59,21,5,4,'tuition',900.00,'Term bill',NULL,'2026-10-16 11:56:36','2026-10-16 11:56:36'),(60,21,5,4,'feeding',520.00,'Term bill',NULL,'2026-10-16 11:56:36','2026-10-16 11:56:36'),(61,21,5,4,'pta-levy',50.00,'Term bill',NULL,'2026-10-16 11:56:36','2026-10-16 11:56:36'),(62,22,5,4,'tuition',1100.00,'Term bill',NULL,'2026-10-16 11:56:36','2026-10-16 11:56:36'),(63,22,5,4,'feeding',520.00,'Term bill',NULL,'2026-10-16 11:56:36','2026-10-16 11:56:36'),(64,22,5,4,'pta-levy',50.00,'Term bill',NULL,'2026-10-16 11:56:36','2026-10-16 11:56:36'),(65,23,5,4,'tuition',1100.00,'Term bill',NULL,'2026-10-16 11:56:36','2026-10-16 11:56:36'),(66,23,5,4,'feeding',520.00,'Term bill',NULL,'2026-10-16 11:56:36','2026-10-16 11:56:36'),(67,23,5,4,'pta-levy',50.00,'Term bill',NULL,'2026-10-16 11:56:36','2026-10-16 11:56:36'),(68,24,5,4,'tuition',1100.00,'Term bill',NULL,'2026-10-16 11:56:36','2026-10-16 11:56:36'),(69,24,5,4,'feeding',520.00,'Term bill',NULL,'2026-10-16 11:56:36','2026-10-16 11:56:36'),(70,24,5,4,'pta-levy',50.00,'Term bill',NULL,'2026-10-16 11:56:36','2026-10-16 11:56:36'),(71,25,5,4,'tuition',1100.00,'Term bill',NULL,'2026-10-16 11:56:36','2026-10-16 11:56:36'),(72,25,5,4,'feeding',520.00,'Term bill',NULL,'2026-10-16 11:56:36','2026-10-16 11:56:36'),(73,25,5,4,'pta-levy',50.00,'Term bill',NULL,'2026-10-16 11:56:36','2026-10-16 11:56:36'),(74,26,5,4,'tuition',1100.00,'Term bill',NULL,'2026-10-16 11:56:36','2026-10-16 11:56:36'),(75,26,5,4,'feeding',520.00,'Term bill',NULL,'2026-10-16 11:56:36','2026-10-16 11:56:36'),(76,26,5,4,'pta-levy',50.00,'Term bill',NULL,'2026-10-16 11:56:36','2026-10-16 11:56:36'),(77,27,5,4,'tuition',1100.00,'Term bill',NULL,'2026-10-16 11:56:36','2026-10-16 11:56:36'),(78,27,5,4,'feeding',520.00,'Term bill',NULL,'2026-10-16 11:56:36','2026-10-16 11:56:36'),(79,27,5,4,'pta-levy',50.00,'Term bill',NULL,'2026-10-16 11:56:36','2026-10-16 11:56:36'),(80,28,5,4,'tuition',1100.00,'Term bill',NULL,'2026-10-16 11:56:36','2026-10-16 11:56:36'),(81,28,5,4,'feeding',520.00,'Term bill',NULL,'2026-10-16 11:56:36','2026-10-16 11:56:36'),(82,28,5,4,'pta-levy',50.00,'Term bill',NULL,'2026-10-16 11:56:36','2026-10-16 11:56:36'),(83,29,5,4,'tuition',1100.00,'Term bill',NULL,'2026-10-16 11:56:36','2026-10-16 11:56:36'),(84,29,5,4,'feeding',520.00,'Term bill',NULL,'2026-10-16 11:56:36','2026-10-16 11:56:36'),(85,29,5,4,'pta-levy',50.00,'Term bill',NULL,'2026-10-16 11:56:36','2026-10-16 11:56:36'),(86,30,5,4,'tuition',1100.00,'Term bill',NULL,'2026-10-16 11:56:36','2026-10-16 11:56:36'),(87,30,5,4,'feeding',520.00,'Term bill',NULL,'2026-10-16 11:56:36','2026-10-16 11:56:36'),(88,30,5,4,'pta-levy',50.00,'Term bill',NULL,'2026-10-16 11:56:36','2026-10-16 11:56:36'),(89,31,5,4,'tuition',1100.00,'Term bill',NULL,'2026-10-16 11:56:36','2026-10-16 11:56:36'),(90,31,5,4,'feeding',520.00,'Term bill',NULL,'2026-10-16 11:56:36','2026-10-16 11:56:36'),(91,31,5,4,'pta-levy',50.00,'Term bill',NULL,'2026-10-16 11:56:36','2026-10-16 11:56:36'),(92,32,5,4,'tuition',1100.00,'Term bill',NULL,'2026-10-16 11:56:36','2026-10-16 11:56:36'),(93,32,5,4,'feeding',520.00,'Term bill',NULL,'2026-10-16 11:56:36','2026-10-16 11:56:36'),(94,32,5,4,'pta-levy',50.00,'Term bill',NULL,'2026-10-16 11:56:36','2026-10-16 11:56:36'),(95,33,5,4,'tuition',1100.00,'Term bill',NULL,'2026-10-16 11:56:36','2026-10-16 11:56:36'),(96,33,5,4,'feeding',520.00,'Term bill',NULL,'2026-10-16 11:56:36','2026-10-16 11:56:36'),(97,33,5,4,'pta-levy',50.00,'Term bill',NULL,'2026-10-16 11:56:36','2026-10-16 11:56:36'),(98,34,5,4,'tuition',1100.00,'Term bill',NULL,'2026-10-16 11:56:36','2026-10-16 11:56:36'),(99,34,5,4,'feeding',520.00,'Term bill',NULL,'2026-10-16 11:56:36','2026-10-16 11:56:36'),(100,34,5,4,'pta-levy',50.00,'Term bill',NULL,'2026-10-16 11:56:36','2026-10-16 11:56:36'),(101,35,5,4,'tuition',1100.00,'Term bill',NULL,'2026-10-16 11:56:36','2026-10-16 11:56:36'),(102,35,5,4,'feeding',520.00,'Term bill',NULL,'2026-10-16 11:56:36','2026-10-16 11:56:36'),(103,35,5,4,'pta-levy',50.00,'Term bill',NULL,'2026-10-16 11:56:36','2026-10-16 11:56:36'),(104,36,5,4,'tuition',1100.00,'Term bill',NULL,'2026-10-16 11:56:36','2026-10-16 11:56:36'),(105,36,5,4,'feeding',520.00,'Term bill',NULL,'2026-10-16 11:56:36','2026-10-16 11:56:36'),(106,36,5,4,'pta-levy',50.00,'Term bill',NULL,'2026-10-16 11:56:36','2026-10-16 11:56:36'),(107,37,5,4,'tuition',1100.00,'Term bill',NULL,'2026-10-16 11:56:36','2026-10-16 11:56:36'),(108,37,5,4,'feeding',520.00,'Term bill',NULL,'2026-10-16 11:56:36','2026-10-16 11:56:36'),(109,37,5,4,'pta-levy',50.00,'Term bill',NULL,'2026-10-16 11:56:36','2026-10-16 11:56:36'),(110,38,5,4,'tuition',1100.00,'Term bill',NULL,'2026-10-16 11:56:36','2026-10-16 11:56:36'),(111,38,5,4,'feeding',520.00,'Term bill',NULL,'2026-10-16 11:56:36','2026-10-16 11:56:36'),(112,38,5,4,'pta-levy',50.00,'Term bill',NULL,'2026-10-16 11:56:36','2026-10-16 11:56:36'),(113,39,5,4,'tuition',1100.00,'Term bill',NULL,'2026-10-16 11:56:36','2026-10-16 11:56:36'),(114,39,5,4,'feeding',520.00,'Term bill',NULL,'2026-10-16 11:56:36','2026-10-16 11:56:36'),(115,39,5,4,'pta-levy',50.00,'Term bill',NULL,'2026-10-16 11:56:36','2026-10-16 11:56:36'),(116,40,5,4,'tuition',1100.00,'Term bill',NULL,'2026-10-16 11:56:36','2026-10-16 11:56:36'),(117,40,5,4,'feeding',520.00,'Term bill',NULL,'2026-10-16 11:56:36','2026-10-16 11:56:36'),(118,40,5,4,'pta-levy',50.00,'Term bill',NULL,'2026-10-16 11:56:36','2026-10-16 11:56:36'),(119,41,5,4,'tuition',1100.00,'Term bill',NULL,'2026-10-16 11:56:36','2026-10-16 11:56:36'),(120,41,5,4,'feeding',520.00,'Term bill',NULL,'2026-10-16 11:56:36','2026-10-16 11:56:36'),(121,41,5,4,'pta-levy',50.00,'Term bill',NULL,'2026-10-16 11:56:36','2026-10-16 11:56:36'),(122,42,5,4,'tuition',1100.00,'Term bill',NULL,'2026-10-16 11:56:36','2026-10-16 11:56:36'),(123,42,5,4,'feeding',520.00,'Term bill',NULL,'2026-10-16 11:56:36','2026-10-16 11:56:36'),(124,42,5,4,'pta-levy',50.00,'Term bill',NULL,'2026-10-16 11:56:36','2026-10-16 11:56:36'),(125,43,5,4,'tuition',1100.00,'Term bill',NULL,'2026-10-16 11:56:36','2026-10-16 11:56:36'),(126,43,5,4,'feeding',520.00,'Term bill',NULL,'2026-10-16 11:56:36','2026-10-16 11:56:36'),(127,43,5,4,'pta-levy',50.00,'Term bill',NULL,'2026-10-16 11:56:36','2026-10-16 11:56:36'),(128,44,5,4,'tuition',1100.00,'Term bill',NULL,'2026-10-16 11:56:36','2026-10-16 11:56:36'),(129,44,5,4,'feeding',520.00,'Term bill',NULL,'2026-10-16 11:56:36','2026-10-16 11:56:36'),(130,44,5,4,'pta-levy',50.00,'Term bill',NULL,'2026-10-16 11:56:36','2026-10-16 11:56:36'),(131,45,5,4,'tuition',1100.00,'Term bill',NULL,'2026-10-16 11:56:36','2026-10-16 11:56:36'),(132,45,5,4,'feeding',520.00,'Term bill',NULL,'2026-10-16 11:56:36','2026-10-16 11:56:36'),(133,45,5,4,'pta-levy',50.00,'Term bill',NULL,'2026-10-16 11:56:36','2026-10-16 11:56:36'),(134,46,5,4,'tuition',1100.00,'Term bill',NULL,'2026-10-16 11:56:36','2026-10-16 11:56:36'),(135,46,5,4,'feeding',520.00,'Term bill',NULL,'2026-10-16 11:56:36','2026-10-16 11:56:36'),(136,46,5,4,'pta-levy',50.00,'Term bill',NULL,'2026-10-16 11:56:36','2026-10-16 11:56:36'),(137,47,5,4,'tuition',1100.00,'Term bill',NULL,'2026-10-16 11:56:36','2026-10-16 11:56:36'),(138,47,5,4,'feeding',520.00,'Term bill',NULL,'2026-10-16 11:56:36','2026-10-16 11:56:36'),(139,47,5,4,'pta-levy',50.00,'Term bill',NULL,'2026-10-16 11:56:36','2026-10-16 11:56:36'),(140,48,5,4,'tuition',1100.00,'Term bill',NULL,'2026-10-16 11:56:36','2026-10-16 11:56:36'),(141,48,5,4,'feeding',520.00,'Term bill',NULL,'2026-10-16 11:56:36','2026-10-16 11:56:36'),(142,48,5,4,'pta-levy',50.00,'Term bill',NULL,'2026-10-16 11:56:36','2026-10-16 11:56:36'),(143,49,5,4,'tuition',1250.00,'Term bill',NULL,'2026-10-16 11:56:36','2026-10-16 11:56:36'),(144,49,5,4,'feeding',520.00,'Term bill',NULL,'2026-10-16 11:56:36','2026-10-16 11:56:36'),(145,49,5,4,'pta-levy',50.00,'Term bill',NULL,'2026-10-16 11:56:36','2026-10-16 11:56:36'),(146,49,5,4,'books',180.00,'Term bill',NULL,'2026-10-16 11:56:36','2026-10-16 11:56:36'),(147,50,5,4,'tuition',1250.00,'Term bill',NULL,'2026-10-16 11:56:36','2026-10-16 11:56:36'),(148,50,5,4,'feeding',520.00,'Term bill',NULL,'2026-10-16 11:56:36','2026-10-16 11:56:36'),(149,50,5,4,'pta-levy',50.00,'Term bill',NULL,'2026-10-16 11:56:36','2026-10-16 11:56:36'),(150,50,5,4,'books',180.00,'Term bill',NULL,'2026-10-16 11:56:36','2026-10-16 11:56:36'),(151,51,5,4,'tuition',1250.00,'Term bill',NULL,'2026-10-16 11:56:36','2026-10-16 11:56:36'),(152,51,5,4,'feeding',520.00,'Term bill',NULL,'2026-10-16 11:56:36','2026-10-16 11:56:36'),(153,51,5,4,'pta-levy',50.00,'Term bill',NULL,'2026-10-16 11:56:36','2026-10-16 11:56:36'),(154,51,5,4,'books',180.00,'Term bill',NULL,'2026-10-16 11:56:36','2026-10-16 11:56:36'),(155,52,5,4,'tuition',1250.00,'Term bill',NULL,'2026-10-16 11:56:36','2026-10-16 11:56:36'),(156,52,5,4,'feeding',520.00,'Term bill',NULL,'2026-10-16 11:56:36','2026-10-16 11:56:36'),(157,52,5,4,'pta-levy',50.00,'Term bill',NULL,'2026-10-16 11:56:36','2026-10-16 11:56:36'),(158,52,5,4,'books',180.00,'Term bill',NULL,'2026-10-16 11:56:36','2026-10-16 11:56:36'),(159,53,5,4,'tuition',1250.00,'Term bill',NULL,'2026-10-16 11:56:36','2026-10-16 11:56:36'),(160,53,5,4,'feeding',520.00,'Term bill',NULL,'2026-10-16 11:56:36','2026-10-16 11:56:36'),(161,53,5,4,'pta-levy',50.00,'Term bill',NULL,'2026-10-16 11:56:36','2026-10-16 11:56:36'),(162,53,5,4,'books',180.00,'Term bill',NULL,'2026-10-16 11:56:36','2026-10-16 11:56:36'),(163,54,5,4,'tuition',1250.00,'Term bill',NULL,'2026-10-16 11:56:36','2026-10-16 11:56:36'),(164,54,5,4,'feeding',520.00,'Term bill',NULL,'2026-10-16 11:56:36','2026-10-16 11:56:36'),(165,54,5,4,'pta-levy',50.00,'Term bill',NULL,'2026-10-16 11:56:36','2026-10-16 11:56:36'),(166,54,5,4,'books',180.00,'Term bill',NULL,'2026-10-16 11:56:36','2026-10-16 11:56:36'),(167,55,5,4,'tuition',1250.00,'Term bill',NULL,'2026-10-16 11:56:36','2026-10-16 11:56:36'),(168,55,5,4,'feeding',520.00,'Term bill',NULL,'2026-10-16 11:56:36','2026-10-16 11:56:36'),(169,55,5,4,'pta-levy',50.00,'Term bill',NULL,'2026-10-16 11:56:36','2026-10-16 11:56:36'),(170,55,5,4,'books',180.00,'Term bill',NULL,'2026-10-16 11:56:36','2026-10-16 11:56:36'),(171,56,5,4,'tuition',1250.00,'Term bill',NULL,'2026-10-16 11:56:36','2026-10-16 11:56:36'),(172,56,5,4,'feeding',520.00,'Term bill',NULL,'2026-10-16 11:56:36','2026-10-16 11:56:36'),(173,56,5,4,'pta-levy',50.00,'Term bill',NULL,'2026-10-16 11:56:37','2026-10-16 11:56:37'),(174,56,5,4,'books',180.00,'Term bill',NULL,'2026-10-16 11:56:37','2026-10-16 11:56:37'),(175,57,5,4,'tuition',1250.00,'Term bill',NULL,'2026-10-16 11:56:37','2026-10-16 11:56:37'),(176,57,5,4,'feeding',520.00,'Term bill',NULL,'2026-10-16 11:56:37','2026-10-16 11:56:37'),(177,57,5,4,'pta-levy',50.00,'Term bill',NULL,'2026-10-16 11:56:37','2026-10-16 11:56:37'),(178,57,5,4,'books',180.00,'Term bill',NULL,'2026-10-16 11:56:37','2026-10-16 11:56:37'),(179,58,5,4,'tuition',1250.00,'Term bill',NULL,'2026-10-16 11:56:37','2026-10-16 11:56:37'),(180,58,5,4,'feeding',520.00,'Term bill',NULL,'2026-10-16 11:56:37','2026-10-16 11:56:37'),(181,58,5,4,'pta-levy',50.00,'Term bill',NULL,'2026-10-16 11:56:37','2026-10-16 11:56:37'),(182,58,5,4,'books',180.00,'Term bill',NULL,'2026-10-16 11:56:37','2026-10-16 11:56:37'),(183,59,5,4,'tuition',1250.00,'Term bill',NULL,'2026-10-16 11:56:37','2026-10-16 11:56:37'),(184,59,5,4,'feeding',520.00,'Term bill',NULL,'2026-10-16 11:56:37','2026-10-16 11:56:37'),(185,59,5,4,'pta-levy',50.00,'Term bill',NULL,'2026-10-16 11:56:37','2026-10-16 11:56:37'),(186,59,5,4,'books',180.00,'Term bill',NULL,'2026-10-16 11:56:37','2026-10-16 11:56:37'),(187,60,5,4,'tuition',1250.00,'Term bill',NULL,'2026-10-16 11:56:37','2026-10-16 11:56:37'),(188,60,5,4,'feeding',520.00,'Term bill',NULL,'2026-10-16 11:56:37','2026-10-16 11:56:37'),(189,60,5,4,'pta-levy',50.00,'Term bill',NULL,'2026-10-16 11:56:37','2026-10-16 11:56:37'),(190,60,5,4,'books',180.00,'Term bill',NULL,'2026-10-16 11:56:37','2026-10-16 11:56:37'),(191,61,5,4,'tuition',1250.00,'Term bill',NULL,'2026-10-16 11:56:37','2026-10-16 11:56:37'),(192,61,5,4,'feeding',520.00,'Term bill',NULL,'2026-10-16 11:56:37','2026-10-16 11:56:37'),(193,61,5,4,'pta-levy',50.00,'Term bill',NULL,'2026-10-16 11:56:37','2026-10-16 11:56:37'),(194,61,5,4,'books',180.00,'Term bill',NULL,'2026-10-16 11:56:37','2026-10-16 11:56:37'),(195,62,5,4,'tuition',1250.00,'Term bill',NULL,'2026-10-16 11:56:37','2026-10-16 11:56:37'),(196,62,5,4,'feeding',520.00,'Term bill',NULL,'2026-10-16 11:56:37','2026-10-16 11:56:37'),(197,62,5,4,'pta-levy',50.00,'Term bill',NULL,'2026-10-16 11:56:37','2026-10-16 11:56:37'),(198,62,5,4,'books',180.00,'Term bill',NULL,'2026-10-16 11:56:37','2026-10-16 11:56:37'),(199,63,5,4,'tuition',1250.00,'Term bill',NULL,'2026-10-16 11:56:37','2026-10-16 11:56:37'),(200,63,5,4,'feeding',520.00,'Term bill',NULL,'2026-10-16 11:56:37','2026-10-16 11:56:37'),(201,63,5,4,'pta-levy',50.00,'Term bill',NULL,'2026-10-16 11:56:37','2026-10-16 11:56:37'),(202,63,5,4,'books',180.00,'Term bill',NULL,'2026-10-16 11:56:37','2026-10-16 11:56:37'),(203,64,5,4,'tuition',1250.00,'Term bill',NULL,'2026-10-16 11:56:37','2026-10-16 11:56:37'),(204,64,5,4,'feeding',520.00,'Term bill',NULL,'2026-10-16 11:56:37','2026-10-16 11:56:37'),(205,64,5,4,'pta-levy',50.00,'Term bill',NULL,'2026-10-16 11:56:37','2026-10-16 11:56:37'),(206,64,5,4,'books',180.00,'Term bill',NULL,'2026-10-16 11:56:37','2026-10-16 11:56:37'),(207,65,5,4,'tuition',1250.00,'Term bill',NULL,'2026-10-16 11:56:37','2026-10-16 11:56:37'),(208,65,5,4,'feeding',520.00,'Term bill',NULL,'2026-10-16 11:56:37','2026-10-16 11:56:37'),(209,65,5,4,'pta-levy',50.00,'Term bill',NULL,'2026-10-16 11:56:37','2026-10-16 11:56:37'),(210,65,5,4,'books',180.00,'Term bill',NULL,'2026-10-16 11:56:37','2026-10-16 11:56:37'),(211,66,5,4,'tuition',1250.00,'Term bill',NULL,'2026-10-16 11:56:37','2026-10-16 11:56:37'),(212,66,5,4,'feeding',520.00,'Term bill',NULL,'2026-10-16 11:56:37','2026-10-16 11:56:37'),(213,66,5,4,'pta-levy',50.00,'Term bill',NULL,'2026-10-16 11:56:37','2026-10-16 11:56:37'),(214,66,5,4,'books',180.00,'Term bill',NULL,'2026-10-16 11:56:37','2026-10-16 11:56:37'),(215,67,5,4,'tuition',1250.00,'Term bill',NULL,'2026-10-16 11:56:37','2026-10-16 11:56:37'),(216,67,5,4,'feeding',520.00,'Term bill',NULL,'2026-10-16 11:56:37','2026-10-16 11:56:37'),(217,67,5,4,'pta-levy',50.00,'Term bill',NULL,'2026-10-16 11:56:37','2026-10-16 11:56:37'),(218,67,5,4,'books',180.00,'Term bill',NULL,'2026-10-16 11:56:37','2026-10-16 11:56:37'),(219,68,5,4,'tuition',1250.00,'Term bill',NULL,'2026-10-16 11:56:37','2026-10-16 11:56:37'),(220,68,5,4,'feeding',520.00,'Term bill',NULL,'2026-10-16 11:56:37','2026-10-16 11:56:37'),(221,68,5,4,'pta-levy',50.00,'Term bill',NULL,'2026-10-16 11:56:37','2026-10-16 11:56:37'),(222,68,5,4,'books',180.00,'Term bill',NULL,'2026-10-16 11:56:37','2026-10-16 11:56:37'),(223,69,5,4,'tuition',1250.00,'Term bill',NULL,'2026-10-16 11:56:37','2026-10-16 11:56:37'),(224,69,5,4,'feeding',520.00,'Term bill',NULL,'2026-10-16 11:56:37','2026-10-16 11:56:37'),(225,69,5,4,'pta-levy',50.00,'Term bill',NULL,'2026-10-16 11:56:37','2026-10-16 11:56:37'),(226,69,5,4,'books',180.00,'Term bill',NULL,'2026-10-16 11:56:37','2026-10-16 11:56:37'),(227,70,5,4,'tuition',1250.00,'Term bill',NULL,'2026-10-16 11:56:37','2026-10-16 11:56:37'),(228,70,5,4,'feeding',520.00,'Term bill',NULL,'2026-10-16 11:56:37','2026-10-16 11:56:37'),(229,70,5,4,'pta-levy',50.00,'Term bill',NULL,'2026-10-16 11:56:37','2026-10-16 11:56:37'),(230,70,5,4,'books',180.00,'Term bill',NULL,'2026-10-16 11:56:37','2026-10-16 11:56:37'),(231,71,5,4,'tuition',1250.00,'Term bill',NULL,'2026-10-16 11:56:37','2026-10-16 11:56:37'),(232,71,5,4,'feeding',520.00,'Term bill',NULL,'2026-10-16 11:56:37','2026-10-16 11:56:37'),(233,71,5,4,'pta-levy',50.00,'Term bill',NULL,'2026-10-16 11:56:37','2026-10-16 11:56:37'),(234,71,5,4,'books',180.00,'Term bill',NULL,'2026-10-16 11:56:37','2026-10-16 11:56:37'),(235,72,5,4,'tuition',1250.00,'Term bill',NULL,'2026-10-16 11:56:37','2026-10-16 11:56:37'),(236,72,5,4,'feeding',520.00,'Term bill',NULL,'2026-10-16 11:56:37','2026-10-16 11:56:37'),(237,72,5,4,'pta-levy',50.00,'Term bill',NULL,'2026-10-16 11:56:37','2026-10-16 11:56:37'),(238,72,5,4,'books',180.00,'Term bill',NULL,'2026-10-16 11:56:37','2026-10-16 11:56:37'),(239,73,5,4,'tuition',1250.00,'Term bill',NULL,'2026-10-16 11:56:37','2026-10-16 11:56:37'),(240,73,5,4,'feeding',520.00,'Term bill',NULL,'2026-10-16 11:56:37','2026-10-16 11:56:37'),(241,73,5,4,'pta-levy',50.00,'Term bill',NULL,'2026-10-16 11:56:37','2026-10-16 11:56:37'),(242,73,5,4,'books',180.00,'Term bill',NULL,'2026-10-16 11:56:37','2026-10-16 11:56:37'),(243,74,5,4,'tuition',1250.00,'Term bill',NULL,'2026-10-16 11:56:37','2026-10-16 11:56:37'),(244,74,5,4,'feeding',520.00,'Term bill',NULL,'2026-10-16 11:56:37','2026-10-16 11:56:37'),(245,74,5,4,'pta-levy',50.00,'Term bill',NULL,'2026-10-16 11:56:37','2026-10-16 11:56:37'),(246,74,5,4,'books',180.00,'Term bill',NULL,'2026-10-16 11:56:37','2026-10-16 11:56:37'),(247,75,5,4,'tuition',1250.00,'Term bill',NULL,'2026-10-16 11:56:37','2026-10-16 11:56:37'),(248,75,5,4,'feeding',520.00,'Term bill',NULL,'2026-10-16 11:56:37','2026-10-16 11:56:37'),(249,75,5,4,'pta-levy',50.00,'Term bill',NULL,'2026-10-16 11:56:37','2026-10-16 11:56:37'),(250,75,5,4,'books',180.00,'Term bill',NULL,'2026-10-16 11:56:37','2026-10-16 11:56:37'),(251,76,5,4,'tuition',1500.00,'Term bill',NULL,'2026-10-16 11:56:37','2026-10-16 11:56:37'),(252,76,5,4,'feeding',520.00,'Term bill',NULL,'2026-10-16 11:56:37','2026-10-16 11:56:37'),(253,76,5,4,'pta-levy',50.00,'Term bill',NULL,'2026-10-16 11:56:37','2026-10-16 11:56:37'),(254,76,5,4,'books',250.00,'Term bill',NULL,'2026-10-16 11:56:37','2026-10-16 11:56:37'),(255,77,5,4,'tuition',1500.00,'Term bill',NULL,'2026-10-16 11:56:37','2026-10-16 11:56:37'),(256,77,5,4,'feeding',520.00,'Term bill',NULL,'2026-10-16 11:56:37','2026-10-16 11:56:37'),(257,77,5,4,'pta-levy',50.00,'Term bill',NULL,'2026-10-16 11:56:37','2026-10-16 11:56:37'),(258,77,5,4,'books',250.00,'Term bill',NULL,'2026-10-16 11:56:37','2026-10-16 11:56:37'),(259,78,5,4,'tuition',1500.00,'Term bill',NULL,'2026-10-16 11:56:37','2026-10-16 11:56:37'),(260,78,5,4,'feeding',520.00,'Term bill',NULL,'2026-10-16 11:56:37','2026-10-16 11:56:37'),(261,78,5,4,'pta-levy',50.00,'Term bill',NULL,'2026-10-16 11:56:37','2026-10-16 11:56:37'),(262,78,5,4,'books',250.00,'Term bill',NULL,'2026-10-16 11:56:37','2026-10-16 11:56:37'),(263,79,5,4,'tuition',1500.00,'Term bill',NULL,'2026-10-16 11:56:37','2026-10-16 11:56:37'),(264,79,5,4,'feeding',520.00,'Term bill',NULL,'2026-10-16 11:56:37','2026-10-16 11:56:37'),(265,79,5,4,'pta-levy',50.00,'Term bill',NULL,'2026-10-16 11:56:37','2026-10-16 11:56:37'),(266,79,5,4,'books',250.00,'Term bill',NULL,'2026-10-16 11:56:37','2026-10-16 11:56:37'),(267,80,5,4,'tuition',1500.00,'Term bill',NULL,'2026-10-16 11:56:37','2026-10-16 11:56:37'),(268,80,5,4,'feeding',520.00,'Term bill',NULL,'2026-10-16 11:56:37','2026-10-16 11:56:37'),(269,80,5,4,'pta-levy',50.00,'Term bill',NULL,'2026-10-16 11:56:37','2026-10-16 11:56:37'),(270,80,5,4,'books',250.00,'Term bill',NULL,'2026-10-16 11:56:37','2026-10-16 11:56:37'),(271,81,5,4,'tuition',1500.00,'Term bill',NULL,'2026-10-16 11:56:37','2026-10-16 11:56:37'),(272,81,5,4,'feeding',520.00,'Term bill',NULL,'2026-10-16 11:56:37','2026-10-16 11:56:37'),(273,81,5,4,'pta-levy',50.00,'Term bill',NULL,'2026-10-16 11:56:37','2026-10-16 11:56:37'),(274,81,5,4,'books',250.00,'Term bill',NULL,'2026-10-16 11:56:37','2026-10-16 11:56:37'),(275,82,5,4,'tuition',1500.00,'Term bill',NULL,'2026-10-16 11:56:37','2026-10-16 11:56:37'),(276,82,5,4,'feeding',520.00,'Term bill',NULL,'2026-10-16 11:56:37','2026-10-16 11:56:37'),(277,82,5,4,'pta-levy',50.00,'Term bill',NULL,'2026-10-16 11:56:37','2026-10-16 11:56:37'),(278,82,5,4,'books',250.00,'Term bill',NULL,'2026-10-16 11:56:37','2026-10-16 11:56:37'),(279,83,5,4,'tuition',1500.00,'Term bill',NULL,'2026-10-16 11:56:37','2026-10-16 11:56:37'),(280,83,5,4,'feeding',520.00,'Term bill',NULL,'2026-10-16 11:56:37','2026-10-16 11:56:37'),(281,83,5,4,'pta-levy',50.00,'Term bill',NULL,'2026-10-16 11:56:37','2026-10-16 11:56:37'),(282,83,5,4,'books',250.00,'Term bill',NULL,'2026-10-16 11:56:37','2026-10-16 11:56:37'),(283,84,5,4,'tuition',1500.00,'Term bill',NULL,'2026-10-16 11:56:37','2026-10-16 11:56:37'),(284,84,5,4,'feeding',520.00,'Term bill',NULL,'2026-10-16 11:56:37','2026-10-16 11:56:37'),(285,84,5,4,'pta-levy',50.00,'Term bill',NULL,'2026-10-16 11:56:37','2026-10-16 11:56:37'),(286,84,5,4,'books',250.00,'Term bill',NULL,'2026-10-16 11:56:37','2026-10-16 11:56:37'),(287,85,5,4,'tuition',1500.00,'Term bill',NULL,'2026-10-16 11:56:37','2026-10-16 11:56:37'),(288,85,5,4,'feeding',520.00,'Term bill',NULL,'2026-10-16 11:56:37','2026-10-16 11:56:37'),(289,85,5,4,'pta-levy',50.00,'Term bill',NULL,'2026-10-16 11:56:37','2026-10-16 11:56:37'),(290,85,5,4,'books',250.00,'Term bill',NULL,'2026-10-16 11:56:37','2026-10-16 11:56:37'),(291,86,5,4,'tuition',1500.00,'Term bill',NULL,'2026-10-16 11:56:37','2026-10-16 11:56:37'),(292,86,5,4,'feeding',520.00,'Term bill',NULL,'2026-10-16 11:56:37','2026-10-16 11:56:37'),(293,86,5,4,'pta-levy',50.00,'Term bill',NULL,'2026-10-16 11:56:37','2026-10-16 11:56:37'),(294,86,5,4,'books',250.00,'Term bill',NULL,'2026-10-16 11:56:37','2026-10-16 11:56:37'),(295,87,5,4,'tuition',1500.00,'Term bill',NULL,'2026-10-16 11:56:37','2026-10-16 11:56:37'),(296,87,5,4,'feeding',520.00,'Term bill',NULL,'2026-10-16 11:56:37','2026-10-16 11:56:37'),(297,87,5,4,'pta-levy',50.00,'Term bill',NULL,'2026-10-16 11:56:37','2026-10-16 11:56:37'),(298,87,5,4,'books',250.00,'Term bill',NULL,'2026-10-16 11:56:37','2026-10-16 11:56:37'),(299,88,5,4,'tuition',1500.00,'Term bill',NULL,'2026-10-16 11:56:37','2026-10-16 11:56:37'),(300,88,5,4,'feeding',520.00,'Term bill',NULL,'2026-10-16 11:56:37','2026-10-16 11:56:37'),(301,88,5,4,'pta-levy',50.00,'Term bill',NULL,'2026-10-16 11:56:37','2026-10-16 11:56:37'),(302,88,5,4,'books',250.00,'Term bill',NULL,'2026-10-16 11:56:37','2026-10-16 11:56:37'),(303,89,5,4,'tuition',1500.00,'Term bill',NULL,'2026-10-16 11:56:37','2026-10-16 11:56:37'),(304,89,5,4,'feeding',520.00,'Term bill',NULL,'2026-10-16 11:56:37','2026-10-16 11:56:37'),(305,89,5,4,'pta-levy',50.00,'Term bill',NULL,'2026-10-16 11:56:37','2026-10-16 11:56:37'),(306,89,5,4,'books',250.00,'Term bill',NULL,'2026-10-16 11:56:37','2026-10-16 11:56:37'),(307,90,5,4,'tuition',1500.00,'Term bill',NULL,'2026-10-16 11:56:37','2026-10-16 11:56:37'),(308,90,5,4,'feeding',520.00,'Term bill',NULL,'2026-10-16 11:56:37','2026-10-16 11:56:37'),(309,90,5,4,'pta-levy',50.00,'Term bill',NULL,'2026-10-16 11:56:37','2026-10-16 11:56:37'),(310,90,5,4,'books',250.00,'Term bill',NULL,'2026-10-16 11:56:37','2026-10-16 11:56:37'),(311,91,5,4,'tuition',1500.00,'Term bill',NULL,'2026-10-16 11:56:37','2026-10-16 11:56:37'),(312,91,5,4,'feeding',520.00,'Term bill',NULL,'2026-10-16 11:56:37','2026-10-16 11:56:37'),(313,91,5,4,'pta-levy',50.00,'Term bill',NULL,'2026-10-16 11:56:37','2026-10-16 11:56:37'),(314,91,5,4,'books',250.00,'Term bill',NULL,'2026-10-16 11:56:37','2026-10-16 11:56:37'),(315,92,5,4,'tuition',1500.00,'Term bill',NULL,'2026-10-16 11:56:37','2026-10-16 11:56:37'),(316,92,5,4,'feeding',520.00,'Term bill',NULL,'2026-10-16 11:56:37','2026-10-16 11:56:37'),(317,92,5,4,'pta-levy',50.00,'Term bill',NULL,'2026-10-16 11:56:37','2026-10-16 11:56:37'),(318,92,5,4,'books',250.00,'Term bill',NULL,'2026-10-16 11:56:37','2026-10-16 11:56:37'),(319,93,5,4,'tuition',1500.00,'Term bill',NULL,'2026-10-16 11:56:37','2026-10-16 11:56:37'),(320,93,5,4,'feeding',520.00,'Term bill',NULL,'2026-10-16 11:56:37','2026-10-16 11:56:37'),(321,93,5,4,'pta-levy',50.00,'Term bill',NULL,'2026-10-16 11:56:37','2026-10-16 11:56:37'),(322,93,5,4,'books',250.00,'Term bill',NULL,'2026-10-16 11:56:37','2026-10-16 11:56:37'),(323,94,5,4,'tuition',1650.00,'Term bill',NULL,'2026-10-16 11:56:37','2026-10-16 11:56:37'),(324,94,5,4,'feeding',520.00,'Term bill',NULL,'2026-10-16 11:56:37','2026-10-16 11:56:37'),(325,94,5,4,'pta-levy',50.00,'Term bill',NULL,'2026-10-16 11:56:37','2026-10-16 11:56:37'),(326,94,5,4,'books',250.00,'Term bill',NULL,'2026-10-16 11:56:37','2026-10-16 11:56:37'),(327,94,5,4,'exams',200.00,'Term bill',NULL,'2026-10-16 11:56:37','2026-10-16 11:56:37'),(328,95,5,4,'tuition',1650.00,'Term bill',NULL,'2026-10-16 11:56:37','2026-10-16 11:56:37'),(329,95,5,4,'feeding',520.00,'Term bill',NULL,'2026-10-16 11:56:37','2026-10-16 11:56:37'),(330,95,5,4,'pta-levy',50.00,'Term bill',NULL,'2026-10-16 11:56:37','2026-10-16 11:56:37'),(331,95,5,4,'books',250.00,'Term bill',NULL,'2026-10-16 11:56:37','2026-10-16 11:56:37'),(332,95,5,4,'exams',200.00,'Term bill',NULL,'2026-10-16 11:56:37','2026-10-16 11:56:37'),(333,96,5,4,'tuition',1650.00,'Term bill',NULL,'2026-10-16 11:56:37','2026-10-16 11:56:37'),(334,96,5,4,'feeding',520.00,'Term bill',NULL,'2026-10-16 11:56:37','2026-10-16 11:56:37'),(335,96,5,4,'pta-levy',50.00,'Term bill',NULL,'2026-10-16 11:56:37','2026-10-16 11:56:37'),(336,96,5,4,'books',250.00,'Term bill',NULL,'2026-10-16 11:56:37','2026-10-16 11:56:37'),(337,96,5,4,'exams',200.00,'Term bill',NULL,'2026-10-16 11:56:37','2026-10-16 11:56:37'),(338,97,5,4,'tuition',1650.00,'Term bill',NULL,'2026-10-16 11:56:37','2026-10-16 11:56:37'),(339,97,5,4,'feeding',520.00,'Term bill',NULL,'2026-10-16 11:56:37','2026-10-16 11:56:37'),(340,97,5,4,'pta-levy',50.00,'Term bill',NULL,'2026-10-16 11:56:37','2026-10-16 11:56:37'),(341,97,5,4,'books',250.00,'Term bill',NULL,'2026-10-16 11:56:37','2026-10-16 11:56:37'),(342,97,5,4,'exams',200.00,'Term bill',NULL,'2026-10-16 11:56:37','2026-10-16 11:56:37'),(343,98,5,4,'tuition',1650.00,'Term bill',NULL,'2026-10-16 11:56:37','2026-10-16 11:56:37'),(344,98,5,4,'feeding',520.00,'Term bill',NULL,'2026-10-16 11:56:37','2026-10-16 11:56:37'),(345,98,5,4,'pta-levy',50.00,'Term bill',NULL,'2026-10-16 11:56:37','2026-10-16 11:56:37'),(346,98,5,4,'books',250.00,'Term bill',NULL,'2026-10-16 11:56:37','2026-10-16 11:56:37'),(347,98,5,4,'exams',200.00,'Term bill',NULL,'2026-10-16 11:56:37','2026-10-16 11:56:37'),(348,99,5,4,'tuition',1650.00,'Term bill',NULL,'2026-10-16 11:56:37','2026-10-16 11:56:37'),(349,99,5,4,'feeding',520.00,'Term bill',NULL,'2026-10-16 11:56:37','2026-10-16 11:56:37'),(350,99,5,4,'pta-levy',50.00,'Term bill',NULL,'2026-10-16 11:56:37','2026-10-16 11:56:37'),(351,99,5,4,'books',250.00,'Term bill',NULL,'2026-10-16 11:56:37','2026-10-16 11:56:37'),(352,99,5,4,'exams',200.00,'Term bill',NULL,'2026-10-16 11:56:37','2026-10-16 11:56:37'),(353,100,5,4,'tuition',1650.00,'Term bill',NULL,'2026-10-16 11:56:37','2026-10-16 11:56:37'),(354,100,5,4,'feeding',520.00,'Term bill',NULL,'2026-10-16 11:56:37','2026-10-16 11:56:37'),(355,100,5,4,'pta-levy',50.00,'Term bill',NULL,'2026-10-16 11:56:37','2026-10-16 11:56:37'),(356,100,5,4,'books',250.00,'Term bill',NULL,'2026-10-16 11:56:37','2026-10-16 11:56:37'),(357,100,5,4,'exams',200.00,'Term bill',NULL,'2026-10-16 11:56:37','2026-10-16 11:56:37'),(358,101,5,4,'tuition',1650.00,'Term bill',NULL,'2026-10-16 11:56:37','2026-10-16 11:56:37'),(359,101,5,4,'feeding',520.00,'Term bill',NULL,'2026-10-16 11:56:37','2026-10-16 11:56:37'),(360,101,5,4,'pta-levy',50.00,'Term bill',NULL,'2026-10-16 11:56:37','2026-10-16 11:56:37'),(361,101,5,4,'books',250.00,'Term bill',NULL,'2026-10-16 11:56:37','2026-10-16 11:56:37'),(362,101,5,4,'exams',200.00,'Term bill',NULL,'2026-10-16 11:56:37','2026-10-16 11:56:37'),(363,102,5,4,'tuition',1650.00,'Term bill',NULL,'2026-10-16 11:56:37','2026-10-16 11:56:37'),(364,102,5,4,'feeding',520.00,'Term bill',NULL,'2026-10-16 11:56:37','2026-10-16 11:56:37'),(365,102,5,4,'pta-levy',50.00,'Term bill',NULL,'2026-10-16 11:56:37','2026-10-16 11:56:37'),(366,102,5,4,'books',250.00,'Term bill',NULL,'2026-10-16 11:56:37','2026-10-16 11:56:37'),(367,102,5,4,'exams',200.00,'Term bill',NULL,'2026-10-16 11:56:37','2026-10-16 11:56:37');
/*!40000 ALTER TABLE `student_fee_charges` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `student_payments`
--

DROP TABLE IF EXISTS `student_payments`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `student_payments` (
  `id` bigint(20) unsigned NOT NULL AUTO_INCREMENT,
  `receipt_number` varchar(255) DEFAULT NULL,
  `student_id` bigint(20) unsigned NOT NULL,
  `academic_year_id` bigint(20) unsigned NOT NULL,
  `semester_id` bigint(20) unsigned DEFAULT NULL,
  `amount` decimal(10,2) NOT NULL,
  `payment_method` enum('cash','mobile_money','bank_transfer','cheque','other') NOT NULL DEFAULT 'cash',
  `bank` varchar(255) DEFAULT NULL,
  `reference_number` varchar(255) DEFAULT NULL,
  `payment_date` date NOT NULL,
  `recorded_by` bigint(20) unsigned DEFAULT NULL,
  `notes` text DEFAULT NULL,
  `paid_by` varchar(255) DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `student_payments_receipt_number_unique` (`receipt_number`),
  KEY `student_payments_student_id_foreign` (`student_id`),
  KEY `student_payments_academic_year_id_foreign` (`academic_year_id`),
  KEY `student_payments_recorded_by_foreign` (`recorded_by`),
  KEY `student_payments_semester_id_foreign` (`semester_id`),
  CONSTRAINT `student_payments_academic_year_id_foreign` FOREIGN KEY (`academic_year_id`) REFERENCES `academic_years` (`id`) ON DELETE CASCADE,
  CONSTRAINT `student_payments_recorded_by_foreign` FOREIGN KEY (`recorded_by`) REFERENCES `users` (`id`) ON DELETE SET NULL,
  CONSTRAINT `student_payments_semester_id_foreign` FOREIGN KEY (`semester_id`) REFERENCES `semesters` (`id`) ON DELETE SET NULL,
  CONSTRAINT `student_payments_student_id_foreign` FOREIGN KEY (`student_id`) REFERENCES `students` (`id`) ON DELETE CASCADE
) ENGINE=InnoDB AUTO_INCREMENT=90 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `student_payments`
--

LOCK TABLES `student_payments` WRITE;
/*!40000 ALTER TABLE `student_payments` DISABLE KEYS */;
INSERT INTO `student_payments` VALUES (1,NULL,1,1,NULL,500.00,'mobile_money',NULL,NULL,'2026-08-16',1,NULL,NULL,'2026-08-16 09:50:18','2026-08-16 09:50:18'),(2,'RCT-2026-000002',4,5,4,440.00,'mobile_money',NULL,NULL,'2026-10-07',NULL,NULL,'Mr./Mrs. Mensah','2026-10-16 11:56:37','2026-10-16 11:56:37'),(3,'RCT-2026-000003',5,5,4,440.00,'bank_transfer',NULL,NULL,'2026-10-04',NULL,NULL,'Mr./Mrs. Nkrumah','2026-10-16 11:56:37','2026-10-16 11:56:37'),(4,'RCT-2026-000004',6,5,4,1470.00,'bank_transfer',NULL,NULL,'2026-10-06',NULL,NULL,'Mr./Mrs. Adjei','2026-10-16 11:56:37','2026-10-16 11:56:37'),(5,'RCT-2026-000005',7,5,4,440.00,'bank_transfer',NULL,NULL,'2026-10-08',NULL,NULL,'Mr./Mrs. Agyeman','2026-10-16 11:56:37','2026-10-16 11:56:37'),(6,'RCT-2026-000006',8,5,4,440.00,'mobile_money',NULL,NULL,'2026-10-03',NULL,NULL,'Mr./Mrs. Frimpong','2026-10-16 11:56:37','2026-10-16 11:56:37'),(7,'RCT-2026-000007',9,5,4,1470.00,'cash',NULL,NULL,'2026-10-04',NULL,NULL,'Mr./Mrs. Adjei','2026-10-16 11:56:37','2026-10-16 11:56:37'),(8,'RCT-2026-000008',10,5,4,740.00,'mobile_money',NULL,NULL,'2026-10-05',NULL,NULL,'Mr./Mrs. Asante','2026-10-16 11:56:37','2026-10-16 11:56:37'),(9,'RCT-2026-000009',11,5,4,1470.00,'bank_transfer',NULL,NULL,'2026-10-11',NULL,NULL,'Mr./Mrs. Badu','2026-10-16 11:56:37','2026-10-16 11:56:37'),(10,'RCT-2026-000010',12,5,4,1470.00,'bank_transfer',NULL,NULL,'2026-10-06',NULL,NULL,'Mr./Mrs. Osei','2026-10-16 11:56:38','2026-10-16 11:56:38'),(11,'RCT-2026-000011',13,5,4,740.00,'mobile_money',NULL,NULL,'2026-10-11',NULL,NULL,'Mr./Mrs. Frimpong','2026-10-16 11:56:38','2026-10-16 11:56:38'),(12,'RCT-2026-000012',14,5,4,1470.00,'cash',NULL,NULL,'2026-10-07',NULL,NULL,'Mr./Mrs. Sarpong','2026-10-16 11:56:38','2026-10-16 11:56:38'),(13,'RCT-2026-000013',16,5,4,740.00,'cash',NULL,NULL,'2026-10-12',NULL,NULL,'Mr./Mrs. Frimpong','2026-10-16 11:56:38','2026-10-16 11:56:38'),(14,'RCT-2026-000014',18,5,4,1030.00,'mobile_money',NULL,NULL,'2026-10-07',NULL,NULL,'Mr./Mrs. Amoah','2026-10-16 11:56:38','2026-10-16 11:56:38'),(15,'RCT-2026-000015',19,5,4,1470.00,'mobile_money',NULL,NULL,'2026-10-03',NULL,NULL,'Mr./Mrs. Boateng','2026-10-16 11:56:38','2026-10-16 11:56:38'),(16,'RCT-2026-000016',20,5,4,1470.00,'mobile_money',NULL,NULL,'2026-10-10',NULL,NULL,'Mr./Mrs. Tetteh','2026-10-16 11:56:38','2026-10-16 11:56:38'),(17,'RCT-2026-000017',21,5,4,1470.00,'cash',NULL,NULL,'2026-10-05',NULL,NULL,'Mr./Mrs. Owusu','2026-10-16 11:56:38','2026-10-16 11:56:38'),(18,'RCT-2026-000018',22,5,4,500.00,'bank_transfer',NULL,NULL,'2026-10-14',NULL,NULL,'Mr./Mrs. Ansah','2026-10-16 11:56:38','2026-10-16 11:56:38'),(19,'RCT-2026-000019',23,5,4,840.00,'cash',NULL,NULL,'2026-10-05',NULL,NULL,'Mr./Mrs. Agyeman','2026-10-16 11:56:38','2026-10-16 11:56:38'),(20,'RCT-2026-000020',24,5,4,1670.00,'mobile_money',NULL,NULL,'2026-10-12',NULL,NULL,'Mr./Mrs. Asante','2026-10-16 11:56:38','2026-10-16 11:56:38'),(21,'RCT-2026-000021',25,5,4,1670.00,'cash',NULL,NULL,'2026-10-06',NULL,NULL,'Mr./Mrs. Darko','2026-10-16 11:56:38','2026-10-16 11:56:38'),(22,'RCT-2026-000022',26,5,4,1670.00,'mobile_money',NULL,NULL,'2026-10-04',NULL,NULL,'Mr./Mrs. Asante','2026-10-16 11:56:38','2026-10-16 11:56:38'),(23,'RCT-2026-000023',27,5,4,840.00,'bank_transfer',NULL,NULL,'2026-10-11',NULL,NULL,'Mr./Mrs. Darko','2026-10-16 11:56:38','2026-10-16 11:56:38'),(24,'RCT-2026-000024',28,5,4,1670.00,'cash',NULL,NULL,'2026-10-12',NULL,NULL,'Mr./Mrs. Tetteh','2026-10-16 11:56:38','2026-10-16 11:56:38'),(25,'RCT-2026-000025',29,5,4,1670.00,'mobile_money',NULL,NULL,'2026-10-10',NULL,NULL,'Mr./Mrs. Darko','2026-10-16 11:56:38','2026-10-16 11:56:38'),(26,'RCT-2026-000026',30,5,4,1670.00,'bank_transfer',NULL,NULL,'2026-10-15',NULL,NULL,'Mr./Mrs. Sarpong','2026-10-16 11:56:38','2026-10-16 11:56:38'),(27,'RCT-2026-000027',31,5,4,1670.00,'mobile_money',NULL,NULL,'2026-10-03',NULL,NULL,'Mr./Mrs. Sarpong','2026-10-16 11:56:38','2026-10-16 11:56:38'),(28,'RCT-2026-000028',32,5,4,1670.00,'cash',NULL,NULL,'2026-10-09',NULL,NULL,'Mr./Mrs. Addo','2026-10-16 11:56:38','2026-10-16 11:56:38'),(29,'RCT-2026-000029',33,5,4,500.00,'mobile_money',NULL,NULL,'2026-10-14',NULL,NULL,'Mr./Mrs. Agyeman','2026-10-16 11:56:38','2026-10-16 11:56:38'),(30,'RCT-2026-000030',36,5,4,1670.00,'mobile_money',NULL,NULL,'2026-10-03',NULL,NULL,'Mr./Mrs. Tetteh','2026-10-16 11:56:38','2026-10-16 11:56:38'),(31,'RCT-2026-000031',37,5,4,840.00,'cash',NULL,NULL,'2026-10-12',NULL,NULL,'Mr./Mrs. Ansah','2026-10-16 11:56:38','2026-10-16 11:56:38'),(32,'RCT-2026-000032',38,5,4,840.00,'cash',NULL,NULL,'2026-10-12',NULL,NULL,'Mr./Mrs. Darko','2026-10-16 11:56:38','2026-10-16 11:56:38'),(33,'RCT-2026-000033',39,5,4,1670.00,'mobile_money',NULL,NULL,'2026-10-05',NULL,NULL,'Mr./Mrs. Appiah','2026-10-16 11:56:38','2026-10-16 11:56:38'),(34,'RCT-2026-000034',40,5,4,500.00,'mobile_money',NULL,NULL,'2026-10-16',NULL,NULL,'Mr./Mrs. Darko','2026-10-16 11:56:38','2026-10-16 11:56:38'),(35,'RCT-2026-000035',41,5,4,500.00,'mobile_money',NULL,NULL,'2026-10-11',NULL,NULL,'Mr./Mrs. Mensah','2026-10-16 11:56:38','2026-10-16 11:56:38'),(36,'RCT-2026-000036',42,5,4,500.00,'mobile_money',NULL,NULL,'2026-10-13',NULL,NULL,'Mr./Mrs. Ansah','2026-10-16 11:56:38','2026-10-16 11:56:38'),(37,'RCT-2026-000037',43,5,4,1670.00,'bank_transfer',NULL,NULL,'2026-10-14',NULL,NULL,'Mr./Mrs. Osei','2026-10-16 11:56:38','2026-10-16 11:56:38'),(38,'RCT-2026-000038',44,5,4,1670.00,'mobile_money',NULL,NULL,'2026-10-12',NULL,NULL,'Mr./Mrs. Badu','2026-10-16 11:56:38','2026-10-16 11:56:38'),(39,'RCT-2026-000039',46,5,4,840.00,'cash',NULL,NULL,'2026-10-09',NULL,NULL,'Mr./Mrs. Agyeman','2026-10-16 11:56:38','2026-10-16 11:56:38'),(40,'RCT-2026-000040',47,5,4,840.00,'bank_transfer',NULL,NULL,'2026-10-09',NULL,NULL,'Mr./Mrs. Quaye','2026-10-16 11:56:38','2026-10-16 11:56:38'),(41,'RCT-2026-000041',48,5,4,1670.00,'bank_transfer',NULL,NULL,'2026-10-12',NULL,NULL,'Mr./Mrs. Quaye','2026-10-16 11:56:38','2026-10-16 11:56:38'),(42,'RCT-2026-000042',49,5,4,2000.00,'bank_transfer',NULL,NULL,'2026-10-11',NULL,NULL,'Mr./Mrs. Quaye','2026-10-16 11:56:38','2026-10-16 11:56:38'),(43,'RCT-2026-000043',50,5,4,2000.00,'mobile_money',NULL,NULL,'2026-10-09',NULL,NULL,'Mr./Mrs. Appiah','2026-10-16 11:56:38','2026-10-16 11:56:38'),(44,'RCT-2026-000044',51,5,4,2000.00,'mobile_money',NULL,NULL,'2026-10-08',NULL,NULL,'Mr./Mrs. Quaye','2026-10-16 11:56:38','2026-10-16 11:56:38'),(45,'RCT-2026-000045',52,5,4,2000.00,'mobile_money',NULL,NULL,'2026-10-15',NULL,NULL,'Mr./Mrs. Addo','2026-10-16 11:56:38','2026-10-16 11:56:38'),(46,'RCT-2026-000046',53,5,4,2000.00,'mobile_money',NULL,NULL,'2026-10-14',NULL,NULL,'Mr./Mrs. Darko','2026-10-16 11:56:38','2026-10-16 11:56:38'),(47,'RCT-2026-000047',54,5,4,1000.00,'mobile_money',NULL,NULL,'2026-10-14',NULL,NULL,'Mr./Mrs. Quaye','2026-10-16 11:56:38','2026-10-16 11:56:38'),(48,'RCT-2026-000048',55,5,4,2000.00,'bank_transfer',NULL,NULL,'2026-10-08',NULL,NULL,'Mr./Mrs. Quaye','2026-10-16 11:56:38','2026-10-16 11:56:38'),(49,'RCT-2026-000049',56,5,4,2000.00,'cash',NULL,NULL,'2026-10-12',NULL,NULL,'Mr./Mrs. Frimpong','2026-10-16 11:56:38','2026-10-16 11:56:38'),(50,'RCT-2026-000050',57,5,4,1000.00,'mobile_money',NULL,NULL,'2026-10-04',NULL,NULL,'Mr./Mrs. Amoah','2026-10-16 11:56:38','2026-10-16 11:56:38'),(51,'RCT-2026-000051',58,5,4,1000.00,'bank_transfer',NULL,NULL,'2026-10-07',NULL,NULL,'Mr./Mrs. Addo','2026-10-16 11:56:38','2026-10-16 11:56:38'),(52,'RCT-2026-000052',59,5,4,2000.00,'cash',NULL,NULL,'2026-10-04',NULL,NULL,'Mr./Mrs. Sarpong','2026-10-16 11:56:38','2026-10-16 11:56:38'),(53,'RCT-2026-000053',60,5,4,600.00,'mobile_money',NULL,NULL,'2026-10-08',NULL,NULL,'Mr./Mrs. Owusu','2026-10-16 11:56:38','2026-10-16 11:56:38'),(54,'RCT-2026-000054',61,5,4,2000.00,'mobile_money',NULL,NULL,'2026-10-06',NULL,NULL,'Mr./Mrs. Mensah','2026-10-16 11:56:38','2026-10-16 11:56:38'),(55,'RCT-2026-000055',62,5,4,2000.00,'cash',NULL,NULL,'2026-10-10',NULL,NULL,'Mr./Mrs. Adjei','2026-10-16 11:56:38','2026-10-16 11:56:38'),(56,'RCT-2026-000056',63,5,4,2000.00,'bank_transfer',NULL,NULL,'2026-10-09',NULL,NULL,'Mr./Mrs. Owusu','2026-10-16 11:56:38','2026-10-16 11:56:38'),(57,'RCT-2026-000057',64,5,4,1400.00,'mobile_money',NULL,NULL,'2026-10-03',NULL,NULL,'Mr./Mrs. Tetteh','2026-10-16 11:56:38','2026-10-16 11:56:38'),(58,'RCT-2026-000058',65,5,4,1000.00,'mobile_money',NULL,NULL,'2026-10-08',NULL,NULL,'Mr./Mrs. Sarpong','2026-10-16 11:56:38','2026-10-16 11:56:38'),(59,'RCT-2026-000059',66,5,4,1400.00,'mobile_money',NULL,NULL,'2026-10-04',NULL,NULL,'Mr./Mrs. Adjei','2026-10-16 11:56:38','2026-10-16 11:56:38'),(60,'RCT-2026-000060',68,5,4,2000.00,'bank_transfer',NULL,NULL,'2026-10-14',NULL,NULL,'Mr./Mrs. Sarpong','2026-10-16 11:56:38','2026-10-16 11:56:38'),(61,'RCT-2026-000061',69,5,4,2000.00,'cash',NULL,NULL,'2026-10-07',NULL,NULL,'Mr./Mrs. Owusu','2026-10-16 11:56:38','2026-10-16 11:56:38'),(62,'RCT-2026-000062',70,5,4,1000.00,'mobile_money',NULL,NULL,'2026-10-16',NULL,NULL,'Mr./Mrs. Quaye','2026-10-16 11:56:38','2026-10-16 11:56:38'),(63,'RCT-2026-000063',72,5,4,1400.00,'bank_transfer',NULL,NULL,'2026-10-15',NULL,NULL,'Mr./Mrs. Darko','2026-10-16 11:56:38','2026-10-16 11:56:38'),(64,'RCT-2026-000064',73,5,4,1000.00,'mobile_money',NULL,NULL,'2026-10-04',NULL,NULL,'Mr./Mrs. Osei','2026-10-16 11:56:38','2026-10-16 11:56:38'),(65,'RCT-2026-000065',74,5,4,1400.00,'bank_transfer',NULL,NULL,'2026-10-03',NULL,NULL,'Mr./Mrs. Owusu','2026-10-16 11:56:38','2026-10-16 11:56:38'),(66,'RCT-2026-000066',75,5,4,1000.00,'mobile_money',NULL,NULL,'2026-10-13',NULL,NULL,'Mr./Mrs. Appiah','2026-10-16 11:56:39','2026-10-16 11:56:39'),(67,'RCT-2026-000067',76,5,4,1160.00,'mobile_money',NULL,NULL,'2026-10-09',NULL,NULL,'Mr./Mrs. Adjei','2026-10-16 11:56:39','2026-10-16 11:56:39'),(68,'RCT-2026-000068',77,5,4,2320.00,'mobile_money',NULL,NULL,'2026-10-14',NULL,NULL,'Mr./Mrs. Mensah','2026-10-16 11:56:39','2026-10-16 11:56:39'),(69,'RCT-2026-000069',78,5,4,700.00,'mobile_money',NULL,NULL,'2026-10-04',NULL,NULL,'Mr./Mrs. Darko','2026-10-16 11:56:39','2026-10-16 11:56:39'),(70,'RCT-2026-000070',79,5,4,2320.00,'mobile_money',NULL,NULL,'2026-10-08',NULL,NULL,'Mr./Mrs. Boateng','2026-10-16 11:56:39','2026-10-16 11:56:39'),(71,'RCT-2026-000071',80,5,4,700.00,'mobile_money',NULL,NULL,'2026-10-13',NULL,NULL,'Mr./Mrs. Nkrumah','2026-10-16 11:56:39','2026-10-16 11:56:39'),(72,'RCT-2026-000072',81,5,4,1160.00,'mobile_money',NULL,NULL,'2026-10-03',NULL,NULL,'Mr./Mrs. Mensah','2026-10-16 11:56:39','2026-10-16 11:56:39'),(73,'RCT-2026-000073',82,5,4,2320.00,'cash',NULL,NULL,'2026-10-04',NULL,NULL,'Mr./Mrs. Mensah','2026-10-16 11:56:39','2026-10-16 11:56:39'),(74,'RCT-2026-000074',83,5,4,1160.00,'mobile_money',NULL,NULL,'2026-10-08',NULL,NULL,'Mr./Mrs. Quaye','2026-10-16 11:56:39','2026-10-16 11:56:39'),(75,'RCT-2026-000075',85,5,4,1620.00,'mobile_money',NULL,NULL,'2026-10-13',NULL,NULL,'Mr./Mrs. Appiah','2026-10-16 11:56:39','2026-10-16 11:56:39'),(76,'RCT-2026-000076',86,5,4,1620.00,'mobile_money',NULL,NULL,'2026-10-14',NULL,NULL,'Mr./Mrs. Amoah','2026-10-16 11:56:39','2026-10-16 11:56:39'),(77,'RCT-2026-000077',87,5,4,700.00,'mobile_money',NULL,NULL,'2026-10-04',NULL,NULL,'Mr./Mrs. Mensah','2026-10-16 11:56:39','2026-10-16 11:56:39'),(78,'RCT-2026-000078',89,5,4,1620.00,'cash',NULL,NULL,'2026-10-08',NULL,NULL,'Mr./Mrs. Addo','2026-10-16 11:56:39','2026-10-16 11:56:39'),(79,'RCT-2026-000079',90,5,4,2320.00,'mobile_money',NULL,NULL,'2026-10-03',NULL,NULL,'Mr./Mrs. Adjei','2026-10-16 11:56:39','2026-10-16 11:56:39'),(80,'RCT-2026-000080',93,5,4,2320.00,'mobile_money',NULL,NULL,'2026-10-08',NULL,NULL,'Mr./Mrs. Frimpong','2026-10-16 11:56:39','2026-10-16 11:56:39'),(81,'RCT-2026-000081',94,5,4,1870.00,'mobile_money',NULL,NULL,'2026-10-13',NULL,NULL,'Mr./Mrs. Appiah','2026-10-16 11:56:39','2026-10-16 11:56:39'),(82,'RCT-2026-000082',95,5,4,2670.00,'mobile_money',NULL,NULL,'2026-10-07',NULL,NULL,'Mr./Mrs. Adjei','2026-10-16 11:56:39','2026-10-16 11:56:39'),(83,'RCT-2026-000083',96,5,4,2670.00,'cash',NULL,NULL,'2026-10-06',NULL,NULL,'Mr./Mrs. Adjei','2026-10-16 11:56:39','2026-10-16 11:56:39'),(84,'RCT-2026-000084',97,5,4,2670.00,'bank_transfer',NULL,NULL,'2026-10-11',NULL,NULL,'Mr./Mrs. Tetteh','2026-10-16 11:56:39','2026-10-16 11:56:39'),(85,'RCT-2026-000085',98,5,4,2670.00,'mobile_money',NULL,NULL,'2026-10-10',NULL,NULL,'Mr./Mrs. Asante','2026-10-16 11:56:39','2026-10-16 11:56:39'),(86,'RCT-2026-000086',99,5,4,1340.00,'bank_transfer',NULL,NULL,'2026-10-05',NULL,NULL,'Mr./Mrs. Owusu','2026-10-16 11:56:39','2026-10-16 11:56:39'),(87,'RCT-2026-000087',100,5,4,1340.00,'cash',NULL,NULL,'2026-10-03',NULL,NULL,'Mr./Mrs. Badu','2026-10-16 11:56:39','2026-10-16 11:56:39'),(88,'RCT-2026-000088',101,5,4,2670.00,'bank_transfer',NULL,NULL,'2026-10-16',NULL,NULL,'Mr./Mrs. Ansah','2026-10-16 11:56:39','2026-10-16 11:56:39'),(89,'RCT-2026-000089',102,5,4,2670.00,'bank_transfer',NULL,NULL,'2026-10-12',NULL,NULL,'Mr./Mrs. Appiah','2026-10-16 11:56:39','2026-10-16 11:56:39');
/*!40000 ALTER TABLE `student_payments` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `students`
--

DROP TABLE IF EXISTS `students`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `students` (
  `id` bigint(20) unsigned NOT NULL AUTO_INCREMENT,
  `index_number` varchar(255) NOT NULL,
  `reference_number` varchar(7) DEFAULT NULL,
  `house_id` bigint(20) unsigned DEFAULT NULL,
  `boarding_status` enum('day','boarder') DEFAULT NULL,
  `full_name` varchar(255) NOT NULL,
  `date_of_birth` date DEFAULT NULL,
  `gender` enum('Male','Female','Other') NOT NULL,
  `programme_id` bigint(20) unsigned DEFAULT NULL,
  `level` smallint(5) unsigned DEFAULT NULL,
  `class_group_id` bigint(20) unsigned DEFAULT NULL,
  `status` enum('active','graduated','withdrawn') NOT NULL DEFAULT 'active',
  `graduation_year` smallint(5) unsigned DEFAULT NULL,
  `profile_photo` varchar(255) DEFAULT NULL,
  `emergency_contact_name` varchar(255) DEFAULT NULL,
  `emergency_contact_phone` varchar(255) DEFAULT NULL,
  `parent_email` varchar(255) DEFAULT NULL,
  `email` varchar(255) DEFAULT NULL,
  `profile_picture` varchar(255) DEFAULT NULL,
  `phone` varchar(255) DEFAULT NULL,
  `address` text DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  `hometown` varchar(255) DEFAULT NULL,
  `gps_address` varchar(255) DEFAULT NULL,
  `emergency_contact_relationship` varchar(255) DEFAULT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `students_index_number_unique` (`index_number`),
  UNIQUE KEY `students_reference_number_unique` (`reference_number`),
  KEY `students_programme_id_foreign` (`programme_id`),
  KEY `students_class_group_id_foreign` (`class_group_id`),
  KEY `students_house_id_foreign` (`house_id`),
  CONSTRAINT `students_class_group_id_foreign` FOREIGN KEY (`class_group_id`) REFERENCES `class_groups` (`id`) ON DELETE SET NULL,
  CONSTRAINT `students_house_id_foreign` FOREIGN KEY (`house_id`) REFERENCES `houses` (`id`) ON DELETE SET NULL,
  CONSTRAINT `students_programme_id_foreign` FOREIGN KEY (`programme_id`) REFERENCES `programmes` (`id`) ON DELETE CASCADE
) ENGINE=InnoDB AUTO_INCREMENT=103 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `students`
--

LOCK TABLES `students` WRITE;
/*!40000 ALTER TABLE `students` DISABLE KEYS */;
INSERT INTO `students` VALUES (1,'525SHS001',NULL,1,'boarder','Kwesi Mensah','2008-05-15','Male',1,13,3,'active',NULL,NULL,'Abena Mensah','+233 24 987 6543',NULL,'kmensah@student.example.com',NULL,'+233 24 123 4567',NULL,'2026-08-16 04:21:04','2026-08-16 11:25:18',NULL,NULL,'Mother'),(2,'5000001234',NULL,NULL,'day','TEST APPLICANT ONE','2009-05-04','Male',1,6,5,'active',NULL,'profile_photos/X7qlYLY9B7mkssZ0Ehc1hRae8foO4NYOB5QV4Y9L.webp','Kwame Test','0244000000',NULL,NULL,NULL,'0244000000','P.O. Box 123, Kumasi','2026-08-16 09:07:26','2026-10-12 14:00:54','Tanoso',NULL,'Father'),(4,'DEMO/2026/0003',NULL,NULL,NULL,'MENSAH Abena','2023-03-24','Female',NULL,4,6,'active',NULL,NULL,'Mr./Mrs. Mensah','0215491917',NULL,NULL,NULL,NULL,NULL,'2026-10-16 11:56:34','2026-10-16 11:56:34',NULL,NULL,'Mother'),(5,'DEMO/2026/0004',NULL,NULL,NULL,'NKRUMAH Dzifa','2023-09-17','Female',NULL,4,6,'active',NULL,NULL,'Mr./Mrs. Nkrumah','0277856133',NULL,NULL,NULL,NULL,NULL,'2026-10-16 11:56:34','2026-10-16 11:56:34',NULL,NULL,'Father'),(6,'DEMO/2026/0005',NULL,NULL,NULL,'ADJEI Yaw','2023-09-19','Male',NULL,4,6,'active',NULL,NULL,'Mr./Mrs. Adjei','0278680923',NULL,NULL,NULL,NULL,NULL,'2026-10-16 11:56:34','2026-10-16 11:56:34',NULL,NULL,'Mother'),(7,'DEMO/2026/0006',NULL,NULL,NULL,'AGYEMAN Kojo','2022-12-02','Male',NULL,4,6,'active',NULL,NULL,'Mr./Mrs. Agyeman','0295408751',NULL,NULL,NULL,NULL,NULL,'2026-10-16 11:56:34','2026-10-16 11:56:34',NULL,NULL,'Mother'),(8,'DEMO/2026/0007',NULL,NULL,NULL,'FRIMPONG Kofi','2023-03-04','Male',NULL,4,6,'active',NULL,NULL,'Mr./Mrs. Frimpong','0292639940',NULL,NULL,NULL,NULL,NULL,'2026-10-16 11:56:34','2026-10-16 11:56:34',NULL,NULL,'Mother'),(9,'DEMO/2026/0008',NULL,NULL,NULL,'ADJEI Akua','2023-03-15','Female',NULL,4,6,'active',NULL,NULL,'Mr./Mrs. Adjei','0282270601',NULL,NULL,NULL,NULL,NULL,'2026-10-16 11:56:34','2026-10-16 11:56:34',NULL,NULL,'Father'),(10,'DEMO/2026/0009',NULL,NULL,NULL,'ASANTE Selorm','2023-04-06','Male',NULL,4,6,'active',NULL,NULL,'Mr./Mrs. Asante','0246597033',NULL,NULL,NULL,NULL,NULL,'2026-10-16 11:56:34','2026-10-16 11:56:34',NULL,NULL,'Father'),(11,'DEMO/2026/0010',NULL,NULL,NULL,'BADU Afia','2023-02-26','Female',NULL,4,6,'active',NULL,NULL,'Mr./Mrs. Badu','0292185128',NULL,NULL,NULL,NULL,NULL,'2026-10-16 11:56:34','2026-10-16 11:56:34',NULL,NULL,'Mother'),(12,'DEMO/2026/0011',NULL,NULL,NULL,'OSEI Naa','2023-03-27','Female',NULL,4,6,'active',NULL,NULL,'Mr./Mrs. Osei','0209040289',NULL,NULL,NULL,NULL,NULL,'2026-10-16 11:56:34','2026-10-16 11:56:34',NULL,NULL,'Father'),(13,'DEMO/2026/0012',NULL,NULL,NULL,'FRIMPONG Ama','2022-07-29','Female',NULL,5,7,'active',NULL,NULL,'Mr./Mrs. Frimpong','0255432034',NULL,NULL,NULL,NULL,NULL,'2026-10-16 11:56:34','2026-10-16 11:56:34',NULL,NULL,'Father'),(14,'DEMO/2026/0013',NULL,NULL,NULL,'SARPONG Adwoa','2022-10-13','Female',NULL,5,7,'active',NULL,NULL,'Mr./Mrs. Sarpong','0295411401',NULL,NULL,NULL,NULL,NULL,'2026-10-16 11:56:35','2026-10-16 11:56:35',NULL,NULL,'Father'),(15,'DEMO/2026/0014',NULL,NULL,NULL,'SARPONG Kwabena','2022-09-19','Male',NULL,5,7,'active',NULL,NULL,'Mr./Mrs. Sarpong','0281699158',NULL,NULL,NULL,NULL,NULL,'2026-10-16 11:56:35','2026-10-16 11:56:35',NULL,NULL,'Father'),(16,'DEMO/2026/0015',NULL,NULL,NULL,'FRIMPONG Yaw','2022-09-17','Male',NULL,5,7,'active',NULL,NULL,'Mr./Mrs. Frimpong','0251605772',NULL,NULL,NULL,NULL,NULL,'2026-10-16 11:56:35','2026-10-16 11:56:35',NULL,NULL,'Father'),(17,'DEMO/2026/0016',NULL,NULL,NULL,'NKRUMAH Adwoa','2021-10-26','Female',NULL,5,7,'active',NULL,NULL,'Mr./Mrs. Nkrumah','0296944450',NULL,NULL,NULL,NULL,NULL,'2026-10-16 11:56:35','2026-10-16 11:56:35',NULL,NULL,'Mother'),(18,'DEMO/2026/0017',NULL,NULL,NULL,'AMOAH Yaw','2021-12-08','Male',NULL,5,7,'active',NULL,NULL,'Mr./Mrs. Amoah','0266471841',NULL,NULL,NULL,NULL,NULL,'2026-10-16 11:56:35','2026-10-16 11:56:35',NULL,NULL,'Mother'),(19,'DEMO/2026/0018',NULL,NULL,NULL,'BOATENG Kweku','2022-02-16','Male',NULL,5,7,'active',NULL,NULL,'Mr./Mrs. Boateng','0258595233',NULL,NULL,NULL,NULL,NULL,'2026-10-16 11:56:35','2026-10-16 11:56:35',NULL,NULL,'Mother'),(20,'DEMO/2026/0019',NULL,NULL,NULL,'TETTEH Kwame','2022-02-16','Male',NULL,5,7,'active',NULL,NULL,'Mr./Mrs. Tetteh','0255400243',NULL,NULL,NULL,NULL,NULL,'2026-10-16 11:56:35','2026-10-16 11:56:35',NULL,NULL,'Mother'),(21,'DEMO/2026/0020',NULL,NULL,NULL,'OWUSU Yaw','2022-08-01','Male',NULL,5,7,'active',NULL,NULL,'Mr./Mrs. Owusu','0236857922',NULL,NULL,NULL,NULL,NULL,'2026-10-16 11:56:35','2026-10-16 11:56:35',NULL,NULL,'Father'),(22,'DEMO/2026/0021',NULL,NULL,NULL,'ANSAH Abena','2021-03-05','Female',NULL,6,8,'active',NULL,NULL,'Mr./Mrs. Ansah','0284226215',NULL,NULL,NULL,NULL,NULL,'2026-10-16 11:56:35','2026-10-16 11:56:35',NULL,NULL,'Father'),(23,'DEMO/2026/0022',NULL,NULL,NULL,'AGYEMAN Selorm','2021-05-14','Male',NULL,6,8,'active',NULL,NULL,'Mr./Mrs. Agyeman','0233089173',NULL,NULL,NULL,NULL,NULL,'2026-10-16 11:56:35','2026-10-16 11:56:35',NULL,NULL,'Mother'),(24,'DEMO/2026/0023',NULL,NULL,NULL,'ASANTE Efua','2021-03-27','Female',NULL,6,8,'active',NULL,NULL,'Mr./Mrs. Asante','0257079650',NULL,NULL,NULL,NULL,NULL,'2026-10-16 11:56:35','2026-10-16 11:56:35',NULL,NULL,'Father'),(25,'DEMO/2026/0024',NULL,NULL,NULL,'DARKO Efua','2021-01-16','Female',NULL,6,8,'active',NULL,NULL,'Mr./Mrs. Darko','0292890963',NULL,NULL,NULL,NULL,NULL,'2026-10-16 11:56:35','2026-10-16 11:56:35',NULL,NULL,'Father'),(26,'DEMO/2026/0025',NULL,NULL,NULL,'ASANTE Yaw','2020-12-27','Male',NULL,6,8,'active',NULL,NULL,'Mr./Mrs. Asante','0279178948',NULL,NULL,NULL,NULL,NULL,'2026-10-16 11:56:35','2026-10-16 11:56:35',NULL,NULL,'Mother'),(27,'DEMO/2026/0026',NULL,NULL,NULL,'DARKO Kwame','2021-06-30','Male',NULL,6,8,'active',NULL,NULL,'Mr./Mrs. Darko','0244176896',NULL,NULL,NULL,NULL,NULL,'2026-10-16 11:56:35','2026-10-16 11:56:35',NULL,NULL,'Mother'),(28,'DEMO/2026/0027',NULL,NULL,NULL,'TETTEH Kweku','2021-06-14','Male',NULL,6,8,'active',NULL,NULL,'Mr./Mrs. Tetteh','0243965887',NULL,NULL,NULL,NULL,NULL,'2026-10-16 11:56:35','2026-10-16 11:56:35',NULL,NULL,'Mother'),(29,'DEMO/2026/0028',NULL,NULL,NULL,'DARKO Selorm','2020-12-30','Male',NULL,6,8,'active',NULL,NULL,'Mr./Mrs. Darko','0212155929',NULL,NULL,NULL,NULL,NULL,'2026-10-16 11:56:35','2026-10-16 11:56:35',NULL,NULL,'Mother'),(30,'DEMO/2026/0029',NULL,NULL,NULL,'SARPONG Ama','2021-09-18','Female',NULL,6,8,'active',NULL,NULL,'Mr./Mrs. Sarpong','0217328277',NULL,NULL,NULL,NULL,NULL,'2026-10-16 11:56:35','2026-10-16 11:56:35',NULL,NULL,'Mother'),(31,'DEMO/2026/0030',NULL,NULL,NULL,'SARPONG Yaw','2020-02-03','Male',NULL,7,9,'active',NULL,NULL,'Mr./Mrs. Sarpong','0264679102',NULL,NULL,NULL,NULL,NULL,'2026-10-16 11:56:35','2026-10-16 11:56:35',NULL,NULL,'Mother'),(32,'DEMO/2026/0031',NULL,NULL,NULL,'ADDO Ama','2020-06-11','Female',NULL,7,9,'active',NULL,NULL,'Mr./Mrs. Addo','0252908887',NULL,NULL,NULL,NULL,NULL,'2026-10-16 11:56:35','2026-10-16 11:56:35',NULL,NULL,'Mother'),(33,'DEMO/2026/0032',NULL,NULL,NULL,'AGYEMAN Nii','2019-12-15','Male',NULL,7,9,'active',NULL,NULL,'Mr./Mrs. Agyeman','0223896090',NULL,NULL,NULL,NULL,NULL,'2026-10-16 11:56:35','2026-10-16 11:56:35',NULL,NULL,'Mother'),(34,'DEMO/2026/0033',NULL,NULL,NULL,'BADU Akua','2020-09-01','Female',NULL,7,9,'active',NULL,NULL,'Mr./Mrs. Badu','0223793629',NULL,NULL,NULL,NULL,NULL,'2026-10-16 11:56:35','2026-10-16 11:56:35',NULL,NULL,'Father'),(35,'DEMO/2026/0034',NULL,NULL,NULL,'DARKO Kwame','2020-03-05','Male',NULL,7,9,'active',NULL,NULL,'Mr./Mrs. Darko','0261776793',NULL,NULL,NULL,NULL,NULL,'2026-10-16 11:56:35','2026-10-16 11:56:35',NULL,NULL,'Mother'),(36,'DEMO/2026/0035',NULL,NULL,NULL,'TETTEH Nii','2019-11-11','Male',NULL,7,9,'active',NULL,NULL,'Mr./Mrs. Tetteh','0275556721',NULL,NULL,NULL,NULL,NULL,'2026-10-16 11:56:35','2026-10-16 11:56:35',NULL,NULL,'Mother'),(37,'DEMO/2026/0036',NULL,NULL,NULL,'ANSAH Akua','2020-09-21','Female',NULL,7,9,'active',NULL,NULL,'Mr./Mrs. Ansah','0244783604',NULL,NULL,NULL,NULL,NULL,'2026-10-16 11:56:35','2026-10-16 11:56:35',NULL,NULL,'Father'),(38,'DEMO/2026/0037',NULL,NULL,NULL,'DARKO Esi','2020-06-07','Female',NULL,7,9,'active',NULL,NULL,'Mr./Mrs. Darko','0271591828',NULL,NULL,NULL,NULL,NULL,'2026-10-16 11:56:35','2026-10-16 11:56:35',NULL,NULL,'Father'),(39,'DEMO/2026/0038',NULL,NULL,NULL,'APPIAH Akua','2020-09-15','Female',NULL,7,9,'active',NULL,NULL,'Mr./Mrs. Appiah','0254127158',NULL,NULL,NULL,NULL,NULL,'2026-10-16 11:56:35','2026-10-16 11:56:35',NULL,NULL,'Father'),(40,'DEMO/2026/0039',NULL,NULL,NULL,'DARKO Naa','2019-05-24','Female',NULL,8,10,'active',NULL,NULL,'Mr./Mrs. Darko','0274994792',NULL,NULL,NULL,NULL,NULL,'2026-10-16 11:56:35','2026-10-16 11:56:35',NULL,NULL,'Mother'),(41,'DEMO/2026/0040',NULL,NULL,NULL,'MENSAH Yaw','2019-06-09','Male',NULL,8,10,'active',NULL,NULL,'Mr./Mrs. Mensah','0206867166',NULL,NULL,NULL,NULL,NULL,'2026-10-16 11:56:35','2026-10-16 11:56:35',NULL,NULL,'Father'),(42,'DEMO/2026/0041',NULL,NULL,NULL,'ANSAH Efua','2018-12-08','Female',NULL,8,10,'active',NULL,NULL,'Mr./Mrs. Ansah','0295724315',NULL,NULL,NULL,NULL,NULL,'2026-10-16 11:56:35','2026-10-16 11:56:35',NULL,NULL,'Mother'),(43,'DEMO/2026/0042',NULL,NULL,NULL,'OSEI Dzifa','2019-08-15','Female',NULL,8,10,'active',NULL,NULL,'Mr./Mrs. Osei','0284233708',NULL,NULL,NULL,NULL,NULL,'2026-10-16 11:56:35','2026-10-16 11:56:35',NULL,NULL,'Mother'),(44,'DEMO/2026/0043',NULL,NULL,NULL,'BADU Kwabena','2019-01-03','Male',NULL,8,10,'active',NULL,NULL,'Mr./Mrs. Badu','0276410134',NULL,NULL,NULL,NULL,NULL,'2026-10-16 11:56:35','2026-10-16 11:56:35',NULL,NULL,'Mother'),(45,'DEMO/2026/0044',NULL,NULL,NULL,'OSEI Kojo','2018-10-23','Male',NULL,8,10,'active',NULL,NULL,'Mr./Mrs. Osei','0274179979',NULL,NULL,NULL,NULL,NULL,'2026-10-16 11:56:35','2026-10-16 11:56:35',NULL,NULL,'Father'),(46,'DEMO/2026/0045',NULL,NULL,NULL,'AGYEMAN Kwesi','2019-09-13','Male',NULL,8,10,'active',NULL,NULL,'Mr./Mrs. Agyeman','0233723970',NULL,NULL,NULL,NULL,NULL,'2026-10-16 11:56:35','2026-10-16 11:56:35',NULL,NULL,'Father'),(47,'DEMO/2026/0046',NULL,NULL,NULL,'QUAYE Yaw','2019-03-22','Male',NULL,8,10,'active',NULL,NULL,'Mr./Mrs. Quaye','0229867166',NULL,NULL,NULL,NULL,NULL,'2026-10-16 11:56:35','2026-10-16 11:56:35',NULL,NULL,'Mother'),(48,'DEMO/2026/0047',NULL,NULL,NULL,'QUAYE Naa','2019-05-07','Female',NULL,8,10,'active',NULL,NULL,'Mr./Mrs. Quaye','0269280051',NULL,NULL,NULL,NULL,NULL,'2026-10-16 11:56:35','2026-10-16 11:56:35',NULL,NULL,'Father'),(49,'DEMO/2026/0048',NULL,NULL,NULL,'QUAYE Kwesi','2017-11-10','Male',NULL,9,11,'active',NULL,NULL,'Mr./Mrs. Quaye','0234209876',NULL,NULL,NULL,NULL,NULL,'2026-10-16 11:56:35','2026-10-16 11:56:35',NULL,NULL,'Father'),(50,'DEMO/2026/0049',NULL,NULL,NULL,'APPIAH Adwoa','2018-01-27','Female',NULL,9,11,'active',NULL,NULL,'Mr./Mrs. Appiah','0217117432',NULL,NULL,NULL,NULL,NULL,'2026-10-16 11:56:35','2026-10-16 11:56:35',NULL,NULL,'Father'),(51,'DEMO/2026/0050',NULL,NULL,NULL,'QUAYE Adwoa','2018-03-06','Female',NULL,9,11,'active',NULL,NULL,'Mr./Mrs. Quaye','0262432312',NULL,NULL,NULL,NULL,NULL,'2026-10-16 11:56:35','2026-10-16 11:56:35',NULL,NULL,'Mother'),(52,'DEMO/2026/0051',NULL,NULL,NULL,'ADDO Efua','2018-02-07','Female',NULL,9,11,'active',NULL,NULL,'Mr./Mrs. Addo','0282533352',NULL,NULL,NULL,NULL,NULL,'2026-10-16 11:56:35','2026-10-16 11:56:35',NULL,NULL,'Father'),(53,'DEMO/2026/0052',NULL,NULL,NULL,'DARKO Kwabena','2018-04-23','Male',NULL,9,11,'active',NULL,NULL,'Mr./Mrs. Darko','0248551756',NULL,NULL,NULL,NULL,NULL,'2026-10-16 11:56:35','2026-10-16 11:56:35',NULL,NULL,'Father'),(54,'DEMO/2026/0053',NULL,NULL,NULL,'QUAYE Abena','2017-11-11','Female',NULL,9,11,'active',NULL,NULL,'Mr./Mrs. Quaye','0276852303',NULL,NULL,NULL,NULL,NULL,'2026-10-16 11:56:35','2026-10-16 11:56:35',NULL,NULL,'Mother'),(55,'DEMO/2026/0054',NULL,NULL,NULL,'QUAYE Kofi','2018-10-06','Male',NULL,9,11,'active',NULL,NULL,'Mr./Mrs. Quaye','0235589901',NULL,NULL,NULL,NULL,NULL,'2026-10-16 11:56:35','2026-10-16 11:56:35',NULL,NULL,'Mother'),(56,'DEMO/2026/0055',NULL,NULL,NULL,'FRIMPONG Akua','2018-06-25','Female',NULL,9,11,'active',NULL,NULL,'Mr./Mrs. Frimpong','0283992538',NULL,NULL,NULL,NULL,NULL,'2026-10-16 11:56:35','2026-10-16 11:56:35',NULL,NULL,'Mother'),(57,'DEMO/2026/0056',NULL,NULL,NULL,'AMOAH Akosua','2018-08-20','Female',NULL,9,11,'active',NULL,NULL,'Mr./Mrs. Amoah','0291883055',NULL,NULL,NULL,NULL,NULL,'2026-10-16 11:56:35','2026-10-16 11:56:35',NULL,NULL,'Mother'),(58,'DEMO/2026/0057',NULL,NULL,NULL,'ADDO Akosua','2017-01-13','Female',NULL,10,12,'active',NULL,NULL,'Mr./Mrs. Addo','0239370231',NULL,NULL,NULL,NULL,NULL,'2026-10-16 11:56:35','2026-10-16 11:56:35',NULL,NULL,'Father'),(59,'DEMO/2026/0058',NULL,NULL,NULL,'SARPONG Ama','2017-07-10','Female',NULL,10,12,'active',NULL,NULL,'Mr./Mrs. Sarpong','0294426244',NULL,NULL,NULL,NULL,NULL,'2026-10-16 11:56:35','2026-10-16 11:56:35',NULL,NULL,'Mother'),(60,'DEMO/2026/0059',NULL,NULL,NULL,'OWUSU Fiifi','2016-12-08','Male',NULL,10,12,'active',NULL,NULL,'Mr./Mrs. Owusu','0255008775',NULL,NULL,NULL,NULL,NULL,'2026-10-16 11:56:35','2026-10-16 11:56:35',NULL,NULL,'Mother'),(61,'DEMO/2026/0060',NULL,NULL,NULL,'MENSAH Abena','2017-02-27','Female',NULL,10,12,'active',NULL,NULL,'Mr./Mrs. Mensah','0262316139',NULL,NULL,NULL,NULL,NULL,'2026-10-16 11:56:35','2026-10-16 11:56:35',NULL,NULL,'Mother'),(62,'DEMO/2026/0061',NULL,NULL,NULL,'ADJEI Ama','2017-05-06','Female',NULL,10,12,'active',NULL,NULL,'Mr./Mrs. Adjei','0253563694',NULL,NULL,NULL,NULL,NULL,'2026-10-16 11:56:35','2026-10-16 11:56:35',NULL,NULL,'Father'),(63,'DEMO/2026/0062',NULL,NULL,NULL,'OWUSU Dzifa','2017-09-10','Female',NULL,10,12,'active',NULL,NULL,'Mr./Mrs. Owusu','0232114556',NULL,NULL,NULL,NULL,NULL,'2026-10-16 11:56:35','2026-10-16 11:56:35',NULL,NULL,'Father'),(64,'DEMO/2026/0063',NULL,NULL,NULL,'TETTEH Esi','2016-11-03','Female',NULL,10,12,'active',NULL,NULL,'Mr./Mrs. Tetteh','0204395640',NULL,NULL,NULL,NULL,NULL,'2026-10-16 11:56:35','2026-10-16 11:56:35',NULL,NULL,'Mother'),(65,'DEMO/2026/0064',NULL,NULL,NULL,'SARPONG Kwesi','2017-08-22','Male',NULL,10,12,'active',NULL,NULL,'Mr./Mrs. Sarpong','0249444532',NULL,NULL,NULL,NULL,NULL,'2026-10-16 11:56:35','2026-10-16 11:56:35',NULL,NULL,'Father'),(66,'DEMO/2026/0065',NULL,NULL,NULL,'ADJEI Kofi','2016-11-07','Male',NULL,10,12,'active',NULL,NULL,'Mr./Mrs. Adjei','0245338331',NULL,NULL,NULL,NULL,NULL,'2026-10-16 11:56:35','2026-10-16 11:56:35',NULL,NULL,'Mother'),(67,'DEMO/2026/0066',NULL,NULL,NULL,'AGYEMAN Kojo','2016-07-21','Male',NULL,11,13,'active',NULL,NULL,'Mr./Mrs. Agyeman','0234182446',NULL,NULL,NULL,NULL,NULL,'2026-10-16 11:56:35','2026-10-16 11:56:35',NULL,NULL,'Mother'),(68,'DEMO/2026/0067',NULL,NULL,NULL,'SARPONG Selorm','2015-11-08','Male',NULL,11,13,'active',NULL,NULL,'Mr./Mrs. Sarpong','0279744107',NULL,NULL,NULL,NULL,NULL,'2026-10-16 11:56:35','2026-10-16 11:56:35',NULL,NULL,'Father'),(69,'DEMO/2026/0068',NULL,NULL,NULL,'OWUSU Fiifi','2016-04-25','Male',NULL,11,13,'active',NULL,NULL,'Mr./Mrs. Owusu','0246792138',NULL,NULL,NULL,NULL,NULL,'2026-10-16 11:56:35','2026-10-16 11:56:35',NULL,NULL,'Father'),(70,'DEMO/2026/0069',NULL,NULL,NULL,'QUAYE Dzifa','2016-03-25','Female',NULL,11,13,'active',NULL,NULL,'Mr./Mrs. Quaye','0202962342',NULL,NULL,NULL,NULL,NULL,'2026-10-16 11:56:35','2026-10-16 11:56:35',NULL,NULL,'Mother'),(71,'DEMO/2026/0070',NULL,NULL,NULL,'ANSAH Nii','2016-06-25','Male',NULL,11,13,'active',NULL,NULL,'Mr./Mrs. Ansah','0252093052',NULL,NULL,NULL,NULL,NULL,'2026-10-16 11:56:35','2026-10-16 11:56:35',NULL,NULL,'Mother'),(72,'DEMO/2026/0071',NULL,NULL,NULL,'DARKO Kwame','2015-11-22','Male',NULL,11,13,'active',NULL,NULL,'Mr./Mrs. Darko','0245652398',NULL,NULL,NULL,NULL,NULL,'2026-10-16 11:56:35','2026-10-16 11:56:35',NULL,NULL,'Father'),(73,'DEMO/2026/0072',NULL,NULL,NULL,'OSEI Esi','2016-03-27','Female',NULL,11,13,'active',NULL,NULL,'Mr./Mrs. Osei','0266974298',NULL,NULL,NULL,NULL,NULL,'2026-10-16 11:56:35','2026-10-16 11:56:35',NULL,NULL,'Father'),(74,'DEMO/2026/0073',NULL,NULL,NULL,'OWUSU Esi','2016-09-09','Female',NULL,11,13,'active',NULL,NULL,'Mr./Mrs. Owusu','0296739066',NULL,NULL,NULL,NULL,NULL,'2026-10-16 11:56:35','2026-10-16 11:56:35',NULL,NULL,'Mother'),(75,'DEMO/2026/0074',NULL,NULL,NULL,'APPIAH Efua','2016-05-13','Female',NULL,11,13,'active',NULL,NULL,'Mr./Mrs. Appiah','0267389917',NULL,NULL,NULL,NULL,NULL,'2026-10-16 11:56:35','2026-10-16 11:56:35',NULL,NULL,'Father'),(76,'DEMO/2026/0075',NULL,NULL,NULL,'ADJEI Afia','2014-12-11','Female',NULL,12,14,'active',NULL,NULL,'Mr./Mrs. Adjei','0293934613',NULL,NULL,NULL,NULL,NULL,'2026-10-16 11:56:35','2026-10-16 11:56:35',NULL,NULL,'Father'),(77,'DEMO/2026/0076',NULL,NULL,NULL,'MENSAH Kofi','2015-06-09','Male',NULL,12,14,'active',NULL,NULL,'Mr./Mrs. Mensah','0215295642',NULL,NULL,NULL,NULL,NULL,'2026-10-16 11:56:35','2026-10-16 11:56:35',NULL,NULL,'Father'),(78,'DEMO/2026/0077',NULL,NULL,NULL,'DARKO Abena','2015-07-05','Female',NULL,12,14,'active',NULL,NULL,'Mr./Mrs. Darko','0295199585',NULL,NULL,NULL,NULL,NULL,'2026-10-16 11:56:35','2026-10-16 11:56:35',NULL,NULL,'Mother'),(79,'DEMO/2026/0078',NULL,NULL,NULL,'BOATENG Kwesi','2015-04-13','Male',NULL,12,14,'active',NULL,NULL,'Mr./Mrs. Boateng','0248378283',NULL,NULL,NULL,NULL,NULL,'2026-10-16 11:56:35','2026-10-16 11:56:35',NULL,NULL,'Mother'),(80,'DEMO/2026/0079',NULL,NULL,NULL,'NKRUMAH Esi','2015-08-27','Female',NULL,12,14,'active',NULL,NULL,'Mr./Mrs. Nkrumah','0295457556',NULL,NULL,NULL,NULL,NULL,'2026-10-16 11:56:35','2026-10-16 11:56:35',NULL,NULL,'Mother'),(81,'DEMO/2026/0080',NULL,NULL,NULL,'MENSAH Ama','2015-09-14','Female',NULL,12,14,'active',NULL,NULL,'Mr./Mrs. Mensah','0204309701',NULL,NULL,NULL,NULL,NULL,'2026-10-16 11:56:35','2026-10-16 11:56:35',NULL,NULL,'Mother'),(82,'DEMO/2026/0081',NULL,NULL,NULL,'MENSAH Yaw','2015-02-27','Male',NULL,12,14,'active',NULL,NULL,'Mr./Mrs. Mensah','0224444447',NULL,NULL,NULL,NULL,NULL,'2026-10-16 11:56:35','2026-10-16 11:56:35',NULL,NULL,'Father'),(83,'DEMO/2026/0082',NULL,NULL,NULL,'QUAYE Nii','2015-07-21','Male',NULL,12,14,'active',NULL,NULL,'Mr./Mrs. Quaye','0274008470',NULL,NULL,NULL,NULL,NULL,'2026-10-16 11:56:35','2026-10-16 11:56:35',NULL,NULL,'Mother'),(84,'DEMO/2026/0083',NULL,NULL,NULL,'SARPONG Yaw','2014-11-21','Male',NULL,12,14,'active',NULL,NULL,'Mr./Mrs. Sarpong','0256120781',NULL,NULL,NULL,NULL,NULL,'2026-10-16 11:56:35','2026-10-16 11:56:35',NULL,NULL,'Mother'),(85,'DEMO/2026/0084',NULL,NULL,NULL,'APPIAH Kofi','2014-10-15','Male',NULL,13,15,'active',NULL,NULL,'Mr./Mrs. Appiah','0288678221',NULL,NULL,NULL,NULL,NULL,'2026-10-16 11:56:35','2026-10-16 11:56:35',NULL,NULL,'Father'),(86,'DEMO/2026/0085',NULL,NULL,NULL,'AMOAH Adwoa','2014-08-31','Female',NULL,13,15,'active',NULL,NULL,'Mr./Mrs. Amoah','0213917682',NULL,NULL,NULL,NULL,NULL,'2026-10-16 11:56:35','2026-10-16 11:56:35',NULL,NULL,'Father'),(87,'DEMO/2026/0086',NULL,NULL,NULL,'MENSAH Naa','2014-06-21','Female',NULL,13,15,'active',NULL,NULL,'Mr./Mrs. Mensah','0262712639',NULL,NULL,NULL,NULL,NULL,'2026-10-16 11:56:35','2026-10-16 11:56:35',NULL,NULL,'Father'),(88,'DEMO/2026/0087',NULL,NULL,NULL,'APPIAH Afia','2014-08-17','Female',NULL,13,15,'active',NULL,NULL,'Mr./Mrs. Appiah','0219052592',NULL,NULL,NULL,NULL,NULL,'2026-10-16 11:56:35','2026-10-16 11:56:35',NULL,NULL,'Mother'),(89,'DEMO/2026/0088',NULL,NULL,NULL,'ADDO Kofi','2014-09-16','Male',NULL,13,15,'active',NULL,NULL,'Mr./Mrs. Addo','0204776984',NULL,NULL,NULL,NULL,NULL,'2026-10-16 11:56:35','2026-10-16 11:56:35',NULL,NULL,'Father'),(90,'DEMO/2026/0089',NULL,NULL,NULL,'ADJEI Abena','2014-01-12','Female',NULL,13,15,'active',NULL,NULL,'Mr./Mrs. Adjei','0249080516',NULL,NULL,NULL,NULL,NULL,'2026-10-16 11:56:35','2026-10-16 11:56:35',NULL,NULL,'Mother'),(91,'DEMO/2026/0090',NULL,NULL,NULL,'DARKO Kweku','2014-06-08','Male',NULL,13,15,'active',NULL,NULL,'Mr./Mrs. Darko','0256652701',NULL,NULL,NULL,NULL,NULL,'2026-10-16 11:56:35','2026-10-16 11:56:35',NULL,NULL,'Father'),(92,'DEMO/2026/0091',NULL,NULL,NULL,'ADJEI Adwoa','2014-08-17','Female',NULL,13,15,'active',NULL,NULL,'Mr./Mrs. Adjei','0243855853',NULL,NULL,NULL,NULL,NULL,'2026-10-16 11:56:35','2026-10-16 11:56:35',NULL,NULL,'Father'),(93,'DEMO/2026/0092',NULL,NULL,NULL,'FRIMPONG Kojo','2014-03-24','Male',NULL,13,15,'active',NULL,NULL,'Mr./Mrs. Frimpong','0292266607',NULL,NULL,NULL,NULL,NULL,'2026-10-16 11:56:35','2026-10-16 11:56:35',NULL,NULL,'Mother'),(94,'DEMO/2026/0093',NULL,NULL,NULL,'APPIAH Nii','2013-01-31','Male',NULL,14,16,'active',NULL,NULL,'Mr./Mrs. Appiah','0231252355',NULL,NULL,NULL,NULL,NULL,'2026-10-16 11:56:35','2026-10-16 11:56:35',NULL,NULL,'Mother'),(95,'DEMO/2026/0094',NULL,NULL,NULL,'ADJEI Fiifi','2013-01-02','Male',NULL,14,16,'active',NULL,NULL,'Mr./Mrs. Adjei','0246647462',NULL,NULL,NULL,NULL,NULL,'2026-10-16 11:56:35','2026-10-16 11:56:35',NULL,NULL,'Mother'),(96,'DEMO/2026/0095',NULL,NULL,NULL,'ADJEI Kwabena','2013-04-14','Male',NULL,14,16,'active',NULL,NULL,'Mr./Mrs. Adjei','0229435156',NULL,NULL,NULL,NULL,NULL,'2026-10-16 11:56:35','2026-10-16 11:56:35',NULL,NULL,'Father'),(97,'DEMO/2026/0096',NULL,NULL,NULL,'TETTEH Ama','2013-07-09','Female',NULL,14,16,'active',NULL,NULL,'Mr./Mrs. Tetteh','0226031628',NULL,NULL,NULL,NULL,NULL,'2026-10-16 11:56:35','2026-10-16 11:56:35',NULL,NULL,'Father'),(98,'DEMO/2026/0097',NULL,NULL,NULL,'ASANTE Esi','2012-12-29','Female',NULL,14,16,'active',NULL,NULL,'Mr./Mrs. Asante','0248378621',NULL,NULL,NULL,NULL,NULL,'2026-10-16 11:56:36','2026-10-16 11:56:36',NULL,NULL,'Mother'),(99,'DEMO/2026/0098',NULL,NULL,NULL,'OWUSU Kojo','2013-05-07','Male',NULL,14,16,'active',NULL,NULL,'Mr./Mrs. Owusu','0204066362',NULL,NULL,NULL,NULL,NULL,'2026-10-16 11:56:36','2026-10-16 11:56:36',NULL,NULL,'Father'),(100,'DEMO/2026/0099',NULL,NULL,NULL,'BADU Akua','2013-06-29','Female',NULL,14,16,'active',NULL,NULL,'Mr./Mrs. Badu','0287926666',NULL,NULL,NULL,NULL,NULL,'2026-10-16 11:56:36','2026-10-16 11:56:36',NULL,NULL,'Mother'),(101,'DEMO/2026/0100',NULL,NULL,NULL,'ANSAH Naa','2013-05-15','Female',NULL,14,16,'active',NULL,NULL,'Mr./Mrs. Ansah','0206487275',NULL,NULL,NULL,NULL,NULL,'2026-10-16 11:56:36','2026-10-16 11:56:36',NULL,NULL,'Father'),(102,'DEMO/2026/0101',NULL,NULL,NULL,'APPIAH Abena','2013-04-12','Female',NULL,14,16,'active',NULL,NULL,'Mr./Mrs. Appiah','0232637935',NULL,NULL,NULL,NULL,NULL,'2026-10-16 11:56:36','2026-10-16 11:56:36',NULL,NULL,'Father');
/*!40000 ALTER TABLE `students` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `subject_programme`
--

DROP TABLE IF EXISTS `subject_programme`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `subject_programme` (
  `subject_id` bigint(20) unsigned NOT NULL,
  `programme_id` bigint(20) unsigned NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`subject_id`,`programme_id`),
  KEY `subject_programme_programme_id_foreign` (`programme_id`),
  CONSTRAINT `subject_programme_programme_id_foreign` FOREIGN KEY (`programme_id`) REFERENCES `programmes` (`id`) ON DELETE CASCADE,
  CONSTRAINT `subject_programme_subject_id_foreign` FOREIGN KEY (`subject_id`) REFERENCES `subjects` (`id`) ON DELETE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `subject_programme`
--

LOCK TABLES `subject_programme` WRITE;
/*!40000 ALTER TABLE `subject_programme` DISABLE KEYS */;
INSERT INTO `subject_programme` VALUES (2,1,NULL,NULL),(2,2,NULL,NULL),(2,3,NULL,NULL),(2,4,NULL,NULL),(2,5,NULL,NULL),(2,6,NULL,NULL);
/*!40000 ALTER TABLE `subject_programme` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `subject_teacher`
--

DROP TABLE IF EXISTS `subject_teacher`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `subject_teacher` (
  `id` bigint(20) unsigned NOT NULL AUTO_INCREMENT,
  `subject_id` bigint(20) unsigned NOT NULL,
  `teacher_id` bigint(20) unsigned NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `subject_teacher_subject_id_teacher_id_unique` (`subject_id`,`teacher_id`),
  KEY `subject_teacher_teacher_id_foreign` (`teacher_id`),
  CONSTRAINT `subject_teacher_subject_id_foreign` FOREIGN KEY (`subject_id`) REFERENCES `subjects` (`id`) ON DELETE CASCADE,
  CONSTRAINT `subject_teacher_teacher_id_foreign` FOREIGN KEY (`teacher_id`) REFERENCES `teachers` (`id`) ON DELETE CASCADE
) ENGINE=InnoDB AUTO_INCREMENT=100 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `subject_teacher`
--

LOCK TABLES `subject_teacher` WRITE;
/*!40000 ALTER TABLE `subject_teacher` DISABLE KEYS */;
INSERT INTO `subject_teacher` VALUES (2,2,1,NULL,NULL),(3,169,13,NULL,NULL),(4,170,13,NULL,NULL),(5,164,13,NULL,NULL),(6,96,14,NULL,NULL),(7,102,14,NULL,NULL),(8,129,14,NULL,NULL),(9,111,14,NULL,NULL),(10,88,14,NULL,NULL),(11,147,14,NULL,NULL),(12,138,14,NULL,NULL),(13,120,14,NULL,NULL),(14,160,16,NULL,NULL),(15,97,16,NULL,NULL),(16,103,16,NULL,NULL),(17,154,16,NULL,NULL),(18,130,16,NULL,NULL),(19,151,16,NULL,NULL),(20,112,16,NULL,NULL),(21,89,16,NULL,NULL),(22,148,16,NULL,NULL),(23,139,16,NULL,NULL),(24,121,16,NULL,NULL),(47,95,17,NULL,NULL),(48,101,17,NULL,NULL),(49,128,17,NULL,NULL),(50,110,17,NULL,NULL),(51,87,17,NULL,NULL),(52,146,17,NULL,NULL),(53,137,17,NULL,NULL),(54,119,17,NULL,NULL),(55,92,18,NULL,NULL),(56,80,18,NULL,NULL),(57,82,18,NULL,NULL),(58,84,18,NULL,NULL),(59,92,19,NULL,NULL),(60,80,19,NULL,NULL),(61,82,19,NULL,NULL),(62,84,19,NULL,NULL),(63,163,20,NULL,NULL),(64,115,20,NULL,NULL),(65,124,20,NULL,NULL),(66,164,20,NULL,NULL),(67,116,20,NULL,NULL),(68,125,20,NULL,NULL),(69,93,21,NULL,NULL),(70,81,21,NULL,NULL),(71,83,21,NULL,NULL),(72,85,21,NULL,NULL),(73,161,22,NULL,NULL),(74,98,22,NULL,NULL),(75,104,22,NULL,NULL),(76,155,22,NULL,NULL),(77,131,22,NULL,NULL),(78,152,22,NULL,NULL),(79,113,22,NULL,NULL),(80,90,22,NULL,NULL),(81,149,22,NULL,NULL),(82,140,22,NULL,NULL),(83,122,22,NULL,NULL),(84,94,15,NULL,NULL),(85,100,15,NULL,NULL),(86,127,15,NULL,NULL),(87,109,15,NULL,NULL),(88,86,15,NULL,NULL),(89,145,15,NULL,NULL),(90,136,15,NULL,NULL),(91,118,15,NULL,NULL),(92,151,23,NULL,NULL),(93,139,23,NULL,NULL),(94,152,23,NULL,NULL),(95,140,23,NULL,NULL),(96,153,23,NULL,NULL),(97,141,23,NULL,NULL),(98,142,23,NULL,NULL),(99,176,23,NULL,NULL);
/*!40000 ALTER TABLE `subject_teacher` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `subjects`
--

DROP TABLE IF EXISTS `subjects`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `subjects` (
  `id` bigint(20) unsigned NOT NULL AUTO_INCREMENT,
  `code` varchar(255) NOT NULL,
  `title` varchar(255) NOT NULL,
  `description` text DEFAULT NULL,
  `credit_hours` decimal(4,2) NOT NULL,
  `level` smallint(5) unsigned DEFAULT NULL,
  `semester_id` bigint(20) unsigned DEFAULT NULL,
  `prerequisite_id` bigint(20) unsigned DEFAULT NULL,
  `is_core` tinyint(1) NOT NULL DEFAULT 1,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`),
  KEY `subjects_semester_id_foreign` (`semester_id`),
  KEY `subjects_prerequisite_id_foreign` (`prerequisite_id`),
  CONSTRAINT `subjects_prerequisite_id_foreign` FOREIGN KEY (`prerequisite_id`) REFERENCES `subjects` (`id`) ON DELETE SET NULL,
  CONSTRAINT `subjects_semester_id_foreign` FOREIGN KEY (`semester_id`) REFERENCES `semesters` (`id`) ON DELETE SET NULL
) ENGINE=InnoDB AUTO_INCREMENT=178 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `subjects`
--

LOCK TABLES `subjects` WRITE;
/*!40000 ALTER TABLE `subjects` DISABLE KEYS */;
INSERT INTO `subjects` VALUES (2,'ENG201','English Language','',3.00,13,1,NULL,1,'2026-08-16 04:21:03','2026-08-16 04:21:03'),(80,'LIT-KG1','Language and Literacy',NULL,1.00,4,NULL,NULL,1,'2026-09-24 08:11:31','2026-09-24 08:11:31'),(81,'LIT-KG2','Language and Literacy',NULL,1.00,5,NULL,NULL,1,'2026-09-24 08:11:31','2026-09-24 08:11:31'),(82,'NUM-KG1','Numeracy',NULL,1.00,4,NULL,NULL,1,'2026-09-24 08:11:31','2026-09-24 08:11:31'),(83,'NUM-KG2','Numeracy',NULL,1.00,5,NULL,NULL,1,'2026-09-24 08:11:31','2026-09-24 08:11:31'),(84,'OWOP-KG1','Our World Our People',NULL,1.00,4,NULL,NULL,0,'2026-09-24 08:11:31','2026-09-24 08:11:31'),(85,'OWOP-KG2','Our World Our People',NULL,1.00,5,NULL,NULL,0,'2026-09-24 08:11:31','2026-09-24 08:11:31'),(86,'OWOP-B1','Our World Our People',NULL,1.00,6,NULL,NULL,0,'2026-09-24 08:11:31','2026-09-24 08:11:31'),(87,'OWOP-B2','Our World Our People',NULL,1.00,7,NULL,NULL,0,'2026-09-24 08:11:31','2026-09-24 08:11:31'),(88,'OWOP-B3','Our World Our People',NULL,1.00,8,NULL,NULL,0,'2026-09-24 08:11:31','2026-09-24 08:11:31'),(89,'OWOP-B4','Our World Our People',NULL,1.00,9,NULL,NULL,0,'2026-09-24 08:11:31','2026-09-24 08:11:31'),(90,'OWOP-B5','Our World Our People',NULL,1.00,10,NULL,NULL,0,'2026-09-24 08:11:31','2026-09-24 08:11:31'),(91,'OWOP-B6','Our World Our People',NULL,1.00,11,NULL,NULL,0,'2026-09-24 08:11:31','2026-09-24 08:11:31'),(92,'CA-KG1','Creative Arts',NULL,1.00,4,NULL,NULL,0,'2026-09-24 08:11:31','2026-09-24 08:11:31'),(93,'CA-KG2','Creative Arts',NULL,1.00,5,NULL,NULL,0,'2026-09-24 08:11:31','2026-09-24 08:11:31'),(94,'CA-B1','Creative Arts',NULL,1.00,6,NULL,NULL,0,'2026-09-24 08:11:31','2026-09-24 08:11:31'),(95,'CA-B2','Creative Arts',NULL,1.00,7,NULL,NULL,0,'2026-09-24 08:11:31','2026-09-24 08:11:31'),(96,'CA-B3','Creative Arts',NULL,1.00,8,NULL,NULL,0,'2026-09-24 08:11:31','2026-09-24 08:11:31'),(97,'CA-B4','Creative Arts',NULL,1.00,9,NULL,NULL,0,'2026-09-24 08:11:31','2026-09-24 08:11:31'),(98,'CA-B5','Creative Arts',NULL,1.00,10,NULL,NULL,0,'2026-09-24 08:11:31','2026-09-24 08:11:31'),(99,'CA-B6','Creative Arts',NULL,1.00,11,NULL,NULL,0,'2026-09-24 08:11:31','2026-09-24 08:11:31'),(100,'ENG-B1','English Language',NULL,1.00,6,NULL,NULL,1,'2026-09-24 08:11:31','2026-09-24 08:11:31'),(101,'ENG-B2','English Language',NULL,1.00,7,NULL,NULL,1,'2026-09-24 08:11:31','2026-09-24 08:11:31'),(102,'ENG-B3','English Language',NULL,1.00,8,NULL,NULL,1,'2026-09-24 08:11:31','2026-09-24 08:11:31'),(103,'ENG-B4','English Language',NULL,1.00,9,NULL,NULL,1,'2026-09-24 08:11:31','2026-09-24 08:11:31'),(104,'ENG-B5','English Language',NULL,1.00,10,NULL,NULL,1,'2026-09-24 08:11:31','2026-09-24 08:11:31'),(105,'ENG-B6','English Language',NULL,1.00,11,NULL,NULL,1,'2026-09-24 08:11:31','2026-09-24 08:11:31'),(106,'ENG-J1','English Language',NULL,1.00,12,NULL,NULL,1,'2026-09-24 08:11:31','2026-09-24 08:11:31'),(107,'ENG-J2','English Language',NULL,1.00,13,NULL,NULL,1,'2026-09-24 08:11:31','2026-09-24 08:11:31'),(108,'ENG-J3','English Language',NULL,1.00,14,NULL,NULL,1,'2026-09-24 08:11:31','2026-09-24 08:11:31'),(109,'MATH-B1','Mathematics',NULL,1.00,6,NULL,NULL,1,'2026-09-24 08:11:31','2026-09-24 08:11:31'),(110,'MATH-B2','Mathematics',NULL,1.00,7,NULL,NULL,1,'2026-09-24 08:11:31','2026-09-24 08:11:31'),(111,'MATH-B3','Mathematics',NULL,1.00,8,NULL,NULL,1,'2026-09-24 08:11:31','2026-09-24 08:11:31'),(112,'MATH-B4','Mathematics',NULL,1.00,9,NULL,NULL,1,'2026-09-24 08:11:31','2026-09-24 08:11:31'),(113,'MATH-B5','Mathematics',NULL,1.00,10,NULL,NULL,1,'2026-09-24 08:11:31','2026-09-24 08:11:31'),(114,'MATH-B6','Mathematics',NULL,1.00,11,NULL,NULL,1,'2026-09-24 08:11:31','2026-09-24 08:11:31'),(115,'MATH-J1','Mathematics',NULL,1.00,12,NULL,NULL,1,'2026-09-24 08:11:32','2026-09-24 08:11:32'),(116,'MATH-J2','Mathematics',NULL,1.00,13,NULL,NULL,1,'2026-09-24 08:11:32','2026-09-24 08:11:32'),(117,'MATH-J3','Mathematics',NULL,1.00,14,NULL,NULL,1,'2026-09-24 08:11:32','2026-09-24 08:11:32'),(118,'SCI-B1','Science',NULL,1.00,6,NULL,NULL,1,'2026-09-24 08:11:32','2026-09-24 08:11:32'),(119,'SCI-B2','Science',NULL,1.00,7,NULL,NULL,1,'2026-09-24 08:11:32','2026-09-24 08:11:32'),(120,'SCI-B3','Science',NULL,1.00,8,NULL,NULL,1,'2026-09-24 08:11:32','2026-09-24 08:11:32'),(121,'SCI-B4','Science',NULL,1.00,9,NULL,NULL,1,'2026-09-24 08:11:32','2026-09-24 08:11:32'),(122,'SCI-B5','Science',NULL,1.00,10,NULL,NULL,1,'2026-09-24 08:11:32','2026-09-24 08:11:32'),(123,'SCI-B6','Science',NULL,1.00,11,NULL,NULL,1,'2026-09-24 08:11:32','2026-09-24 08:11:32'),(124,'SCI-J1','Science',NULL,1.00,12,NULL,NULL,1,'2026-09-24 08:11:32','2026-09-24 08:11:32'),(125,'SCI-J2','Science',NULL,1.00,13,NULL,NULL,1,'2026-09-24 08:11:32','2026-09-24 08:11:32'),(126,'SCI-J3','Science',NULL,1.00,14,NULL,NULL,1,'2026-09-24 08:11:32','2026-09-24 08:11:32'),(127,'GHL-B1','Ghanaian Language',NULL,1.00,6,NULL,NULL,0,'2026-09-24 08:11:32','2026-09-24 08:11:32'),(128,'GHL-B2','Ghanaian Language',NULL,1.00,7,NULL,NULL,0,'2026-09-24 08:11:32','2026-09-24 08:11:32'),(129,'GHL-B3','Ghanaian Language',NULL,1.00,8,NULL,NULL,0,'2026-09-24 08:11:32','2026-09-24 08:11:32'),(130,'GHL-B4','Ghanaian Language',NULL,1.00,9,NULL,NULL,0,'2026-09-24 08:11:32','2026-09-24 08:11:32'),(131,'GHL-B5','Ghanaian Language',NULL,1.00,10,NULL,NULL,0,'2026-09-24 08:11:32','2026-09-24 08:11:32'),(132,'GHL-B6','Ghanaian Language',NULL,1.00,11,NULL,NULL,0,'2026-09-24 08:11:32','2026-09-24 08:11:32'),(133,'GHL-J1','Ghanaian Language',NULL,1.00,12,NULL,NULL,0,'2026-09-24 08:11:32','2026-09-24 08:11:32'),(134,'GHL-J2','Ghanaian Language',NULL,1.00,13,NULL,NULL,0,'2026-09-24 08:11:32','2026-09-24 08:11:32'),(135,'GHL-J3','Ghanaian Language',NULL,1.00,14,NULL,NULL,0,'2026-09-24 08:11:32','2026-09-24 08:11:32'),(136,'RME-B1','Religious and Moral Education',NULL,1.00,6,NULL,NULL,0,'2026-09-24 08:11:32','2026-09-24 08:11:32'),(137,'RME-B2','Religious and Moral Education',NULL,1.00,7,NULL,NULL,0,'2026-09-24 08:11:32','2026-09-24 08:11:32'),(138,'RME-B3','Religious and Moral Education',NULL,1.00,8,NULL,NULL,0,'2026-09-24 08:11:32','2026-09-24 08:11:32'),(139,'RME-B4','Religious and Moral Education',NULL,1.00,9,NULL,NULL,0,'2026-09-24 08:11:32','2026-09-24 08:11:32'),(140,'RME-B5','Religious and Moral Education',NULL,1.00,10,NULL,NULL,0,'2026-09-24 08:11:32','2026-09-24 08:11:32'),(141,'RME-B6','Religious and Moral Education',NULL,1.00,11,NULL,NULL,0,'2026-09-24 08:11:32','2026-09-24 08:11:32'),(142,'RME-J1','Religious and Moral Education',NULL,1.00,12,NULL,NULL,0,'2026-09-24 08:11:32','2026-09-24 08:11:32'),(143,'RME-J2','Religious and Moral Education',NULL,1.00,13,NULL,NULL,0,'2026-09-24 08:11:32','2026-09-24 08:11:32'),(144,'RME-J3','Religious and Moral Education',NULL,1.00,14,NULL,NULL,0,'2026-09-24 08:11:32','2026-09-24 08:11:32'),(145,'PE-B1','Physical Education',NULL,1.00,6,NULL,NULL,0,'2026-09-24 08:11:32','2026-09-24 08:11:32'),(146,'PE-B2','Physical Education',NULL,1.00,7,NULL,NULL,0,'2026-09-24 08:11:32','2026-09-24 08:11:32'),(147,'PE-B3','Physical Education',NULL,1.00,8,NULL,NULL,0,'2026-09-24 08:11:32','2026-09-24 08:11:32'),(148,'PE-B4','Physical Education',NULL,1.00,9,NULL,NULL,0,'2026-09-24 08:11:32','2026-09-24 08:11:32'),(149,'PE-B5','Physical Education',NULL,1.00,10,NULL,NULL,0,'2026-09-24 08:11:32','2026-09-24 08:11:32'),(150,'PE-B6','Physical Education',NULL,1.00,11,NULL,NULL,0,'2026-09-24 08:11:32','2026-09-24 08:11:32'),(151,'HIST-B4','History',NULL,1.00,9,NULL,NULL,0,'2026-09-24 08:11:32','2026-09-24 08:11:32'),(152,'HIST-B5','History',NULL,1.00,10,NULL,NULL,0,'2026-09-24 08:11:32','2026-09-24 08:11:32'),(153,'HIST-B6','History',NULL,1.00,11,NULL,NULL,0,'2026-09-24 08:11:32','2026-09-24 08:11:32'),(154,'FRE-B4','French',NULL,1.00,9,NULL,NULL,0,'2026-09-24 08:11:32','2026-09-24 08:11:32'),(155,'FRE-B5','French',NULL,1.00,10,NULL,NULL,0,'2026-09-24 08:11:32','2026-09-24 08:11:32'),(156,'FRE-B6','French',NULL,1.00,11,NULL,NULL,0,'2026-09-24 08:11:32','2026-09-24 08:11:32'),(157,'FRE-J1','French',NULL,1.00,12,NULL,NULL,0,'2026-09-24 08:11:32','2026-09-24 08:11:32'),(158,'FRE-J2','French',NULL,1.00,13,NULL,NULL,0,'2026-09-24 08:11:32','2026-09-24 08:11:32'),(159,'FRE-J3','French',NULL,1.00,14,NULL,NULL,0,'2026-09-24 08:11:32','2026-09-24 08:11:32'),(160,'COMP-B4','Computing',NULL,1.00,9,NULL,NULL,0,'2026-09-24 08:11:32','2026-09-24 08:11:32'),(161,'COMP-B5','Computing',NULL,1.00,10,NULL,NULL,0,'2026-09-24 08:11:32','2026-09-24 08:11:32'),(162,'COMP-B6','Computing',NULL,1.00,11,NULL,NULL,0,'2026-09-24 08:11:32','2026-09-24 08:11:32'),(163,'COMP-J1','Computing',NULL,1.00,12,NULL,NULL,0,'2026-09-24 08:11:32','2026-09-24 08:11:32'),(164,'COMP-J2','Computing',NULL,1.00,13,NULL,NULL,0,'2026-09-24 08:11:32','2026-09-24 08:11:32'),(165,'COMP-J3','Computing',NULL,1.00,14,NULL,NULL,0,'2026-09-24 08:11:32','2026-09-24 08:11:32'),(166,'SOC-J1','Social Studies',NULL,1.00,12,NULL,NULL,1,'2026-09-24 08:11:32','2026-09-24 08:11:32'),(167,'SOC-J2','Social Studies',NULL,1.00,13,NULL,NULL,1,'2026-09-24 08:11:32','2026-09-24 08:11:32'),(168,'SOC-J3','Social Studies',NULL,1.00,14,NULL,NULL,1,'2026-09-24 08:11:32','2026-09-24 08:11:32'),(169,'CT-J1','Career Technology',NULL,1.00,12,NULL,NULL,0,'2026-09-24 08:11:32','2026-09-24 08:11:32'),(170,'CT-J2','Career Technology',NULL,1.00,13,NULL,NULL,0,'2026-09-24 08:11:32','2026-09-24 08:11:32'),(171,'CT-J3','Career Technology',NULL,1.00,14,NULL,NULL,0,'2026-09-24 08:11:32','2026-09-24 08:11:32'),(172,'CAD-J1','Creative Arts and Design',NULL,1.00,12,NULL,NULL,0,'2026-09-24 08:11:32','2026-09-24 08:11:32'),(173,'CAD-J2','Creative Arts and Design',NULL,1.00,13,NULL,NULL,0,'2026-09-24 08:11:32','2026-09-24 08:11:32'),(174,'CAD-J3','Creative Arts and Design',NULL,1.00,14,NULL,NULL,0,'2026-09-24 08:11:32','2026-09-24 08:11:32'),(175,'PHE-J1','Physical and Health Education',NULL,1.00,12,NULL,NULL,0,'2026-09-24 08:11:32','2026-09-24 08:11:32'),(176,'PHE-J2','Physical and Health Education',NULL,1.00,13,NULL,NULL,0,'2026-09-24 08:11:32','2026-09-24 08:11:32'),(177,'PHE-J3','Physical and Health Education',NULL,1.00,14,NULL,NULL,0,'2026-09-24 08:11:32','2026-09-24 08:11:32');
/*!40000 ALTER TABLE `subjects` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `teachers`
--

DROP TABLE IF EXISTS `teachers`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `teachers` (
  `id` bigint(20) unsigned NOT NULL AUTO_INCREMENT,
  `name` varchar(255) NOT NULL,
  `email` varchar(255) DEFAULT NULL,
  `phone` varchar(255) DEFAULT NULL,
  `profile_photo` varchar(255) DEFAULT NULL,
  `staff_id` varchar(255) DEFAULT NULL,
  `department_id` bigint(20) unsigned DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `teachers_staff_id_unique` (`staff_id`),
  KEY `teachers_department_id_foreign` (`department_id`),
  CONSTRAINT `teachers_department_id_foreign` FOREIGN KEY (`department_id`) REFERENCES `departments` (`id`) ON DELETE SET NULL
) ENGINE=InnoDB AUTO_INCREMENT=24 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `teachers`
--

LOCK TABLES `teachers` WRITE;
/*!40000 ALTER TABLE `teachers` DISABLE KEYS */;
INSERT INTO `teachers` VALUES (1,'Ama Owusu','aowusu@school.example.com',NULL,NULL,'STF010',NULL,'2026-08-16 04:21:20','2026-08-16 04:21:20'),(2,'Mrs. Grace Owusu','teacher1@demo.school',NULL,NULL,'TCH001',NULL,'2026-10-16 11:56:34','2026-10-16 11:56:34'),(3,'Mr. Daniel Asare','teacher2@demo.school',NULL,NULL,'TCH002',NULL,'2026-10-16 11:56:34','2026-10-16 11:56:34'),(4,'Ms. Linda Boakye','teacher3@demo.school',NULL,NULL,'TCH003',NULL,'2026-10-16 11:56:35','2026-10-16 11:56:35'),(5,'Mr. Emmanuel Tetteh','teacher4@demo.school',NULL,NULL,'TCH004',NULL,'2026-10-16 11:56:35','2026-10-16 11:56:35'),(6,'Mrs. Joyce Amponsah','teacher5@demo.school',NULL,NULL,'TCH005',NULL,'2026-10-16 11:56:35','2026-10-16 11:56:35'),(7,'Mr. Isaac Mensah','teacher6@demo.school',NULL,NULL,'TCH006',NULL,'2026-10-16 11:56:35','2026-10-16 11:56:35'),(8,'Ms. Patience Adu','teacher7@demo.school',NULL,NULL,'TCH007',NULL,'2026-10-16 11:56:35','2026-10-16 11:56:35'),(9,'Mr. Samuel Ofori','teacher8@demo.school',NULL,NULL,'TCH008',NULL,'2026-10-16 11:56:35','2026-10-16 11:56:35'),(10,'Mrs. Mercy Danquah','teacher9@demo.school',NULL,NULL,'TCH009',NULL,'2026-10-16 11:56:35','2026-10-16 11:56:35'),(11,'Mr. Richard Kumi','teacher10@demo.school',NULL,NULL,'TCH010',NULL,'2026-10-16 11:56:35','2026-10-16 11:56:35'),(12,'Mr. Francis Ankrah','teacher11@demo.school',NULL,NULL,'TCH011',NULL,'2026-10-16 11:56:35','2026-10-16 11:56:35'),(13,'Mr. Isaac Adom','nadom2009@gmail.com','0246489841','lecturer-photos/oBSXhBJRQDgH8wh3g4Xe40kfQGfrfSynCjLw6s40.png','TCH012',NULL,'2026-10-16 12:07:15','2026-10-16 12:07:15'),(14,'MAXWELL ASANTE','jsscwelson@gmail.com','0241296812','lecturer-photos/kFCP628Gry9pE8hojXOsck764vu6jVSAQ2dRCbwI.png','TCH013',NULL,'2026-10-16 14:52:24','2026-10-16 14:52:24'),(15,'Amoah Agyemang','kojoamoah943@gmail.com','0249489304',NULL,'TCH014',NULL,'2026-10-16 14:54:37','2026-10-16 14:54:37'),(16,'Bimpong Oliver Baidoo','oliverbaidoo7@gmail.com','0594012728',NULL,'TCH015',NULL,'2026-10-16 14:59:08','2026-10-16 14:59:08'),(17,'Samuel Agbawu','agbawusamuel475@gmail.com','0247940272',NULL,'TCH016',NULL,'2026-10-16 15:01:06','2026-10-16 15:01:06'),(18,'Diana Gyimah','dianagyimah198@gmail.com','0242624538',NULL,'TCH017',NULL,'2026-10-16 15:03:28','2026-10-16 15:30:33'),(19,'Rebecca Atia','rebeccaatia30@gmail.com','0247617371',NULL,'TCH018',NULL,'2026-10-16 15:07:10','2026-10-16 15:07:10'),(20,'THEOPHILUS ATTA-OWUSU','tattaowusu1@gmail.com','0559179945',NULL,'TCH019',NULL,'2026-10-16 15:09:08','2026-10-16 15:09:08'),(21,'MR. SOLOMON ARHIN','solomonpent1992@gmail.com','0593907688',NULL,'TCH020',NULL,'2026-10-16 15:09:11','2026-10-16 15:34:31'),(22,'MR. DAMPTEY-AKOM ADJEI','obrempongkwaku74@gmail.com','0207168132',NULL,'TCH021',NULL,'2026-10-16 15:12:35','2026-10-16 15:12:35'),(23,'AGYAPONG STEPHEN','afriyie989@gmail.com','0554980066',NULL,'TCH022',NULL,'2026-10-16 15:20:59','2026-10-16 15:20:59');
/*!40000 ALTER TABLE `teachers` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `term_reports`
--

DROP TABLE IF EXISTS `term_reports`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `term_reports` (
  `id` bigint(20) unsigned NOT NULL AUTO_INCREMENT,
  `student_id` bigint(20) unsigned NOT NULL,
  `semester_id` bigint(20) unsigned NOT NULL,
  `class_group_id` bigint(20) unsigned DEFAULT NULL,
  `days_present` smallint(5) unsigned DEFAULT NULL,
  `conduct` varchar(255) DEFAULT NULL,
  `attitude` varchar(255) DEFAULT NULL,
  `interest` varchar(255) DEFAULT NULL,
  `class_teacher_remark` text DEFAULT NULL,
  `head_teacher_remark` text DEFAULT NULL,
  `promoted_to` smallint(5) unsigned DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `term_reports_student_id_semester_id_unique` (`student_id`,`semester_id`),
  KEY `term_reports_semester_id_foreign` (`semester_id`),
  KEY `term_reports_class_group_id_foreign` (`class_group_id`),
  CONSTRAINT `term_reports_class_group_id_foreign` FOREIGN KEY (`class_group_id`) REFERENCES `class_groups` (`id`) ON DELETE SET NULL,
  CONSTRAINT `term_reports_semester_id_foreign` FOREIGN KEY (`semester_id`) REFERENCES `semesters` (`id`) ON DELETE CASCADE,
  CONSTRAINT `term_reports_student_id_foreign` FOREIGN KEY (`student_id`) REFERENCES `students` (`id`) ON DELETE CASCADE
) ENGINE=InnoDB AUTO_INCREMENT=29 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `term_reports`
--

LOCK TABLES `term_reports` WRITE;
/*!40000 ALTER TABLE `term_reports` DISABLE KEYS */;
INSERT INTO `term_reports` VALUES (1,1,4,3,60,'Very Good','Hardworking','Reading','A good performance. Keep working hard.',NULL,NULL,'2026-10-16 11:56:39','2026-10-16 11:56:39'),(2,76,4,14,63,'Very Good','Hardworking','Reading','A good performance. Keep working hard.',NULL,NULL,'2026-10-16 11:56:44','2026-10-16 11:56:44'),(3,77,4,14,67,'Very Good','Hardworking','Reading','A good performance. Keep working hard.',NULL,NULL,'2026-10-16 11:56:44','2026-10-16 11:56:44'),(4,78,4,14,60,'Very Good','Hardworking','Reading','A good performance. Keep working hard.',NULL,NULL,'2026-10-16 11:56:44','2026-10-16 11:56:44'),(5,79,4,14,64,'Very Good','Hardworking','Reading','A good performance. Keep working hard.',NULL,NULL,'2026-10-16 11:56:44','2026-10-16 11:56:44'),(6,80,4,14,61,'Very Good','Hardworking','Reading','A good performance. Keep working hard.',NULL,NULL,'2026-10-16 11:56:44','2026-10-16 11:56:44'),(7,81,4,14,60,'Very Good','Hardworking','Reading','A good performance. Keep working hard.',NULL,NULL,'2026-10-16 11:56:44','2026-10-16 11:56:44'),(8,82,4,14,60,'Very Good','Hardworking','Reading','A good performance. Keep working hard.',NULL,NULL,'2026-10-16 11:56:44','2026-10-16 11:56:44'),(9,83,4,14,62,'Very Good','Hardworking','Reading','A good performance. Keep working hard.',NULL,NULL,'2026-10-16 11:56:44','2026-10-16 11:56:44'),(10,84,4,14,60,'Very Good','Hardworking','Reading','A good performance. Keep working hard.',NULL,NULL,'2026-10-16 11:56:44','2026-10-16 11:56:44'),(11,85,4,15,59,'Very Good','Hardworking','Reading','A good performance. Keep working hard.',NULL,NULL,'2026-10-16 11:56:45','2026-10-16 11:56:45'),(12,86,4,15,59,'Very Good','Hardworking','Reading','A good performance. Keep working hard.',NULL,NULL,'2026-10-16 11:56:45','2026-10-16 11:56:45'),(13,87,4,15,59,'Very Good','Hardworking','Reading','A good performance. Keep working hard.',NULL,NULL,'2026-10-16 11:56:45','2026-10-16 11:56:45'),(14,88,4,15,61,'Very Good','Hardworking','Reading','A good performance. Keep working hard.',NULL,NULL,'2026-10-16 11:56:45','2026-10-16 11:56:45'),(15,89,4,15,59,'Very Good','Hardworking','Reading','A good performance. Keep working hard.',NULL,NULL,'2026-10-16 11:56:45','2026-10-16 11:56:45'),(16,90,4,15,66,'Very Good','Hardworking','Reading','A good performance. Keep working hard.',NULL,NULL,'2026-10-16 11:56:45','2026-10-16 11:56:45'),(17,91,4,15,63,'Very Good','Hardworking','Reading','A good performance. Keep working hard.',NULL,NULL,'2026-10-16 11:56:45','2026-10-16 11:56:45'),(18,92,4,15,63,'Very Good','Hardworking','Reading','A good performance. Keep working hard.',NULL,NULL,'2026-10-16 11:56:45','2026-10-16 11:56:45'),(19,93,4,15,68,'Very Good','Hardworking','Reading','A good performance. Keep working hard.',NULL,NULL,'2026-10-16 11:56:45','2026-10-16 11:56:45'),(20,94,4,16,65,'Very Good','Hardworking','Reading','A good performance. Keep working hard.',NULL,NULL,'2026-10-16 11:56:46','2026-10-16 11:56:46'),(21,95,4,16,65,'Very Good','Hardworking','Reading','A good performance. Keep working hard.',NULL,NULL,'2026-10-16 11:56:46','2026-10-16 11:56:46'),(22,96,4,16,62,'Very Good','Hardworking','Reading','A good performance. Keep working hard.',NULL,NULL,'2026-10-16 11:56:46','2026-10-16 11:56:46'),(23,97,4,16,60,'Very Good','Hardworking','Reading','A good performance. Keep working hard.',NULL,NULL,'2026-10-16 11:56:46','2026-10-16 11:56:46'),(24,98,4,16,66,'Very Good','Hardworking','Reading','A good performance. Keep working hard.',NULL,NULL,'2026-10-16 11:56:46','2026-10-16 11:56:46'),(25,99,4,16,60,'Very Good','Hardworking','Reading','A good performance. Keep working hard.',NULL,NULL,'2026-10-16 11:56:46','2026-10-16 11:56:46'),(26,100,4,16,67,'Very Good','Hardworking','Reading','A good performance. Keep working hard.',NULL,NULL,'2026-10-16 11:56:46','2026-10-16 11:56:46'),(27,101,4,16,64,'Very Good','Hardworking','Reading','A good performance. Keep working hard.',NULL,NULL,'2026-10-16 11:56:46','2026-10-16 11:56:46'),(28,102,4,16,61,'Very Good','Hardworking','Reading','A good performance. Keep working hard.',NULL,NULL,'2026-10-16 11:56:46','2026-10-16 11:56:46');
/*!40000 ALTER TABLE `term_reports` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `timetable_entries`
--

DROP TABLE IF EXISTS `timetable_entries`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `timetable_entries` (
  `id` bigint(20) unsigned NOT NULL AUTO_INCREMENT,
  `class_group_id` bigint(20) unsigned NOT NULL,
  `subject_id` bigint(20) unsigned NOT NULL,
  `teacher_id` bigint(20) unsigned DEFAULT NULL,
  `venue_id` bigint(20) unsigned DEFAULT NULL,
  `is_virtual` tinyint(1) NOT NULL DEFAULT 0,
  `semester_id` bigint(20) unsigned NOT NULL,
  `day_of_week` tinyint(3) unsigned NOT NULL COMMENT '0 = Sunday .. 6 = Saturday, matches Carbon::dayOfWeek',
  `start_time` time NOT NULL,
  `end_time` time NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`),
  KEY `timetable_entries_class_group_id_foreign` (`class_group_id`),
  KEY `timetable_entries_subject_id_foreign` (`subject_id`),
  KEY `timetable_entries_semester_id_foreign` (`semester_id`),
  KEY `timetable_entries_teacher_id_foreign` (`teacher_id`),
  KEY `timetable_entries_venue_id_foreign` (`venue_id`),
  CONSTRAINT `timetable_entries_class_group_id_foreign` FOREIGN KEY (`class_group_id`) REFERENCES `class_groups` (`id`) ON DELETE CASCADE,
  CONSTRAINT `timetable_entries_semester_id_foreign` FOREIGN KEY (`semester_id`) REFERENCES `semesters` (`id`) ON DELETE CASCADE,
  CONSTRAINT `timetable_entries_subject_id_foreign` FOREIGN KEY (`subject_id`) REFERENCES `subjects` (`id`) ON DELETE CASCADE,
  CONSTRAINT `timetable_entries_teacher_id_foreign` FOREIGN KEY (`teacher_id`) REFERENCES `teachers` (`id`) ON DELETE SET NULL,
  CONSTRAINT `timetable_entries_venue_id_foreign` FOREIGN KEY (`venue_id`) REFERENCES `venues` (`id`) ON DELETE SET NULL
) ENGINE=InnoDB AUTO_INCREMENT=2 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `timetable_entries`
--

LOCK TABLES `timetable_entries` WRITE;
/*!40000 ALTER TABLE `timetable_entries` DISABLE KEYS */;
/*!40000 ALTER TABLE `timetable_entries` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `users`
--

DROP TABLE IF EXISTS `users`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `users` (
  `id` bigint(20) unsigned NOT NULL AUTO_INCREMENT,
  `name` varchar(255) NOT NULL,
  `email` varchar(255) NOT NULL,
  `phone` varchar(20) DEFAULT NULL,
  `profile_photo` varchar(255) DEFAULT NULL,
  `email_verified_at` timestamp NULL DEFAULT NULL,
  `password` varchar(255) NOT NULL,
  `role` varchar(255) NOT NULL DEFAULT 'staff',
  `index_number` varchar(255) DEFAULT NULL,
  `first_login` tinyint(1) NOT NULL DEFAULT 1,
  `student_id` bigint(20) unsigned DEFAULT NULL,
  `teacher_id` bigint(20) unsigned DEFAULT NULL,
  `remember_token` varchar(100) DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `users_email_unique` (`email`),
  KEY `users_student_id_foreign` (`student_id`),
  KEY `users_teacher_id_foreign` (`teacher_id`),
  KEY `users_phone_index` (`phone`),
  CONSTRAINT `users_student_id_foreign` FOREIGN KEY (`student_id`) REFERENCES `students` (`id`) ON DELETE CASCADE,
  CONSTRAINT `users_teacher_id_foreign` FOREIGN KEY (`teacher_id`) REFERENCES `teachers` (`id`) ON DELETE SET NULL
) ENGINE=InnoDB AUTO_INCREMENT=24 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `users`
--

LOCK TABLES `users` WRITE;
/*!40000 ALTER TABLE `users` DISABLE KEYS */;
INSERT INTO `users` VALUES (1,'Admin User','admin@example.com',NULL,NULL,NULL,'$2y$12$IVS5i5FW205/PKk1X3ManOCjXTX.2ChMFtM2jWaL/dN/H.ppTpcOK','admin',NULL,0,NULL,NULL,NULL,'2026-08-16 04:21:02','2026-10-16 12:02:24'),(2,'Kwame Nkrumah','knkrumah@example.com',NULL,NULL,NULL,'$2y$12$7pF/yZqoT0yUo4R574hKNOY6JXmHX4VrxVj/IoyFEfbazeX1bbSxW','admin',NULL,1,NULL,NULL,NULL,'2026-08-16 04:21:05','2026-08-16 04:21:05'),(3,'Ama Ata Aidoo','aaidoo@example.com',NULL,NULL,NULL,'$2y$12$VUpzyMY9qFX.1H.WlsBQluIOjDaH6A0pbrLdMskBq7JkeoyRSBH0S','admin',NULL,1,NULL,NULL,NULL,'2026-08-16 04:21:05','2026-08-16 04:21:05'),(4,'Kwesi Mensah','kmensah@student.example.com',NULL,NULL,NULL,'$2y$12$p/rMzrmsDEoLgBI.1onvE.JVGV/wLICrqeEyIM1uKn5Zz.ooYGNHi','student','525SHS001',0,1,NULL,NULL,'2026-08-16 04:21:05','2026-08-16 04:49:09'),(5,'Test User','test@example.com',NULL,NULL,'2026-08-16 04:21:06','$2y$12$i6UqbZuvsrgSXUJu6iyoCOXijcb0DzbcQBwP8v/EfuKlBUOqiL8Ni','admin',NULL,1,NULL,NULL,'4iURG5q5qZ','2026-08-16 04:21:06','2026-08-16 04:21:06'),(6,'Ama Owusu','aowusu@school.example.com',NULL,NULL,NULL,'$2y$12$zmtpWQnamq5WQ9doKKgm0.8vYrT/vggbSQr7crp72k6WKJ50ikjdm','admin',NULL,0,NULL,1,NULL,'2026-08-16 04:35:36','2026-08-16 11:03:42'),(7,'TEST APPLICANT ONE','5000001234@student.local',NULL,NULL,NULL,'$2y$12$kWFfpyDGlSpL9Lo2G49WDecpf.4pzxhZvrTyTyoWSknEf3zf49.Xi','student','5000001234',0,2,NULL,NULL,'2026-08-16 09:07:26','2026-08-16 09:07:26'),(9,'Mr. Isaac Mensah','teacher@demo.school',NULL,NULL,NULL,'$2y$12$4C3e3.QXk6lLv0pfbOWRrOtMSzzuB5GAuwCPJtG5GpcQV3gtld7jS','admin',NULL,0,NULL,7,NULL,'2026-10-16 11:56:46','2026-10-16 11:56:46'),(10,'Mr. Isaac Adom','nadom2009@gmail.com',NULL,NULL,NULL,'$2y$12$EEvtDMxpAg0FD3X6r9.zK.MFhgsuBC7x/qlcNHE5oMiF0YiOfe/P2','admin',NULL,1,NULL,13,NULL,'2026-10-16 12:07:15','2026-10-16 12:42:00'),(12,'Demo Admin','admin@demo.school',NULL,NULL,NULL,'$2y$12$.LMAHHu.XSIAJtj60KXnoOQ2lTuDRvP0IT2XCjO02Bpbd.pIgQdMq','admin',NULL,0,NULL,NULL,NULL,'2026-10-16 14:46:30','2026-10-16 14:46:30'),(13,'Demo Bursar','accounts@demo.school',NULL,NULL,NULL,'$2y$12$4voYeDS2243pReA1hvRSvOMQR2LIPYxTAkSZfQa7QdiivTnINMzG6','admin',NULL,0,NULL,NULL,NULL,'2026-10-16 14:46:31','2026-10-16 14:46:31'),(14,'MAXWELL ASANTE','jsscwelson@gmail.com',NULL,NULL,NULL,'$2y$12$EZIgx7oUqvKsd4/VynzEAOqo/jRQ6xgo9971qR2LQ.DCzPKcQPixS','admin',NULL,0,NULL,14,NULL,'2026-10-16 14:52:24','2026-10-16 15:00:13'),(15,'Amoah Agyemang','kojoamoah943@gmail.com',NULL,NULL,NULL,'$2y$12$joiNp3cA/yD/LlurwKybkOEi85HhwzLobhdxvN.JMXfaZIhpOKYQi','admin',NULL,0,NULL,15,NULL,'2026-10-16 14:55:12','2026-10-16 15:10:45'),(16,'Bimpong Oliver Baidoo','oliverbaidoo7@gmail.com',NULL,NULL,NULL,'$2y$12$.ZkDTuAs2DlISzNVaNvP6eDdvOrRO2zp77ZE3e/7HEencAUHRyVRG','admin',NULL,0,NULL,16,'Bqs6UHwbDGWRj3LYZOB95rL4hXigAcUtqDApFef7rDcRtn3McbKRbfW0riLw','2026-10-16 14:59:16','2026-10-16 15:03:43'),(17,'Samuel Agbawu','agbawusamuel475@gmail.com',NULL,NULL,NULL,'$2y$12$yVF9VbUGDw1AOCU6Kt1VSe.8YhRSp6aRLbv1gR458b0FTUiPOy1UW','admin',NULL,0,NULL,17,NULL,'2026-10-16 15:01:14','2026-10-16 15:36:43'),(18,'Rebecca Atia','rebeccaatia30@gmail.com',NULL,NULL,NULL,'$2y$12$rgDO2RuwPZUublhSb0Odx.WNIKSl680UomRxBJKROx81OEGSkHbkq','admin',NULL,1,NULL,19,NULL,'2026-10-16 15:07:21','2026-10-16 15:16:05'),(19,'THEOPHILUS ATTA-OWUSU','tattaowusu1@gmail.com',NULL,NULL,NULL,'$2y$12$FaOjXNYswgJgzmy5YU1DLuAd3aEcs8xwmtOpgoOFyPfYu7iIe1HBq','admin',NULL,0,NULL,20,NULL,'2026-10-16 15:09:09','2026-10-16 15:14:48'),(20,'MR. SOLOMON ARHIN','somonpent1992@gmail.com',NULL,NULL,NULL,'$2y$12$LsAGVhdYifkCwBFaQZZy9OmogbbCy8nqoWVfjb/b8gc2iIrasSNJq','admin',NULL,0,NULL,21,NULL,'2026-10-16 15:09:12','2026-10-16 15:34:20'),(21,'MR. DAMPTEY-AKOM ADJEI','obrempongkwaku74@gmail.com',NULL,NULL,NULL,'$2y$12$8T4tgVOAtHD2Ty.IgXo70uLsG9xawsc5MLtIOu78vD3GLjwsL21Fm','admin',NULL,0,NULL,22,'UKN8okcmWWyseyYTmC39N6me3R51CpSs5g3r3qF76tnzSTZ7FBVHaryN08hN','2026-10-16 15:12:35','2026-10-16 15:15:34'),(22,'Diana Gyimah','dianagyimah@gmail.com',NULL,NULL,NULL,'$2y$12$RY2vFT6hcpuNOn4a00B9dOLgmdUNGH/cRi.DDZCn2Zf72bHkyo30O','admin',NULL,0,NULL,18,NULL,'2026-10-16 15:14:30','2026-10-16 15:34:24'),(23,'AGYAPONG STEPHEN','afriyie989@gmail.com',NULL,NULL,NULL,'$2y$12$4l.unyfDzp9e/xhMc7Tc4.sciKAGppGLNBH3QPKqxDYr2V9wHow3y','admin',NULL,1,NULL,23,NULL,'2026-10-16 15:21:00','2026-10-16 15:25:11');
/*!40000 ALTER TABLE `users` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `venues`
--

DROP TABLE IF EXISTS `venues`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `venues` (
  `id` bigint(20) unsigned NOT NULL AUTO_INCREMENT,
  `name` varchar(255) NOT NULL,
  `capacity` int(10) unsigned DEFAULT NULL,
  `max_concurrent_classes` tinyint(3) unsigned NOT NULL DEFAULT 1,
  `location` varchar(255) DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `venues_name_unique` (`name`)
) ENGINE=InnoDB AUTO_INCREMENT=2 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `venues`
--

LOCK TABLES `venues` WRITE;
/*!40000 ALTER TABLE `venues` DISABLE KEYS */;
INSERT INTO `venues` VALUES (1,'Room 1',40,1,NULL,'2026-08-16 04:21:20','2026-08-16 04:21:20');
/*!40000 ALTER TABLE `venues` ENABLE KEYS */;
UNLOCK TABLES;
/*!40103 SET TIME_ZONE=@OLD_TIME_ZONE */;

/*!40101 SET SQL_MODE=@OLD_SQL_MODE */;
/*!40014 SET FOREIGN_KEY_CHECKS=@OLD_FOREIGN_KEY_CHECKS */;
/*!40014 SET UNIQUE_CHECKS=@OLD_UNIQUE_CHECKS */;
/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
/*!40111 SET SQL_NOTES=@OLD_SQL_NOTES */;

-- Dump completed on 2026-10-19  4:20:33
