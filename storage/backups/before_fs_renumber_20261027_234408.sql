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
INSERT INTO `academic_years` VALUES (5,'2026/2027','2026-09-08','2027-07-30',1,'2026-10-16 11:56:33','2026-10-16 11:56:33');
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
) ENGINE=InnoDB AUTO_INCREMENT=126 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `activity_logs`
--

LOCK TABLES `activity_logs` WRITE;
/*!40000 ALTER TABLE `activity_logs` DISABLE KEYS */;
INSERT INTO `activity_logs` VALUES (1,1,'App\\Models\\User','login','Admin logged in successfully',NULL,NULL,NULL,'127.0.0.1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Claude/1.30096.5 Chrome/148.0.7778.280 Electron/42.7.0 Safari/537.36 MSIX','2026-08-16 04:22:24','2026-08-16 04:22:24'),(2,1,'App\\Models\\User','logout','Admin logged out',NULL,NULL,NULL,'127.0.0.1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Claude/1.30096.5 Chrome/148.0.7778.280 Electron/42.7.0 Safari/537.36 MSIX','2026-08-16 04:23:19','2026-08-16 04:23:19'),(3,1,'App\\Models\\User','login','Admin logged in successfully',NULL,NULL,NULL,'127.0.0.1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Claude/1.30096.5 Chrome/148.0.7778.280 Electron/42.7.0 Safari/537.36 MSIX','2026-08-16 04:24:00','2026-08-16 04:24:00'),(4,1,'App\\Models\\User','logout','Admin logged out',NULL,NULL,NULL,'127.0.0.1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Claude/1.30096.5 Chrome/148.0.7778.280 Electron/42.7.0 Safari/537.36 MSIX','2026-08-16 04:26:52','2026-08-16 04:26:52'),(5,1,'App\\Models\\User','login','Admin logged in successfully',NULL,NULL,NULL,'127.0.0.1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Claude/1.30096.5 Chrome/148.0.7778.280 Electron/42.7.0 Safari/537.36 MSIX','2026-08-16 04:27:23','2026-08-16 04:27:23'),(6,1,'App\\Models\\User','logout','Admin logged out',NULL,NULL,NULL,'127.0.0.1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Claude/1.30096.5 Chrome/148.0.7778.280 Electron/42.7.0 Safari/537.36 MSIX','2026-08-16 04:35:52','2026-08-16 04:35:52'),(7,6,'App\\Models\\User','login','Admin logged in successfully',NULL,NULL,NULL,'127.0.0.1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Claude/1.30096.5 Chrome/148.0.7778.280 Electron/42.7.0 Safari/537.36 MSIX','2026-08-16 04:36:17','2026-08-16 04:36:17'),(8,6,'App\\Models\\User','logout','Admin logged out',NULL,NULL,NULL,'127.0.0.1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Claude/1.30096.5 Chrome/148.0.7778.280 Electron/42.7.0 Safari/537.36 MSIX','2026-08-16 04:46:14','2026-08-16 04:46:14'),(9,1,'App\\Models\\User','login','Admin logged in successfully',NULL,NULL,NULL,'127.0.0.1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Claude/1.30096.5 Chrome/148.0.7778.280 Electron/42.7.0 Safari/537.36 MSIX','2026-08-16 04:46:34','2026-08-16 04:46:34'),(10,1,'App\\Models\\User','logout','Admin logged out',NULL,NULL,NULL,'127.0.0.1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Claude/1.30096.5 Chrome/148.0.7778.280 Electron/42.7.0 Safari/537.36 MSIX','2026-08-16 04:47:31','2026-08-16 04:47:31'),(11,1,'App\\Models\\User','login','Admin logged in successfully',NULL,NULL,NULL,'127.0.0.1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Claude/1.30096.5 Chrome/148.0.7778.280 Electron/42.7.0 Safari/537.36 MSIX','2026-08-16 04:48:16','2026-08-16 04:48:16'),(12,1,'App\\Models\\User','logout','Admin logged out',NULL,NULL,NULL,'127.0.0.1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Claude/1.30096.5 Chrome/148.0.7778.280 Electron/42.7.0 Safari/537.36 MSIX','2026-08-16 04:49:15','2026-08-16 04:49:15'),(13,4,'App\\Models\\User','login','Student logged in successfully',NULL,NULL,NULL,'127.0.0.1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Claude/1.30096.5 Chrome/148.0.7778.280 Electron/42.7.0 Safari/537.36 MSIX','2026-08-16 04:54:58','2026-08-16 04:54:58'),(14,1,'App\\Models\\User','login','Admin logged in successfully',NULL,NULL,NULL,'127.0.0.1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Claude/1.30096.5 Chrome/148.0.7778.280 Electron/42.7.0 Safari/537.36 MSIX','2026-08-16 07:52:30','2026-08-16 07:52:30'),(15,1,'App\\Models\\User','logout','Admin logged out',NULL,NULL,NULL,'127.0.0.1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Claude/1.30096.5 Chrome/148.0.7778.280 Electron/42.7.0 Safari/537.36 MSIX','2026-08-16 09:07:56','2026-08-16 09:07:56'),(16,7,'App\\Models\\User','login','Student logged in successfully',NULL,NULL,NULL,'127.0.0.1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Claude/1.30096.5 Chrome/148.0.7778.280 Electron/42.7.0 Safari/537.36 MSIX','2026-08-16 09:08:06','2026-08-16 09:08:06'),(17,7,'App\\Models\\User','logout','Student logged out',NULL,NULL,NULL,'127.0.0.1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Claude/1.30096.5 Chrome/148.0.7778.280 Electron/42.7.0 Safari/537.36 MSIX','2026-08-16 09:10:39','2026-08-16 09:10:39'),(18,1,'App\\Models\\User','login','Admin logged in successfully',NULL,NULL,NULL,'127.0.0.1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Claude/1.30096.5 Chrome/148.0.7778.280 Electron/42.7.0 Safari/537.36 MSIX','2026-08-16 09:10:49','2026-08-16 09:10:49'),(19,1,'App\\Models\\User','logout','Admin logged out',NULL,NULL,NULL,'127.0.0.1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Claude/1.30096.5 Chrome/148.0.7778.280 Electron/42.7.0 Safari/537.36 MSIX','2026-08-16 09:45:59','2026-08-16 09:45:59'),(20,4,'App\\Models\\User','login','Student logged in successfully',NULL,NULL,NULL,'127.0.0.1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Claude/1.30096.5 Chrome/148.0.7778.280 Electron/42.7.0 Safari/537.36 MSIX','2026-08-16 09:46:09','2026-08-16 09:46:09'),(21,4,'App\\Models\\User','logout','Student logged out',NULL,NULL,NULL,'127.0.0.1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Claude/1.30096.5 Chrome/148.0.7778.280 Electron/42.7.0 Safari/537.36 MSIX','2026-08-16 09:46:29','2026-08-16 09:46:29'),(22,1,'App\\Models\\User','login','Admin logged in successfully',NULL,NULL,NULL,'127.0.0.1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Claude/1.30096.5 Chrome/148.0.7778.280 Electron/42.7.0 Safari/537.36 MSIX','2026-08-16 09:48:48','2026-08-16 09:48:48'),(23,1,'App\\Models\\User','logout','Admin logged out',NULL,NULL,NULL,'127.0.0.1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Claude/1.30096.5 Chrome/148.0.7778.280 Electron/42.7.0 Safari/537.36 MSIX','2026-08-16 10:21:31','2026-08-16 10:21:31'),(24,4,'App\\Models\\User','login','Student logged in successfully',NULL,NULL,NULL,'127.0.0.1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Claude/1.30096.5 Chrome/148.0.7778.280 Electron/42.7.0 Safari/537.36 MSIX','2026-08-16 10:21:42','2026-08-16 10:21:42'),(25,4,'App\\Models\\User','logout','Student logged out',NULL,NULL,NULL,'127.0.0.1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Claude/1.30096.5 Chrome/148.0.7778.280 Electron/42.7.0 Safari/537.36 MSIX','2026-08-16 10:23:03','2026-08-16 10:23:03'),(26,1,'App\\Models\\User','login','Admin logged in successfully',NULL,NULL,NULL,'127.0.0.1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Claude/1.30096.5 Chrome/148.0.7778.280 Electron/42.7.0 Safari/537.36 MSIX','2026-08-16 10:23:15','2026-08-16 10:23:15'),(27,1,'App\\Models\\User','logout','Admin logged out',NULL,NULL,NULL,'127.0.0.1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Claude/1.30096.5 Chrome/148.0.7778.280 Electron/42.7.0 Safari/537.36 MSIX','2026-08-16 10:38:14','2026-08-16 10:38:14'),(28,4,'App\\Models\\User','login','Student logged in successfully',NULL,NULL,NULL,'127.0.0.1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Claude/1.30096.5 Chrome/148.0.7778.280 Electron/42.7.0 Safari/537.36 MSIX','2026-08-16 10:38:26','2026-08-16 10:38:26'),(29,4,'App\\Models\\User','logout','Student logged out',NULL,NULL,NULL,'127.0.0.1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Claude/1.30096.5 Chrome/148.0.7778.280 Electron/42.7.0 Safari/537.36 MSIX','2026-08-16 10:38:57','2026-08-16 10:38:57'),(30,1,'App\\Models\\User','login','Admin logged in successfully',NULL,NULL,NULL,'127.0.0.1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Claude/1.30096.5 Chrome/148.0.7778.280 Electron/42.7.0 Safari/537.36 MSIX','2026-08-16 10:39:09','2026-08-16 10:39:09'),(31,1,'App\\Models\\User','logout','Admin logged out',NULL,NULL,NULL,'127.0.0.1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Claude/1.30096.5 Chrome/148.0.7778.280 Electron/42.7.0 Safari/537.36 MSIX','2026-08-16 10:40:56','2026-08-16 10:40:56'),(32,4,'App\\Models\\User','login','Student logged in successfully',NULL,NULL,NULL,'127.0.0.1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Claude/1.30096.5 Chrome/148.0.7778.280 Electron/42.7.0 Safari/537.36 MSIX','2026-08-16 10:41:09','2026-08-16 10:41:09'),(33,4,'App\\Models\\User','logout','Student logged out',NULL,NULL,NULL,'127.0.0.1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Claude/1.30096.5 Chrome/148.0.7778.280 Electron/42.7.0 Safari/537.36 MSIX','2026-08-16 10:41:25','2026-08-16 10:41:25'),(34,1,'App\\Models\\User','login','Admin logged in successfully',NULL,NULL,NULL,'127.0.0.1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Claude/1.30096.5 Chrome/148.0.7778.280 Electron/42.7.0 Safari/537.36 MSIX','2026-08-16 10:51:33','2026-08-16 10:51:33'),(35,1,'App\\Models\\User','logout','Admin logged out',NULL,NULL,NULL,'127.0.0.1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Claude/1.30096.5 Chrome/148.0.7778.280 Electron/42.7.0 Safari/537.36 MSIX','2026-08-16 11:02:08','2026-08-16 11:02:08'),(36,4,'App\\Models\\User','login','Student logged in successfully',NULL,NULL,NULL,'127.0.0.1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Claude/1.30096.5 Chrome/148.0.7778.280 Electron/42.7.0 Safari/537.36 MSIX','2026-08-16 11:02:21','2026-08-16 11:02:21'),(37,4,'App\\Models\\User','logout','Student logged out',NULL,NULL,NULL,'127.0.0.1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Claude/1.30096.5 Chrome/148.0.7778.280 Electron/42.7.0 Safari/537.36 MSIX','2026-08-16 11:03:31','2026-08-16 11:03:31'),(38,6,'App\\Models\\User','login','Admin logged in successfully',NULL,NULL,NULL,'127.0.0.1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Claude/1.30096.5 Chrome/148.0.7778.280 Electron/42.7.0 Safari/537.36 MSIX','2026-08-16 11:03:54','2026-08-16 11:03:54'),(39,6,'App\\Models\\User','logout','Admin logged out',NULL,NULL,NULL,'127.0.0.1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Claude/1.30096.5 Chrome/148.0.7778.280 Electron/42.7.0 Safari/537.36 MSIX','2026-08-16 11:07:09','2026-08-16 11:07:09'),(40,4,'App\\Models\\User','login','Student logged in successfully',NULL,NULL,NULL,'127.0.0.1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Claude/1.30096.5 Chrome/148.0.7778.280 Electron/42.7.0 Safari/537.36 MSIX','2026-08-16 11:07:21','2026-08-16 11:07:21'),(41,4,'App\\Models\\User','logout','Student logged out',NULL,NULL,NULL,'127.0.0.1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Claude/1.30096.5 Chrome/148.0.7778.280 Electron/42.7.0 Safari/537.36 MSIX','2026-08-16 11:09:01','2026-08-16 11:09:01'),(42,6,'App\\Models\\User','login','Admin logged in successfully',NULL,NULL,NULL,'127.0.0.1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Claude/1.30096.5 Chrome/148.0.7778.280 Electron/42.7.0 Safari/537.36 MSIX','2026-08-16 11:09:13','2026-08-16 11:09:13'),(43,4,'App\\Models\\User','login','Student logged in successfully',NULL,NULL,NULL,'127.0.0.1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Claude/1.30096.5 Chrome/148.0.7778.280 Electron/42.7.0 Safari/537.36 MSIX','2026-08-16 11:18:37','2026-08-16 11:18:37'),(44,4,'App\\Models\\User','logout','Student logged out',NULL,NULL,NULL,'127.0.0.1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Claude/1.30096.5 Chrome/148.0.7778.280 Electron/42.7.0 Safari/537.36 MSIX','2026-08-16 11:19:44','2026-08-16 11:19:44'),(45,1,'App\\Models\\User','login','Admin logged in successfully',NULL,NULL,NULL,'127.0.0.1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Claude/1.30096.5 Chrome/148.0.7778.280 Electron/42.7.0 Safari/537.36 MSIX','2026-08-16 11:19:57','2026-08-16 11:19:57'),(46,4,'App\\Models\\User','login','Student logged in successfully',NULL,NULL,NULL,'127.0.0.1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Claude/1.32352.1 Chrome/148.0.7778.280 Electron/42.9.2 Safari/537.36 MSIX','2026-08-18 08:28:39','2026-08-18 08:28:39'),(47,1,'App\\Models\\User','login','Admin logged in successfully',NULL,NULL,NULL,'127.0.0.1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/151.0.0.0 Safari/537.36','2026-08-18 08:31:59','2026-08-18 08:31:59'),(48,4,'App\\Models\\User','login','Student logged in successfully',NULL,NULL,NULL,'127.0.0.1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/151.0.0.0 Safari/537.36','2026-08-18 08:42:47','2026-08-18 08:42:47'),(49,4,'App\\Models\\User','logout','Student logged out',NULL,NULL,NULL,'127.0.0.1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Claude/1.32352.1 Chrome/148.0.7778.280 Electron/42.9.2 Safari/537.36 MSIX','2026-08-18 09:03:09','2026-08-18 09:03:09'),(50,1,'App\\Models\\User','login','Admin logged in successfully',NULL,NULL,NULL,'127.0.0.1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Claude/1.32352.1 Chrome/148.0.7778.280 Electron/42.9.2 Safari/537.36 MSIX','2026-08-18 09:03:27','2026-08-18 09:03:27'),(51,1,'App\\Models\\User','login','Admin logged in successfully',NULL,NULL,NULL,'127.0.0.1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/153.0.0.0 Safari/537.36','2026-09-24 09:28:36','2026-09-24 09:28:36'),(52,1,'App\\Models\\User','login','Admin logged in successfully',NULL,NULL,NULL,'127.0.0.1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/154.0.0.0 Safari/537.36','2026-10-10 10:05:30','2026-10-10 10:05:30'),(53,1,'App\\Models\\User','login','Admin logged in successfully',NULL,NULL,NULL,'127.0.0.1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/154.0.0.0 Safari/537.36','2026-10-12 12:19:06','2026-10-12 12:19:06'),(54,1,'App\\Models\\User','logout','Admin logged out',NULL,NULL,NULL,'127.0.0.1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/154.0.0.0 Safari/537.36','2026-10-12 13:51:32','2026-10-12 13:51:32'),(55,1,'App\\Models\\User','login','Admin logged in successfully',NULL,NULL,NULL,'127.0.0.1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/154.0.0.0 Safari/537.36','2026-10-12 13:51:52','2026-10-12 13:51:52'),(56,1,'App\\Models\\User','login','Admin logged in successfully',NULL,NULL,NULL,'127.0.0.1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/154.0.0.0 Safari/537.36','2026-10-13 05:20:27','2026-10-13 05:20:27'),(57,1,'App\\Models\\User','login','Admin logged in successfully',NULL,NULL,NULL,'127.0.0.1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/155.0.0.0 Safari/537.36','2026-10-14 18:51:21','2026-10-14 18:51:21'),(58,1,'App\\Models\\User','logout','Admin logged out',NULL,NULL,NULL,'127.0.0.1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/155.0.0.0 Safari/537.36','2026-10-14 18:51:36','2026-10-14 18:51:36'),(59,1,'App\\Models\\User','login','Admin logged in successfully',NULL,NULL,NULL,'127.0.0.1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/155.0.0.0 Safari/537.36','2026-10-16 10:16:13','2026-10-16 10:16:13'),(60,9,'App\\Models\\User','login','Admin logged in successfully',NULL,NULL,NULL,'127.0.0.1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Claude/2.42304.0 Chrome/152.0.7977.149 Safari/537.36 MSIX','2026-10-16 12:00:12','2026-10-16 12:00:12'),(61,1,'App\\Models\\User','login','Admin logged in successfully',NULL,NULL,NULL,'127.0.0.1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/155.0.0.0 Safari/537.36','2026-10-16 12:00:17','2026-10-16 12:00:17'),(62,1,'App\\Models\\User','academic','Added teacher','teachers.store','POST',NULL,'127.0.0.1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/155.0.0.0 Safari/537.36','2026-10-16 12:07:30','2026-10-16 12:07:30'),(63,1,'App\\Models\\User','settings','Updated setting','settings.institution.update','PUT',NULL,'127.0.0.1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/155.0.0.0 Safari/537.36','2026-10-16 12:40:45','2026-10-16 12:40:45'),(64,1,'App\\Models\\User','academic','Reset password teacher: Mr. Isaac Adom','teachers.reset-password','POST','Mr. Isaac Adom','127.0.0.1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/155.0.0.0 Safari/537.36','2026-10-16 12:42:04','2026-10-16 12:42:04'),(65,1,'App\\Models\\User','logout','Admin logged out',NULL,NULL,NULL,'127.0.0.1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/155.0.0.0 Safari/537.36','2026-10-16 14:44:10','2026-10-16 14:44:10'),(66,1,'App\\Models\\User','login','Admin logged in successfully',NULL,NULL,NULL,'127.0.0.1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/155.0.0.0 Safari/537.36','2026-10-16 14:47:30','2026-10-16 14:47:30'),(67,1,'App\\Models\\User','login','Admin logged in successfully',NULL,NULL,NULL,'192.168.0.240','Mozilla/5.0 (Linux; Android 10; K) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/154.0.0.0 Mobile Safari/537.36','2026-10-16 14:51:27','2026-10-16 14:51:27'),(68,1,'App\\Models\\User','academic','Added teacher','teachers.store','POST',NULL,'127.0.0.1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/155.0.0.0 Safari/537.36','2026-10-16 14:52:24','2026-10-16 14:52:24'),(69,1,'App\\Models\\User','academic','Reset password teacher: MAXWELL ASANTE','teachers.reset-password','POST','MAXWELL ASANTE','127.0.0.1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/155.0.0.0 Safari/537.36','2026-10-16 14:53:11','2026-10-16 14:53:11'),(70,1,'App\\Models\\User','academic','Added teacher','teachers.store','POST',NULL,'192.168.0.240','Mozilla/5.0 (Linux; Android 10; K) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/154.0.0.0 Mobile Safari/537.36','2026-10-16 14:54:37','2026-10-16 14:54:37'),(71,1,'App\\Models\\User','academic','Create account teacher: Amoah Agyemang','teachers.create-account','POST','Amoah Agyemang','192.168.0.240','Mozilla/5.0 (Linux; Android 10; K) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/154.0.0.0 Mobile Safari/537.36','2026-10-16 14:55:18','2026-10-16 14:55:18'),(72,14,'App\\Models\\User','login','Admin logged in successfully',NULL,NULL,NULL,'192.168.0.226','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/154.0.0.0 Safari/537.36','2026-10-16 14:55:29','2026-10-16 14:55:29'),(73,1,'App\\Models\\User','login','Admin logged in successfully',NULL,NULL,NULL,'192.168.0.220','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/155.0.0.0 Safari/537.36','2026-10-16 14:58:34','2026-10-16 14:58:34'),(74,1,'App\\Models\\User','academic','Added teacher','teachers.store','POST',NULL,'192.168.0.240','Mozilla/5.0 (Linux; Android 10; K) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/154.0.0.0 Mobile Safari/537.36','2026-10-16 14:59:08','2026-10-16 14:59:08'),(75,1,'App\\Models\\User','academic','Create account teacher: Bimpong Oliver Baidoo','teachers.create-account','POST','Bimpong Oliver Baidoo','192.168.0.240','Mozilla/5.0 (Linux; Android 10; K) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/154.0.0.0 Mobile Safari/537.36','2026-10-16 14:59:18','2026-10-16 14:59:18'),(76,1,'App\\Models\\User','academic','Added teacher','teachers.store','POST',NULL,'192.168.0.240','Mozilla/5.0 (Linux; Android 10; K) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/154.0.0.0 Mobile Safari/537.36','2026-10-16 15:01:06','2026-10-16 15:01:06'),(77,1,'App\\Models\\User','academic','Create account teacher: Samuel Agbawu','teachers.create-account','POST','Samuel Agbawu','192.168.0.240','Mozilla/5.0 (Linux; Android 10; K) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/154.0.0.0 Mobile Safari/537.36','2026-10-16 15:01:18','2026-10-16 15:01:18'),(78,16,'App\\Models\\User','login','Admin logged in successfully',NULL,NULL,NULL,'192.168.0.185','Mozilla/5.0 (iPhone; CPU iPhone OS 18_7 like Mac OS X) AppleWebKit/605.1.15 (KHTML, like Gecko) Version/27.0.1 Mobile/15E148 Safari/604.1','2026-10-16 15:02:19','2026-10-16 15:02:19'),(79,1,'App\\Models\\User','academic','Added teacher','teachers.store','POST',NULL,'192.168.0.240','Mozilla/5.0 (Linux; Android 10; K) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/154.0.0.0 Mobile Safari/537.36','2026-10-16 15:03:28','2026-10-16 15:03:28'),(80,1,'App\\Models\\User','academic','Updated teacher: Diana Gyimah','teachers.update','PUT','Diana Gyimah','192.168.0.240','Mozilla/5.0 (Linux; Android 10; K) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/154.0.0.0 Mobile Safari/537.36','2026-10-16 15:05:38','2026-10-16 15:05:38'),(81,1,'App\\Models\\User','academic','Added teacher','teachers.store','POST',NULL,'192.168.0.240','Mozilla/5.0 (Linux; Android 10; K) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/154.0.0.0 Mobile Safari/537.36','2026-10-16 15:07:10','2026-10-16 15:07:10'),(82,1,'App\\Models\\User','academic','Create account teacher: Rebecca Atia','teachers.create-account','POST','Rebecca Atia','192.168.0.240','Mozilla/5.0 (Linux; Android 10; K) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/154.0.0.0 Mobile Safari/537.36','2026-10-16 15:07:28','2026-10-16 15:07:28'),(83,1,'App\\Models\\User','academic','Create account teacher: Rebecca Atia','teachers.create-account','POST','Rebecca Atia','192.168.0.240','Mozilla/5.0 (Linux; Android 10; K) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/154.0.0.0 Mobile Safari/537.36','2026-10-16 15:07:40','2026-10-16 15:07:40'),(84,15,'App\\Models\\User','login','Admin logged in successfully',NULL,NULL,NULL,'192.168.0.168','Mozilla/5.0 (Linux; Android 10; K) AppleWebKit/537.36 (KHTML, like Gecko) SamsungBrowser/29.0 Chrome/136.0.0.0 Mobile Safari/537.36','2026-10-16 15:08:50','2026-10-16 15:08:50'),(85,1,'App\\Models\\User','academic','Added teacher','teachers.store','POST',NULL,'127.0.0.1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/155.0.0.0 Safari/537.36','2026-10-16 15:09:18','2026-10-16 15:09:18'),(86,1,'App\\Models\\User','academic','Added teacher','teachers.store','POST',NULL,'192.168.0.220','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/155.0.0.0 Safari/537.36','2026-10-16 15:09:19','2026-10-16 15:09:19'),(87,1,'App\\Models\\User','academic','Reset password teacher: THEOPHILUS ATTA-OWUSU','teachers.reset-password','POST','THEOPHILUS ATTA-OWUSU','192.168.0.220','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/155.0.0.0 Safari/537.36','2026-10-16 15:11:18','2026-10-16 15:11:18'),(88,1,'App\\Models\\User','academic','Added teacher','teachers.store','POST',NULL,'127.0.0.1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/155.0.0.0 Safari/537.36','2026-10-16 15:12:50','2026-10-16 15:12:50'),(89,19,'App\\Models\\User','login','Admin logged in successfully',NULL,NULL,NULL,'192.168.0.31','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/155.0.0.0 Safari/537.36 Edg/155.0.0.0','2026-10-16 15:13:03','2026-10-16 15:13:03'),(90,21,'App\\Models\\User','login','Admin logged in successfully',NULL,NULL,NULL,'192.168.0.186','Mozilla/5.0 (Linux; U; Android 16; SM-A556E Build/BP4A.251205.006; wv) AppleWebKit/537.36 (KHTML, like Gecko) Version/4.0 Chrome/155.0.8059.43 Mobile Safari/537.36 OPR/99.6.2254.2363','2026-10-16 15:13:32','2026-10-16 15:13:32'),(91,1,'App\\Models\\User','academic','Create account teacher: Diana Gyimah','teachers.create-account','POST','Diana Gyimah','127.0.0.1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/155.0.0.0 Safari/537.36','2026-10-16 15:14:45','2026-10-16 15:14:45'),(92,1,'App\\Models\\User','academic','Updated teacher: Bimpong Oliver Baidoo','teachers.update','PUT','Bimpong Oliver Baidoo','127.0.0.1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/155.0.0.0 Safari/537.36','2026-10-16 15:15:39','2026-10-16 15:15:39'),(93,1,'App\\Models\\User','academic','Reset password teacher: Rebecca Atia','teachers.reset-password','POST','Rebecca Atia','127.0.0.1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/155.0.0.0 Safari/537.36','2026-10-16 15:16:10','2026-10-16 15:16:10'),(94,16,'App\\Models\\User','logout','Admin logged out',NULL,NULL,NULL,'192.168.0.185','Mozilla/5.0 (iPhone; CPU iPhone OS 18_7 like Mac OS X) AppleWebKit/605.1.15 (KHTML, like Gecko) Version/27.0.1 Mobile/15E148 Safari/604.1','2026-10-16 15:16:28','2026-10-16 15:16:28'),(95,16,'App\\Models\\User','login','Admin logged in successfully',NULL,NULL,NULL,'192.168.0.185','Mozilla/5.0 (iPhone; CPU iPhone OS 18_7 like Mac OS X) AppleWebKit/605.1.15 (KHTML, like Gecko) Version/27.0.1 Mobile/15E148 Safari/604.1','2026-10-16 15:17:31','2026-10-16 15:17:31'),(96,1,'App\\Models\\User','academic','Updated teacher: Amoah Agyemang','teachers.update','PUT','Amoah Agyemang','192.168.0.220','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/155.0.0.0 Safari/537.36','2026-10-16 15:17:44','2026-10-16 15:17:44'),(97,1,'App\\Models\\User','academic','Updated teacher: Bimpong Oliver Baidoo','teachers.update','PUT','Bimpong Oliver Baidoo','127.0.0.1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/155.0.0.0 Safari/537.36','2026-10-16 15:19:40','2026-10-16 15:19:40'),(98,16,'App\\Models\\User','login','Admin logged in successfully',NULL,NULL,NULL,'192.168.0.185','Mozilla/5.0 (iPhone; CPU iPhone OS 18_7 like Mac OS X) AppleWebKit/605.1.15 (KHTML, like Gecko) Version/27.0.1 Mobile/15E148 Safari/604.1','2026-10-16 15:20:58','2026-10-16 15:20:58'),(99,1,'App\\Models\\User','academic','Added teacher','teachers.store','POST',NULL,'192.168.0.220','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/155.0.0.0 Safari/537.36','2026-10-16 15:21:02','2026-10-16 15:21:02'),(100,1,'App\\Models\\User','academic','Reset password teacher: AGYAPONG STEPHEN','teachers.reset-password','POST','AGYAPONG STEPHEN','192.168.0.220','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/155.0.0.0 Safari/537.36','2026-10-16 15:21:46','2026-10-16 15:21:46'),(101,1,'App\\Models\\User','academic','Reset password teacher: AGYAPONG STEPHEN','teachers.reset-password','POST','AGYAPONG STEPHEN','192.168.0.220','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/155.0.0.0 Safari/537.36','2026-10-16 15:25:14','2026-10-16 15:25:14'),(102,1,'App\\Models\\User','academic','Reset password teacher: Samuel Agbawu','teachers.reset-password','POST','Samuel Agbawu','192.168.0.220','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/155.0.0.0 Safari/537.36','2026-10-16 15:25:59','2026-10-16 15:25:59'),(103,17,'App\\Models\\User','login','Admin logged in successfully',NULL,NULL,NULL,'192.168.0.172','Mozilla/5.0 (Linux; Android 10; K) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/151.0.0.0 Mobile Safari/537.36','2026-10-16 15:27:11','2026-10-16 15:27:11'),(104,1,'App\\Models\\User','academic','Updated teacher: Diana Gyimah','teachers.update','PUT','Diana Gyimah','127.0.0.1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/155.0.0.0 Safari/537.36','2026-10-16 15:30:33','2026-10-16 15:30:33'),(105,1,'App\\Models\\User','academic','Reset password teacher: MR. SOLOMON ARHIN','teachers.reset-password','POST','MR. SOLOMON ARHIN','192.168.0.220','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/155.0.0.0 Safari/537.36','2026-10-16 15:31:55','2026-10-16 15:31:55'),(106,1,'App\\Models\\User','academic','Reset password teacher: Diana Gyimah','teachers.reset-password','POST','Diana Gyimah','127.0.0.1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/155.0.0.0 Safari/537.36','2026-10-16 15:32:08','2026-10-16 15:32:08'),(107,20,'App\\Models\\User','login','Admin logged in successfully',NULL,NULL,NULL,'192.168.0.84','Mozilla/5.0 (iPhone; CPU iPhone OS 18_3 like Mac OS X) AppleWebKit/605.1.15 (KHTML, like Gecko) Version/18.3 Mobile/15E148 Safari/604.1','2026-10-16 15:33:26','2026-10-16 15:33:26'),(108,22,'App\\Models\\User','login','Admin logged in successfully',NULL,NULL,NULL,'192.168.0.15','Mozilla/5.0 (Linux; Android 10; K) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/145.0.0.0 Mobile Safari/537.36','2026-10-16 15:33:27','2026-10-16 15:33:27'),(109,1,'App\\Models\\User','academic','Updated teacher: MR. SOLOMON ARHIN','teachers.update','PUT','MR. SOLOMON ARHIN','192.168.0.220','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/155.0.0.0 Safari/537.36','2026-10-16 15:34:31','2026-10-16 15:34:31'),(110,1,'App\\Models\\User','academic','Reset password teacher: Samuel Agbawu','teachers.reset-password','POST','Samuel Agbawu','192.168.0.220','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/155.0.0.0 Safari/537.36','2026-10-16 15:35:59','2026-10-16 15:35:59'),(111,14,'App\\Models\\User','scores','Saved score sheet: Basic 3A','scores.save','POST','Basic 3A','192.168.0.226','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/154.0.0.0 Safari/537.36','2026-10-16 15:39:28','2026-10-16 15:39:28'),(112,14,'App\\Models\\User','logout','Admin logged out',NULL,NULL,NULL,'192.168.0.226','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/154.0.0.0 Safari/537.36','2026-10-16 15:45:22','2026-10-16 15:45:22'),(113,1,'App\\Models\\User','login','Admin logged in successfully',NULL,NULL,NULL,'127.0.0.1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/155.0.0.0 Safari/537.36','2026-10-17 02:20:35','2026-10-17 02:20:35'),(114,1,'App\\Models\\User','login','Admin logged in successfully',NULL,NULL,NULL,'127.0.0.1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/155.0.0.0 Safari/537.36','2026-10-19 04:13:23','2026-10-19 04:13:23'),(115,1,'App\\Models\\User','academic','Updated teacher: Mr. Isaac Adom','teachers.update','PUT','Mr. Isaac Adom','127.0.0.1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/155.0.0.0 Safari/537.36','2026-10-19 04:22:50','2026-10-19 04:22:50'),(116,1,'App\\Models\\User','academic','Deleted teacher: Mr. Isaac Adom','teachers.destroy','DELETE','Mr. Isaac Adom','127.0.0.1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/155.0.0.0 Safari/537.36','2026-10-19 04:22:57','2026-10-19 04:22:57'),(117,1,'App\\Models\\User','login','Admin logged in successfully',NULL,NULL,NULL,'154.163.223.51','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/155.0.0.0 Safari/537.36','2026-10-19 08:50:01','2026-10-19 08:50:01'),(118,1,'App\\Models\\User','user','Added staff account','users.store','POST',NULL,'154.163.223.51','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/155.0.0.0 Safari/537.36','2026-10-19 08:51:29','2026-10-19 08:51:29'),(119,1,'App\\Models\\User','logout','Admin logged out',NULL,NULL,NULL,'154.163.223.51','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/155.0.0.0 Safari/537.36','2026-10-19 08:52:24','2026-10-19 08:52:24'),(120,24,'App\\Models\\User','login','Admin logged in successfully',NULL,NULL,NULL,'154.163.223.51','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/155.0.0.0 Safari/537.36','2026-10-19 08:52:30','2026-10-19 08:52:30'),(121,19,'App\\Models\\User','login','Admin logged in successfully',NULL,NULL,NULL,'102.176.65.168','Mozilla/5.0 (iPhone; CPU iPhone OS 18_4_1 like Mac OS X) AppleWebKit/605.1.15 (KHTML, like Gecko) Version/18.4 Mobile/15E148 Safari/604.1','2026-10-23 22:25:45','2026-10-23 22:25:45'),(122,16,'App\\Models\\User','login','Admin logged in successfully',NULL,NULL,NULL,'154.163.146.253','Mozilla/5.0 (iPhone; CPU iPhone OS 18_7 like Mac OS X) AppleWebKit/605.1.15 (KHTML, like Gecko) Version/27.0.1 Mobile/15E148 Safari/604.1','2026-10-26 17:42:08','2026-10-26 17:42:08'),(123,19,'App\\Models\\User','user','Updated profile','profile.update','PUT',NULL,'154.163.139.121','Mozilla/5.0 (iPhone; CPU iPhone OS 18_4_1 like Mac OS X) AppleWebKit/605.1.15 (KHTML, like Gecko) Version/18.4 Mobile/15E148 Safari/604.1','2026-10-26 20:10:22','2026-10-26 20:10:22'),(124,14,'App\\Models\\User','login','Admin logged in successfully',NULL,NULL,NULL,'154.163.180.118','Mozilla/5.0 (iPhone; CPU iPhone OS 18_7 like Mac OS X) AppleWebKit/605.1.15 (KHTML, like Gecko) Version/26.6.1 Mobile/15E148 Safari/604.1','2026-10-26 21:00:05','2026-10-26 21:00:05'),(125,19,'App\\Models\\User','login','Admin logged in successfully',NULL,NULL,NULL,'154.163.139.121','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/155.0.0.0 Safari/537.36 Edg/155.0.0.0','2026-10-27 16:03:15','2026-10-27 16:03:15');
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
INSERT INTO `cache` VALUES ('schoolmanagementsystem_cache_03ef5a9fbfb4a2ab5cb9f8446972920d8baacd23','i:3;',1793045396),('schoolmanagementsystem_cache_03ef5a9fbfb4a2ab5cb9f8446972920d8baacd23:timer','i:1793045396;',1793045396),('schoolmanagementsystem_cache_1c9b5433d4514efda3a8b18e29d60f291f588c46','i:1;',1793045903),('schoolmanagementsystem_cache_1c9b5433d4514efda3a8b18e29d60f291f588c46:timer','i:1793045903;',1793045903),('schoolmanagementsystem_cache_2038c2f94dc0e1d1717e42295232edb408cccf76','i:1;',1793029652),('schoolmanagementsystem_cache_2038c2f94dc0e1d1717e42295232edb408cccf76:timer','i:1793029652;',1793029652),('schoolmanagementsystem_cache_spatie.permission.cache','a:3:{s:5:\"alias\";a:4:{s:1:\"a\";s:2:\"id\";s:1:\"b\";s:4:\"name\";s:1:\"c\";s:10:\"guard_name\";s:1:\"r\";s:5:\"roles\";}s:11:\"permissions\";a:26:{i:0;a:4:{s:1:\"a\";i:1;s:1:\"b\";s:15:\"manage-students\";s:1:\"c\";s:3:\"web\";s:1:\"r\";a:1:{i:0;i:1;}}i:1;a:4:{s:1:\"a\";i:2;s:1:\"b\";s:22:\"view-student-directory\";s:1:\"c\";s:3:\"web\";s:1:\"r\";a:3:{i:0;i:1;i:1;i:2;i:2;i:3;}}i:2;a:3:{s:1:\"a\";i:3;s:1:\"b\";s:17:\"manage-programmes\";s:1:\"c\";s:3:\"web\";}i:3;a:4:{s:1:\"a\";i:4;s:1:\"b\";s:16:\"manage-semesters\";s:1:\"c\";s:3:\"web\";s:1:\"r\";a:1:{i:0;i:1;}}i:4;a:4:{s:1:\"a\";i:5;s:1:\"b\";s:15:\"manage-subjects\";s:1:\"c\";s:3:\"web\";s:1:\"r\";a:2:{i:0;i:1;i:1;i:4;}}i:5;a:4:{s:1:\"a\";i:6;s:1:\"b\";s:14:\"manage-results\";s:1:\"c\";s:3:\"web\";s:1:\"r\";a:2:{i:0;i:1;i:1;i:4;}}i:6;a:4:{s:1:\"a\";i:7;s:1:\"b\";s:12:\"view-results\";s:1:\"c\";s:3:\"web\";s:1:\"r\";a:4:{i:0;i:1;i:1;i:3;i:2;i:4;i:3;i:5;}}i:7;a:4:{s:1:\"a\";i:8;s:1:\"b\";s:11:\"manage-fees\";s:1:\"c\";s:3:\"web\";s:1:\"r\";a:2:{i:0;i:1;i:1;i:2;}}i:8;a:3:{s:1:\"a\";i:9;s:1:\"b\";s:18:\"manage-transcripts\";s:1:\"c\";s:3:\"web\";}i:9;a:4:{s:1:\"a\";i:10;s:1:\"b\";s:12:\"view-reports\";s:1:\"c\";s:3:\"web\";s:1:\"r\";a:3:{i:0;i:1;i:1;i:2;i:2;i:3;}}i:10;a:4:{s:1:\"a\";i:11;s:1:\"b\";s:8:\"send-sms\";s:1:\"c\";s:3:\"web\";s:1:\"r\";a:1:{i:0;i:1;}}i:11;a:4:{s:1:\"a\";i:12;s:1:\"b\";s:15:\"manage-settings\";s:1:\"c\";s:3:\"web\";s:1:\"r\";a:1:{i:0;i:1;}}i:12;a:4:{s:1:\"a\";i:13;s:1:\"b\";s:12:\"manage-users\";s:1:\"c\";s:3:\"web\";s:1:\"r\";a:1:{i:0;i:1;}}i:13;a:4:{s:1:\"a\";i:14;s:1:\"b\";s:12:\"manage-roles\";s:1:\"c\";s:3:\"web\";s:1:\"r\";a:1:{i:0;i:1;}}i:14;a:4:{s:1:\"a\";i:15;s:1:\"b\";s:18:\"view-activity-logs\";s:1:\"c\";s:3:\"web\";s:1:\"r\";a:1:{i:0;i:1;}}i:15;a:4:{s:1:\"a\";i:16;s:1:\"b\";s:20:\"manage-import-export\";s:1:\"c\";s:3:\"web\";s:1:\"r\";a:1:{i:0;i:1;}}i:16;a:3:{s:1:\"a\";i:17;s:1:\"b\";s:16:\"manage-biometric\";s:1:\"c\";s:3:\"web\";}i:17;a:4:{s:1:\"a\";i:18;s:1:\"b\";s:14:\"manage-classes\";s:1:\"c\";s:3:\"web\";s:1:\"r\";a:2:{i:0;i:1;i:1;i:4;}}i:18;a:4:{s:1:\"a\";i:19;s:1:\"b\";s:16:\"manage-timetable\";s:1:\"c\";s:3:\"web\";s:1:\"r\";a:2:{i:0;i:1;i:1;i:4;}}i:19;a:4:{s:1:\"a\";i:20;s:1:\"b\";s:28:\"manage-continuous-assessment\";s:1:\"c\";s:3:\"web\";s:1:\"r\";a:3:{i:0;i:1;i:1;i:4;i:2;i:5;}}i:20;a:3:{s:1:\"a\";i:21;s:1:\"b\";s:13:\"manage-houses\";s:1:\"c\";s:3:\"web\";}i:21;a:3:{s:1:\"a\";i:22;s:1:\"b\";s:17:\"manage-admissions\";s:1:\"c\";s:3:\"web\";}i:22;a:4:{s:1:\"a\";i:23;s:1:\"b\";s:14:\"manage-quizzes\";s:1:\"c\";s:3:\"web\";s:1:\"r\";a:3:{i:0;i:1;i:1;i:4;i:2;i:5;}}i:23;a:4:{s:1:\"a\";i:24;s:1:\"b\";s:18:\"manage-assignments\";s:1:\"c\";s:3:\"web\";s:1:\"r\";a:3:{i:0;i:1;i:1;i:4;i:2;i:5;}}i:24;a:4:{s:1:\"a\";i:25;s:1:\"b\";s:12:\"enter-scores\";s:1:\"c\";s:3:\"web\";s:1:\"r\";a:3:{i:0;i:1;i:1;i:4;i:2;i:5;}}i:25;a:4:{s:1:\"a\";i:26;s:1:\"b\";s:19:\"manage-term-reports\";s:1:\"c\";s:3:\"web\";s:1:\"r\";a:4:{i:0;i:1;i:1;i:3;i:2;i:4;i:3;i:5;}}}s:5:\"roles\";a:5:{i:0;a:3:{s:1:\"a\";i:1;s:1:\"b\";s:11:\"Super Admin\";s:1:\"c\";s:3:\"web\";}i:1;a:3:{s:1:\"a\";i:2;s:1:\"b\";s:10:\"Accountant\";s:1:\"c\";s:3:\"web\";}i:2;a:3:{s:1:\"a\";i:3;s:1:\"b\";s:12:\"Head Teacher\";s:1:\"c\";s:3:\"web\";}i:3;a:3:{s:1:\"a\";i:4;s:1:\"b\";s:13:\"Exams Officer\";s:1:\"c\";s:3:\"web\";}i:4;a:3:{s:1:\"a\";i:5;s:1:\"b\";s:7:\"Teacher\";s:1:\"c\";s:3:\"web\";}}}',1793108529),('schoolmanagementsystem_cache_staff-login|admin@demo.school|192.168.0.129','i:1;',1792163581),('schoolmanagementsystem_cache_staff-login|admin@demo.school|192.168.0.129:timer','i:1792163581;',1792163581),('schoolmanagementsystem_cache_staff-login|admin@example.com|192.168.0.129','i:4;',1792161993),('schoolmanagementsystem_cache_staff-login|admin@example.com|192.168.0.129:timer','i:1792161993;',1792161993),('schoolmanagementsystem_cache_staff-login|devoduro@gmail.com|127.0.0.1','i:1;',1793143755),('schoolmanagementsystem_cache_staff-login|devoduro@gmail.com|127.0.0.1:timer','i:1793143755;',1793143755),('schoolmanagementsystem_cache_staff-login|dianagyimah198@gmail.com|192.168.0.15','i:5;',1792164826),('schoolmanagementsystem_cache_staff-login|dianagyimah198@gmail.com|192.168.0.15:timer','i:1792164826;',1792164826),('schoolmanagementsystem_cache_staff-login|letsyogifty36@gmail.com|154.163.230.124','i:1;',1793029862),('schoolmanagementsystem_cache_staff-login|letsyogifty36@gmail.com|154.163.230.124:timer','i:1793029862;',1793029862),('schoolmanagementsystem_cache_staff-login|obrempongkwaku74@gmail.com|82.145.210.204','i:1;',1793045505),('schoolmanagementsystem_cache_staff-login|obrempongkwaku74@gmail.com|82.145.210.204:timer','i:1793045505;',1793045505),('schoolmanagementsystem_cache_staff-login|oliverbaidoo7@icloud.com|192.168.0.185','i:1;',1792163156),('schoolmanagementsystem_cache_staff-login|oliverbaidoo7@icloud.com|192.168.0.185:timer','i:1792163156;',1792163156),('schoolmanagementsystem_cache_staff-login|rebeccaatia30@gmail.com|192.168.0.182','i:2;',1792166192),('schoolmanagementsystem_cache_staff-login|rebeccaatia30@gmail.com|192.168.0.182:timer','i:1792166192;',1792166192),('schoolmanagementsystem_cache_staff-login|solomonpent1992@gmail.com|192.168.0.84','i:1;',1792165042),('schoolmanagementsystem_cache_staff-login|solomonpent1992@gmail.com|192.168.0.84:timer','i:1792165042;',1792165042);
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
INSERT INTO `class_groups` VALUES (1,1,12,'Science 1A',NULL,'2026-08-16 04:21:20','2026-10-19 04:22:50'),(2,1,12,'Science 1B',NULL,'2026-08-16 04:24:36','2026-08-16 04:24:36'),(3,1,13,'Science 2A',NULL,'2026-08-16 07:51:40','2026-10-19 04:22:50'),(5,NULL,6,'BS1A',1,'2026-10-12 13:56:20','2026-10-12 13:56:20'),(6,NULL,4,'KG 1A',NULL,'2026-10-16 11:56:34','2026-10-16 11:56:34'),(7,NULL,5,'KG 2A',NULL,'2026-10-16 11:56:34','2026-10-16 11:56:34'),(8,NULL,6,'Basic 1A',NULL,'2026-10-16 11:56:35','2026-10-16 11:56:35'),(9,NULL,7,'Basic 2A',NULL,'2026-10-16 11:56:35','2026-10-16 11:56:35'),(10,NULL,8,'Basic 3A',NULL,'2026-10-16 11:56:35','2026-10-16 11:56:35'),(11,NULL,9,'Basic 4A',NULL,'2026-10-16 11:56:35','2026-10-16 11:56:35'),(12,NULL,10,'Basic 5A',NULL,'2026-10-16 11:56:35','2026-10-16 11:56:35'),(13,NULL,11,'Basic 6A',NULL,'2026-10-16 11:56:35','2026-10-16 11:56:35'),(14,NULL,12,'JHS 1A',NULL,'2026-10-16 11:56:35','2026-10-16 11:56:35'),(15,NULL,13,'JHS 2A',NULL,'2026-10-16 11:56:35','2026-10-16 11:56:35'),(16,NULL,14,'JHS 3A',NULL,'2026-10-16 11:56:35','2026-10-16 11:56:35');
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
INSERT INTO `fee_structures` VALUES (5,5,4,NULL,4,'tuition',900.00,'2026-10-16 11:56:34','2026-10-16 11:56:34'),(6,5,4,NULL,5,'tuition',900.00,'2026-10-16 11:56:34','2026-10-16 11:56:34'),(7,5,4,NULL,6,'tuition',1100.00,'2026-10-16 11:56:34','2026-10-16 11:56:34'),(8,5,4,NULL,7,'tuition',1100.00,'2026-10-16 11:56:34','2026-10-16 11:56:34'),(9,5,4,NULL,8,'tuition',1100.00,'2026-10-16 11:56:34','2026-10-16 11:56:34'),(10,5,4,NULL,9,'tuition',1250.00,'2026-10-16 11:56:34','2026-10-16 11:56:34'),(11,5,4,NULL,10,'tuition',1250.00,'2026-10-16 11:56:34','2026-10-16 11:56:34'),(12,5,4,NULL,11,'tuition',1250.00,'2026-10-16 11:56:34','2026-10-16 11:56:34'),(13,5,4,NULL,12,'tuition',1500.00,'2026-10-16 11:56:34','2026-10-16 11:56:34'),(14,5,4,NULL,13,'tuition',1500.00,'2026-10-16 11:56:34','2026-10-16 11:56:34'),(15,5,4,NULL,14,'tuition',1650.00,'2026-10-16 11:56:34','2026-10-16 11:56:34'),(16,5,4,NULL,4,'feeding',520.00,'2026-10-16 11:56:34','2026-10-16 11:56:34'),(17,5,4,NULL,5,'feeding',520.00,'2026-10-16 11:56:34','2026-10-16 11:56:34'),(18,5,4,NULL,6,'feeding',520.00,'2026-10-16 11:56:34','2026-10-16 11:56:34'),(19,5,4,NULL,7,'feeding',520.00,'2026-10-16 11:56:34','2026-10-16 11:56:34'),(20,5,4,NULL,8,'feeding',520.00,'2026-10-16 11:56:34','2026-10-16 11:56:34'),(21,5,4,NULL,9,'feeding',520.00,'2026-10-16 11:56:34','2026-10-16 11:56:34'),(22,5,4,NULL,10,'feeding',520.00,'2026-10-16 11:56:34','2026-10-16 11:56:34'),(23,5,4,NULL,11,'feeding',520.00,'2026-10-16 11:56:34','2026-10-16 11:56:34'),(24,5,4,NULL,12,'feeding',520.00,'2026-10-16 11:56:34','2026-10-16 11:56:34'),(25,5,4,NULL,13,'feeding',520.00,'2026-10-16 11:56:34','2026-10-16 11:56:34'),(26,5,4,NULL,14,'feeding',520.00,'2026-10-16 11:56:34','2026-10-16 11:56:34'),(27,5,4,NULL,4,'pta-levy',50.00,'2026-10-16 11:56:34','2026-10-16 11:56:34'),(28,5,4,NULL,5,'pta-levy',50.00,'2026-10-16 11:56:34','2026-10-16 11:56:34'),(29,5,4,NULL,6,'pta-levy',50.00,'2026-10-16 11:56:34','2026-10-16 11:56:34'),(30,5,4,NULL,7,'pta-levy',50.00,'2026-10-16 11:56:34','2026-10-16 11:56:34'),(31,5,4,NULL,8,'pta-levy',50.00,'2026-10-16 11:56:34','2026-10-16 11:56:34'),(32,5,4,NULL,9,'pta-levy',50.00,'2026-10-16 11:56:34','2026-10-16 11:56:34'),(33,5,4,NULL,10,'pta-levy',50.00,'2026-10-16 11:56:34','2026-10-16 11:56:34'),(34,5,4,NULL,11,'pta-levy',50.00,'2026-10-16 11:56:34','2026-10-16 11:56:34'),(35,5,4,NULL,12,'pta-levy',50.00,'2026-10-16 11:56:34','2026-10-16 11:56:34'),(36,5,4,NULL,13,'pta-levy',50.00,'2026-10-16 11:56:34','2026-10-16 11:56:34'),(37,5,4,NULL,14,'pta-levy',50.00,'2026-10-16 11:56:34','2026-10-16 11:56:34'),(38,5,4,NULL,9,'books',180.00,'2026-10-16 11:56:34','2026-10-16 11:56:34'),(39,5,4,NULL,10,'books',180.00,'2026-10-16 11:56:34','2026-10-16 11:56:34'),(40,5,4,NULL,11,'books',180.00,'2026-10-16 11:56:34','2026-10-16 11:56:34'),(41,5,4,NULL,12,'books',250.00,'2026-10-16 11:56:34','2026-10-16 11:56:34'),(42,5,4,NULL,13,'books',250.00,'2026-10-16 11:56:34','2026-10-16 11:56:34'),(43,5,4,NULL,14,'books',250.00,'2026-10-16 11:56:34','2026-10-16 11:56:34'),(44,5,4,NULL,14,'exams',200.00,'2026-10-16 11:56:34','2026-10-16 11:56:34');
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
INSERT INTO `model_has_roles` VALUES (1,'App\\Models\\User',1),(1,'App\\Models\\User',2),(1,'App\\Models\\User',3),(1,'App\\Models\\User',5),(1,'App\\Models\\User',12),(1,'App\\Models\\User',24),(2,'App\\Models\\User',13),(5,'App\\Models\\User',6),(5,'App\\Models\\User',9),(5,'App\\Models\\User',14),(5,'App\\Models\\User',15),(5,'App\\Models\\User',16),(5,'App\\Models\\User',17),(5,'App\\Models\\User',18),(5,'App\\Models\\User',19),(5,'App\\Models\\User',20),(5,'App\\Models\\User',21),(5,'App\\Models\\User',22),(5,'App\\Models\\User',23);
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
INSERT INTO `password_reset_tokens` VALUES ('kmensah@student.example.com','$2y$12$tyoAYlXj71OZTU40Zhvju.Y3dye9nGPLC9ZPXExz2xUHV602P0zLu','2026-08-16 10:42:26'),('obrempongkwaku74@gmail.com','$2y$12$sBgcpZCLTcreB/UmqAgaLOe22IipZeeDUZ0G6xA3/Krk6qFYjG4dC','2026-10-27 00:17:23');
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
INSERT INTO `semesters` VALUES (4,5,'First Term',1,'2026-09-08','2026-12-18','2026-12-18','2027-01-12',68,1,NULL,0,NULL,NULL,0,'2026-10-16 11:56:33','2026-10-16 11:56:33'),(5,5,'Second Term',2,'2027-01-12','2027-04-09','2027-04-09','2027-05-04',68,0,NULL,0,NULL,NULL,0,'2026-10-16 11:56:33','2026-10-16 11:56:33'),(6,5,'Third Term',3,'2027-05-04','2027-07-30','2027-07-30','2027-09-07',68,0,NULL,0,NULL,NULL,0,'2026-10-16 11:56:33','2026-10-16 11:56:33');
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
INSERT INTO `sessions` VALUES ('0RudE87bpVjupAFLc0ejhbN04cyB9HcSrRd1ub3L',NULL,'79.137.11.208','Mozilla/5.0 (Linux; Android 14; Pixel 8) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/140.0.0.0 Mobile Safari/537.36','YTozOntzOjY6Il90b2tlbiI7czo0MDoidUFGNWRwbnZUTzhIZnFoM1hlaEM3VFQ0bk5mZEg0S0g1emNsQXB6dCI7czo5OiJfcHJldmlvdXMiO2E6MTp7czozOiJ1cmwiO3M6MzA6Imh0dHBzOi8vZmVuaW5nc2Nob29sLmNvbS9sb2dpbiI7fXM6NjoiX2ZsYXNoIjthOjI6e3M6Mzoib2xkIjthOjA6e31zOjM6Im5ldyI7YTowOnt9fX0=',1793058617),('2Gpy4aZ5VFYxnR0Nxw4MqZWvD3vOJqsM2kO3byP5',NULL,'43.130.131.18','Mozilla/5.0 (iPhone; CPU iPhone OS 13_2_3 like Mac OS X) AppleWebKit/605.1.15 (KHTML, like Gecko) Version/13.0.3 Mobile/15E148 Safari/604.1','YTozOntzOjY6Il90b2tlbiI7czo0MDoiV1A4eFBVVkVQZTVqSXFxSmswajh2V0h0clF6cDNKbHJEdXEwc1hxaSI7czo5OiJfcHJldmlvdXMiO2E6MTp7czozOiJ1cmwiO3M6MzQ6Imh0dHBzOi8vd3d3LmZlbmluZ3NjaG9vbC5jb20vbG9naW4iO31zOjY6Il9mbGFzaCI7YToyOntzOjM6Im9sZCI7YTowOnt9czozOiJuZXciO2E6MDp7fX19',1793132267),('2sdLn2p55yaWKwUZPnKHPaBjKM6ym43Uwh8UiHIb',NULL,'43.134.56.214','Mozilla/5.0 (iPhone; CPU iPhone OS 13_2_3 like Mac OS X) AppleWebKit/605.1.15 (KHTML, like Gecko) Version/13.0.3 Mobile/15E148 Safari/604.1','YTozOntzOjY6Il90b2tlbiI7czo0MDoiT2ZWdWpBNnNaVzRFYWtXS25OWDdMT1FuNmc5bnM5UHVVczZ1ajlqeSI7czo5OiJfcHJldmlvdXMiO2E6MTp7czozOiJ1cmwiO3M6MzA6Imh0dHBzOi8vZmVuaW5nc2Nob29sLmNvbS9sb2dpbiI7fXM6NjoiX2ZsYXNoIjthOjI6e3M6Mzoib2xkIjthOjA6e31zOjM6Im5ldyI7YTowOnt9fX0=',1793063305),('2XR0mQ4M8ubmhgvJwvU5QxTlrqDrGgoX7So5aMV6',NULL,'124.221.142.205','Mozilla/5.0 (iPhone; CPU iPhone OS 13_2_3 like Mac OS X) AppleWebKit/605.1.15 (KHTML, like Gecko) Version/13.0.3 Mobile/15E148 Safari/604.1','YTozOntzOjY6Il90b2tlbiI7czo0MDoiWG5uY2NiaE9Hd3VUUHpOTlB3bWx2TFFwZWxpVmlTRklxTTNXTEJMQiI7czo5OiJfcHJldmlvdXMiO2E6MTp7czozOiJ1cmwiO3M6MzA6Imh0dHBzOi8vZmVuaW5nc2Nob29sLmNvbS9sb2dpbiI7fXM6NjoiX2ZsYXNoIjthOjI6e3M6Mzoib2xkIjthOjA6e31zOjM6Im5ldyI7YTowOnt9fX0=',1793102305),('3aO35fCOHsoOO24GR3oDTuiAXlZ1U3D2LXKWo2dn',NULL,'113.31.186.197','Mozilla/5.0 (Macintosh; Intel Mac OS X 10_11) AppleWebKit/601.1.27 (KHTML, like Gecko) Chrome/47.0.2526.106 Safari/601.1.27','YTozOntzOjY6Il90b2tlbiI7czo0MDoiTlU5ZDdDU0RXQ1RFdWZ3dHZBSm5idW9Qam54Z0ZKWHl2eVFKVFJvNyI7czo5OiJfcHJldmlvdXMiO2E6MTp7czozOiJ1cmwiO3M6MzA6Imh0dHBzOi8vZmVuaW5nc2Nob29sLmNvbS9sb2dpbiI7fXM6NjoiX2ZsYXNoIjthOjI6e3M6Mzoib2xkIjthOjA6e31zOjM6Im5ldyI7YTowOnt9fX0=',1793071306),('3br4TVxLPEeWi4Eh4ddQAFClJoJPYhBWR4gjPXqI',NULL,'147.78.240.128','webapp-mapper/0.1 (public technical analysis)','YTozOntzOjY6Il90b2tlbiI7czo0MDoiQ0pPdDVNUkJlTXVJbUgzQm1zdDZXNEZndFRyMXJ2T2o3V3lHc1Q1WSI7czo5OiJfcHJldmlvdXMiO2E6MTp7czozOiJ1cmwiO3M6Mzk6Imh0dHBzOi8vZmVuaW5nc2Nob29sLmNvbS9wYXNzd29yZC9yZXNldCI7fXM6NjoiX2ZsYXNoIjthOjI6e3M6Mzoib2xkIjthOjA6e31zOjM6Im5ldyI7YTowOnt9fX0=',1793132600),('3ELiN6VCl5x3cWjzWT358z2ihN5iapq1V3zozXDP',NULL,'54.174.104.1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/114.0.0.0 Safari/537.36','YTozOntzOjY6Il90b2tlbiI7czo0MDoiOEdpNjNPeFlVc1RTdmRFck5jYm13TDJnNmdUaG1UR3Z6TXpuQklLMSI7czo5OiJfcHJldmlvdXMiO2E6MTp7czozOiJ1cmwiO3M6MzA6Imh0dHBzOi8vZmVuaW5nc2Nob29sLmNvbS9sb2dpbiI7fXM6NjoiX2ZsYXNoIjthOjI6e3M6Mzoib2xkIjthOjA6e31zOjM6Im5ldyI7YTowOnt9fX0=',1793118430),('3RcQUIZR1lwhRzsZtDVUZfep0oPqi4nF7DPQFRuN',NULL,'170.106.180.153','Mozilla/5.0 (iPhone; CPU iPhone OS 13_2_3 like Mac OS X) AppleWebKit/605.1.15 (KHTML, like Gecko) Version/13.0.3 Mobile/15E148 Safari/604.1','YTozOntzOjY6Il90b2tlbiI7czo0MDoicjJtT2ZsYnQ3eVR3cDZlOHl4Rnh0MzFrcTVKeURlQW5YQWVoNmZScyI7czo5OiJfcHJldmlvdXMiO2E6MTp7czozOiJ1cmwiO3M6MzA6Imh0dHBzOi8vZmVuaW5nc2Nob29sLmNvbS9sb2dpbiI7fXM6NjoiX2ZsYXNoIjthOjI6e3M6Mzoib2xkIjthOjA6e31zOjM6Im5ldyI7YTowOnt9fX0=',1793048388),('4CepTfgafbyqlE3F7xL2xliKGeKfGxgmLegROohf',NULL,'188.245.193.111','Mozilla/5.0 (Macintosh; Intel Mac OS X 10_15_7) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/122.0.0.0 Safari/537.36','YTozOntzOjY6Il90b2tlbiI7czo0MDoiWWROS2ttVVE1Q2ZmamE4RG9FR1lCc0lhVUxwcHRQZ0xybEx6MGF3OCI7czo5OiJfcHJldmlvdXMiO2E6MTp7czozOiJ1cmwiO3M6MzQ6Imh0dHBzOi8vd3d3LmZlbmluZ3NjaG9vbC5jb20vbG9naW4iO31zOjY6Il9mbGFzaCI7YToyOntzOjM6Im9sZCI7YTowOnt9czozOiJuZXciO2E6MDp7fX19',1793055773),('4DEOqUTkXszwkRt3Ec4MT8rZlTluHvzXuRCovnqk',NULL,'43.130.78.203','Mozilla/5.0 (iPhone; CPU iPhone OS 13_2_3 like Mac OS X) AppleWebKit/605.1.15 (KHTML, like Gecko) Version/13.0.3 Mobile/15E148 Safari/604.1','YTozOntzOjY6Il90b2tlbiI7czo0MDoiaEZEcGFCWFU5cndUQmJGZ3RDR2xMZlg4VjRZcXRaTmxlVUlCcEp4ZCI7czo5OiJfcHJldmlvdXMiO2E6MTp7czozOiJ1cmwiO3M6MzQ6Imh0dHBzOi8vd3d3LmZlbmluZ3NjaG9vbC5jb20vbG9naW4iO31zOjY6Il9mbGFzaCI7YToyOntzOjM6Im9sZCI7YTowOnt9czozOiJuZXciO2E6MDp7fX19',1793095716),('5hsO8Vwv9G1dfSzqJDASmxnpj4barKOAA0sp7mVz',NULL,'147.78.240.128','webapp-mapper/0.1 (public technical analysis)','YTozOntzOjY6Il90b2tlbiI7czo0MDoiTVJWOUxnVUViUHl6UmVjR3RFREVPS1VidEFBdUpyNDZINGZsaElHUyI7czo5OiJfcHJldmlvdXMiO2E6MTp7czozOiJ1cmwiO3M6MzA6Imh0dHBzOi8vZmVuaW5nc2Nob29sLmNvbS9sb2dpbiI7fXM6NjoiX2ZsYXNoIjthOjI6e3M6Mzoib2xkIjthOjA6e31zOjM6Im5ldyI7YTowOnt9fX0=',1793132599),('5TdbYNotjfghPKuHF8OXwhfaFL3dC7W8b0hfdupD',NULL,'43.163.112.239','Mozilla/5.0 (iPhone; CPU iPhone OS 13_2_3 like Mac OS X) AppleWebKit/605.1.15 (KHTML, like Gecko) Version/13.0.3 Mobile/15E148 Safari/604.1','YTozOntzOjY6Il90b2tlbiI7czo0MDoiZVQ0WFFoNnIxTnE3dXpzRGpRY0lWVXp0SWtPbXRUZFVaWVhrdW1hVyI7czo5OiJfcHJldmlvdXMiO2E6MTp7czozOiJ1cmwiO3M6MzQ6Imh0dHBzOi8vd3d3LmZlbmluZ3NjaG9vbC5jb20vbG9naW4iO31zOjY6Il9mbGFzaCI7YToyOntzOjM6Im9sZCI7YTowOnt9czozOiJuZXciO2E6MDp7fX19',1793086298),('6iL1VOgIbTdJMd6zRoWoDzDF6KJoHmC2wC2ZZqjK',NULL,'18.232.169.55','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/101.0.4951.64 Safari/537.36','YTozOntzOjY6Il90b2tlbiI7czo0MDoiMjc5SHQ5bVQ4RXlLRGFKR2U1N1hvTFpKQ0RRNVZSVnhRdjNONG5icSI7czo5OiJfcHJldmlvdXMiO2E6MTp7czozOiJ1cmwiO3M6MjQ6Imh0dHBzOi8vZmVuaW5nc2Nob29sLmNvbSI7fXM6NjoiX2ZsYXNoIjthOjI6e3M6Mzoib2xkIjthOjA6e31zOjM6Im5ldyI7YTowOnt9fX0=',1793052756),('7IplExcPyFLGUR6oduVkfud9PREPDcDuOrQGUXcd',NULL,'18.232.169.55','Mozilla/5.0 (iPhone; CPU iPhone OS 15_4 like Mac OS X) AppleWebKit/605.1.15 (KHTML, like Gecko) CriOS/101.0.4951.58 Mobile/15E148 Safari/604.1','YTozOntzOjY6Il90b2tlbiI7czo0MDoicjZaWkR0S254VjdlM05OWjVCSE45SERTdWUyUFo3Y200RkxaeVNCRSI7czo5OiJfcHJldmlvdXMiO2E6MTp7czozOiJ1cmwiO3M6MzA6Imh0dHBzOi8vZmVuaW5nc2Nob29sLmNvbS9sb2dpbiI7fXM6NjoiX2ZsYXNoIjthOjI6e3M6Mzoib2xkIjthOjA6e31zOjM6Im5ldyI7YTowOnt9fX0=',1793052756),('7o391I0hAwXmV2AeG28mWb0u9bIAdX98laQjdzNc',NULL,'43.164.194.198','Mozilla/5.0 (iPhone; CPU iPhone OS 13_2_3 like Mac OS X) AppleWebKit/605.1.15 (KHTML, like Gecko) Version/13.0.3 Mobile/15E148 Safari/604.1','YTozOntzOjY6Il90b2tlbiI7czo0MDoiSGtmVXUwQzZmOFp4Z3FmWnBDU211YVRWdW91TDF3N0NTcGk2YkJmYiI7czo5OiJfcHJldmlvdXMiO2E6MTp7czozOiJ1cmwiO3M6MzQ6Imh0dHBzOi8vd3d3LmZlbmluZ3NjaG9vbC5jb20vbG9naW4iO31zOjY6Il9mbGFzaCI7YToyOntzOjM6Im9sZCI7YTowOnt9czozOiJuZXciO2E6MDp7fX19',1793088927),('7xMsxC4vRAkMvTg0wopqQH0K2cvNRSAJYznnaCBH',NULL,'43.173.1.69','Mozilla/5.0 (iPhone; CPU iPhone OS 13_2_3 like Mac OS X) AppleWebKit/605.1.15 (KHTML, like Gecko) Version/13.0.3 Mobile/15E148 Safari/604.1','YTozOntzOjY6Il90b2tlbiI7czo0MDoiUlZkY1hSRnMzaXlXdzcyYm9UZktEOFdqZEttdjZjTHlYVmxtZ2Z0ZCI7czo5OiJfcHJldmlvdXMiO2E6MTp7czozOiJ1cmwiO3M6MzQ6Imh0dHBzOi8vd3d3LmZlbmluZ3NjaG9vbC5jb20vbG9naW4iO31zOjY6Il9mbGFzaCI7YToyOntzOjM6Im9sZCI7YTowOnt9czozOiJuZXciO2E6MDp7fX19',1793045890),('8ExfiWq4HhzHZZ5gDOlSybJilNCbuJ11eisBXsrI',NULL,'209.207.158.215','Mozilla/5.0 (compatible; ElevenlabsCrawler/1.0; +https://elevenlabs.io/docs/bots)','YTozOntzOjY6Il90b2tlbiI7czo0MDoiUzRJak9wOWdzaGRFVWZTdWF3VG8wb0pjVldDZ2JpaHlCUFdIbVp6dyI7czo5OiJfcHJldmlvdXMiO2E6MTp7czozOiJ1cmwiO3M6MjQ6Imh0dHBzOi8vZmVuaW5nc2Nob29sLmNvbSI7fXM6NjoiX2ZsYXNoIjthOjI6e3M6Mzoib2xkIjthOjA6e31zOjM6Im5ldyI7YTowOnt9fX0=',1793122552),('8oE5qBgD7AYjVR5Dvg87e7bHUHNqIR6E4A5Ru2zT',NULL,'82.145.210.221','Mozilla/5.0 (Linux; U; Android 16; SM-A556E Build/BP4A.251205.006; wv) AppleWebKit/537.36 (KHTML, like Gecko) Version/4.0 Chrome/155.0.8059.46 Mobile Safari/537.36 OPR/99.7.2254.2684','YTozOntzOjY6Il90b2tlbiI7czo0MDoibTg4enJMU2VsWE1sM25mbUh4ZjRzTmFPSkE4akI1RDQ4TDRPQnZCSCI7czo5OiJfcHJldmlvdXMiO2E6MTp7czozOiJ1cmwiO3M6MTM5OiJodHRwczovL2ZlbmluZ3NjaG9vbC5jb20vcGFzc3dvcmQvcmVzZXQvYjJlNzIzM2E4MGE0ZjVjZjc3ZGQ0MTI3Y2JlMGM5ZmRiMjljNmNiN2JhNjYzN2NkNjJjZjEzN2M5NjNkNGVkMT9lbWFpbD1vYnJlbXBvbmdrd2FrdTc0JTQwZ21haWwuY29tIjt9czo2OiJfZmxhc2giO2E6Mjp7czozOiJvbGQiO2E6MDp7fXM6MzoibmV3IjthOjA6e319fQ==',1793045936),('aDGmUPzOb67jULsJXD6NE8qOrxHJ4oreDBasJPcp',NULL,'79.137.65.42','Mozilla/5.0 (compatible; WebFixStudio-onderzoek/1.0; +https://webfixstudio.be; clovis.deviaene@gmail.com)','YTozOntzOjY6Il90b2tlbiI7czo0MDoiNFdZVDRiN2VPOXk3bVFuTVo2WHp0OTRJc3RqWW41MGNmQUR5YUVyaCI7czo5OiJfcHJldmlvdXMiO2E6MTp7czozOiJ1cmwiO3M6MjQ6Imh0dHBzOi8vZmVuaW5nc2Nob29sLmNvbSI7fXM6NjoiX2ZsYXNoIjthOjI6e3M6Mzoib2xkIjthOjA6e31zOjM6Im5ldyI7YTowOnt9fX0=',1793094132),('adKDhaHd9CDs4re5LF2NzNyU0oIPzkBrVGW4Ak8C',NULL,'81.196.20.141','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/124.0.0.0 Safari/537.36','YTozOntzOjY6Il90b2tlbiI7czo0MDoiSGVUTXN1MzZsNTBQZkJGSzM1eUd5ODZacjNlQXdZZDdYVHJhVno0MyI7czo5OiJfcHJldmlvdXMiO2E6MTp7czozOiJ1cmwiO3M6MzA6Imh0dHBzOi8vZmVuaW5nc2Nob29sLmNvbS9sb2dpbiI7fXM6NjoiX2ZsYXNoIjthOjI6e3M6Mzoib2xkIjthOjA6e31zOjM6Im5ldyI7YTowOnt9fX0=',1793072470),('aiseVBUDii3hJXeX2oSaIvudEVWqflCwGy9gYiTr',NULL,'77.95.9.12','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/60.0.3112.113 Safari/537.36','YToyOntzOjY6Il90b2tlbiI7czo0MDoiWXN4bno4ZTVkQmw1NndQQTNTU2xyT09TU3Bvc2ZlT0RUWm5OeGZIaiI7czo2OiJfZmxhc2giO2E6Mjp7czozOiJvbGQiO2E6MDp7fXM6MzoibmV3IjthOjA6e319fQ==',1793058502),('AXWpcuqW7Gn6OkP916aGyqXiWFvH3YZuD4GAhQEV',NULL,'119.45.238.147','Mozilla/5.0 (iPhone; CPU iPhone OS 13_2_3 like Mac OS X) AppleWebKit/605.1.15 (KHTML, like Gecko) Version/13.0.3 Mobile/15E148 Safari/604.1','YTozOntzOjY6Il90b2tlbiI7czo0MDoiTUxTczZDcExGYXlaTmExTnJqa0phOVlXTHo5OFU1bjZ3ZGJkZ3pMWSI7czo5OiJfcHJldmlvdXMiO2E6MTp7czozOiJ1cmwiO3M6MzQ6Imh0dHBzOi8vd3d3LmZlbmluZ3NjaG9vbC5jb20vbG9naW4iO31zOjY6Il9mbGFzaCI7YToyOntzOjM6Im9sZCI7YTowOnt9czozOiJuZXciO2E6MDp7fX19',1793082684),('bHZ1Q20m05uP56xbdTMn42uOJ7YFzTIQN6GBZfiX',NULL,'43.153.48.240','Mozilla/5.0 (iPhone; CPU iPhone OS 13_2_3 like Mac OS X) AppleWebKit/605.1.15 (KHTML, like Gecko) Version/13.0.3 Mobile/15E148 Safari/604.1','YTozOntzOjY6Il90b2tlbiI7czo0MDoiS015VEtIdmVGR2ZjMGRud3pVczkxdFBWUlo3WWw0SG9VY0lQNjJweiI7czo5OiJfcHJldmlvdXMiO2E6MTp7czozOiJ1cmwiO3M6MzA6Imh0dHBzOi8vZmVuaW5nc2Nob29sLmNvbS9sb2dpbiI7fXM6NjoiX2ZsYXNoIjthOjI6e3M6Mzoib2xkIjthOjA6e31zOjM6Im5ldyI7YTowOnt9fX0=',1793077877),('bpnnNl5UUaOXQxmMblaDCEnA9iF4AJcqM4hNvxbA',NULL,'43.166.130.123','Mozilla/5.0 (iPhone; CPU iPhone OS 13_2_3 like Mac OS X) AppleWebKit/605.1.15 (KHTML, like Gecko) Version/13.0.3 Mobile/15E148 Safari/604.1','YTozOntzOjY6Il90b2tlbiI7czo0MDoieWlkakdRM0NraDNXeDJnMXBWbTB2dVpia3JtaUtzTmJvcTIzSlJSViI7czo5OiJfcHJldmlvdXMiO2E6MTp7czozOiJ1cmwiO3M6MzQ6Imh0dHBzOi8vd3d3LmZlbmluZ3NjaG9vbC5jb20vbG9naW4iO31zOjY6Il9mbGFzaCI7YToyOntzOjM6Im9sZCI7YTowOnt9czozOiJuZXciO2E6MDp7fX19',1793078325),('bWdOOT19cffpPShA18wJRWe16tSJJxN7WkOib7F9',NULL,'47.254.47.156','Mozilla/5.0 (iPhone; CPU iPhone OS 13_2_3 like Mac OS X) AppleWebKit/605.1.15 (KHTML, like Gecko) Version/13.0.3 Mobile/15E148 Safari/604.1','YTozOntzOjY6Il90b2tlbiI7czo0MDoiYkZ4cDM2SWk5c2YzM1hhdEcxZFFhVXFKWGdDbWxhbDduenBnU3gzeCI7czo5OiJfcHJldmlvdXMiO2E6MTp7czozOiJ1cmwiO3M6MzA6Imh0dHBzOi8vZmVuaW5nc2Nob29sLmNvbS9sb2dpbiI7fXM6NjoiX2ZsYXNoIjthOjI6e3M6Mzoib2xkIjthOjA6e31zOjM6Im5ldyI7YTowOnt9fX0=',1793142576),('C9NBUeNu17lvEU0WytWcrDgrHH4B3NLH8GHoio5c',NULL,'139.155.136.89','Mozilla/5.0 (iPhone; CPU iPhone OS 13_2_3 like Mac OS X) AppleWebKit/605.1.15 (KHTML, like Gecko) Version/13.0.3 Mobile/15E148 Safari/604.1','YTozOntzOjY6Il90b2tlbiI7czo0MDoiTHczWElqb2ZpUGNuZElUOWhBaEhKamFHVGVyRTlKUGdvWW54UkxRQiI7czo5OiJfcHJldmlvdXMiO2E6MTp7czozOiJ1cmwiO3M6Mjg6Imh0dHBzOi8vd3d3LmZlbmluZ3NjaG9vbC5jb20iO31zOjY6Il9mbGFzaCI7YToyOntzOjM6Im9sZCI7YTowOnt9czozOiJuZXciO2E6MDp7fX19',1793122629),('CxN6I0C6KdBBSTK2yVrfEL8pVcrIKhVEBUpYPT1N',NULL,'205.169.39.56','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/117.0.5938.132 Safari/537.36','YTozOntzOjY6Il90b2tlbiI7czo0MDoiTWI3RzM2U3NLZWpjVmR6ZjNOcEVpeTNVcTF0SWgxWnl2STZzbjNWayI7czo5OiJfcHJldmlvdXMiO2E6MTp7czozOiJ1cmwiO3M6MzA6Imh0dHBzOi8vZmVuaW5nc2Nob29sLmNvbS9sb2dpbiI7fXM6NjoiX2ZsYXNoIjthOjI6e3M6Mzoib2xkIjthOjA6e31zOjM6Im5ldyI7YTowOnt9fX0=',1793062377),('dBLt6JzBK00HTkU4DHh4lLCoHAFNGW5OogiLPrRr',19,'154.163.139.121','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/155.0.0.0 Safari/537.36 Edg/155.0.0.0','YTo1OntzOjY6Il90b2tlbiI7czo0MDoicG5pcEZtVHowOEdDV1dmMzFJaUM5Y3VWMUtKc1R1UkFpaDFBMVVHQiI7czo5OiJfcHJldmlvdXMiO2E6MTp7czozOiJ1cmwiO3M6MzI6Imh0dHBzOi8vZmVuaW5nc2Nob29sLmNvbS9yZXN1bHRzIjt9czo2OiJfZmxhc2giO2E6Mjp7czozOiJvbGQiO2E6MDp7fXM6MzoibmV3IjthOjA6e319czo1MDoibG9naW5fd2ViXzU5YmEzNmFkZGMyYjJmOTQwMTU4MGYwMTRjN2Y1OGVhNGUzMDk4OWQiO2k6MTk7czoxMzoibGFzdF9hY3Rpdml0eSI7aToxNzkzMTAyNTk1O30=',1793102725),('DdobgW3rxvl65prWhfcjRFnNSggKzUB8bWoEA91M',NULL,'173.249.63.80','Mozilla/5.0 (X11; Ubuntu; Linux x86_64; rv:131.0) Gecko/20100101 Firefox/131.0','YTozOntzOjY6Il90b2tlbiI7czo0MDoid0VTdjR3UkFoUTBOd0hVMm5EZVFZRjVSNjNxNEpEb0xwV0p6WG5QcCI7czo5OiJfcHJldmlvdXMiO2E6MTp7czozOiJ1cmwiO3M6MjQ6Imh0dHBzOi8vZmVuaW5nc2Nob29sLmNvbSI7fXM6NjoiX2ZsYXNoIjthOjI6e3M6Mzoib2xkIjthOjA6e31zOjM6Im5ldyI7YTowOnt9fX0=',1793050098),('EDS2hkeDP2fQzOU4jqZr16NQsHVPQHrMT0zXozRs',NULL,'18.232.169.55','Mozilla/5.0 (Macintosh; Intel Mac OS X 10_11_5) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/51.0.2704.84 Safari/537.36','YTozOntzOjY6Il90b2tlbiI7czo0MDoiVnU1aVdFQTZ3VzlQV05qYlhMSGViNnRTdVM0Tk81UUVWc3pKOHBhZyI7czo5OiJfcHJldmlvdXMiO2E6MTp7czozOiJ1cmwiO3M6MzA6Imh0dHBzOi8vZmVuaW5nc2Nob29sLmNvbS9sb2dpbiI7fXM6NjoiX2ZsYXNoIjthOjI6e3M6Mzoib2xkIjthOjA6e31zOjM6Im5ldyI7YTowOnt9fX0=',1793052756),('EiUwsLNCx74cXvKUvkR6fKn8GjS5xx53VBcblOfN',NULL,'159.69.248.113','PipericBot/1.0 (+https://piperic.com/bot)','YTozOntzOjY6Il90b2tlbiI7czo0MDoicVlVQlBOQnpMSUx0ZmJCS2FOaWhya2M3WHZBWU1CWjVGUUV4VzVMOSI7czo5OiJfcHJldmlvdXMiO2E6MTp7czozOiJ1cmwiO3M6MzA6Imh0dHBzOi8vZmVuaW5nc2Nob29sLmNvbS9sb2dpbiI7fXM6NjoiX2ZsYXNoIjthOjI6e3M6Mzoib2xkIjthOjA6e31zOjM6Im5ldyI7YTowOnt9fX0=',1793112483),('epe4i500WUSEYKlzyAwUVsxKUCYg0V8o0MItCm8I',NULL,'43.165.4.2','Mozilla/5.0 (iPhone; CPU iPhone OS 13_2_3 like Mac OS X) AppleWebKit/605.1.15 (KHTML, like Gecko) Version/13.0.3 Mobile/15E148 Safari/604.1','YTozOntzOjY6Il90b2tlbiI7czo0MDoiZzNRMm1vcUVvTVVIZzBvQnNsUU1URWNrSk1oSzRhS3Uyek9pYmhUWiI7czo5OiJfcHJldmlvdXMiO2E6MTp7czozOiJ1cmwiO3M6MzQ6Imh0dHBzOi8vd3d3LmZlbmluZ3NjaG9vbC5jb20vbG9naW4iO31zOjY6Il9mbGFzaCI7YToyOntzOjM6Im9sZCI7YTowOnt9czozOiJuZXciO2E6MDp7fX19',1793070610),('EtSVNQkI2gloclb0AX8itng6aUAhZAIZCC2r6s7A',NULL,'79.137.65.42','Mozilla/5.0 (compatible; WebFixStudio-onderzoek/1.0; +https://webfixstudio.be; clovis.deviaene@gmail.com)','YTozOntzOjY6Il90b2tlbiI7czo0MDoiRnhZMmV2TzBNZkVTUW5mRVRZYnViMVJLTXRJcUY5ODBjN0toV1Z5cCI7czo5OiJfcHJldmlvdXMiO2E6MTp7czozOiJ1cmwiO3M6MzA6Imh0dHBzOi8vZmVuaW5nc2Nob29sLmNvbS9sb2dpbiI7fXM6NjoiX2ZsYXNoIjthOjI6e3M6Mzoib2xkIjthOjA6e31zOjM6Im5ldyI7YTowOnt9fX0=',1793094132),('Fy0eilsRRi0C1RI7hQfqwUfvOCtOctKwzAXHXio0',NULL,'43.134.163.229','Mozilla/5.0 (iPhone; CPU iPhone OS 13_2_3 like Mac OS X) AppleWebKit/605.1.15 (KHTML, like Gecko) Version/13.0.3 Mobile/15E148 Safari/604.1','YTozOntzOjY6Il90b2tlbiI7czo0MDoiYWZBUG1OdjAxVFRKUElyV3V3d1RLUVBiWVRpanIzMUlEZFgyNWF0TSI7czo5OiJfcHJldmlvdXMiO2E6MTp7czozOiJ1cmwiO3M6MzQ6Imh0dHBzOi8vd3d3LmZlbmluZ3NjaG9vbC5jb20vbG9naW4iO31zOjY6Il9mbGFzaCI7YToyOntzOjM6Im9sZCI7YTowOnt9czozOiJuZXciO2E6MDp7fX19',1793113747),('gf8bUNkyAXM3px2YvfvtXVgyuNHklTmRJCrclpsF',NULL,'147.78.240.128','webapp-mapper/0.1 (public technical analysis)','YTozOntzOjY6Il90b2tlbiI7czo0MDoidXRiNFlDcEJkcXZaVlQwdGtsY2Qya0tqQ2ZCM0NWWktCeGw3OWhxZiI7czo5OiJfcHJldmlvdXMiO2E6MTp7czozOiJ1cmwiO3M6MjQ6Imh0dHBzOi8vZmVuaW5nc2Nob29sLmNvbSI7fXM6NjoiX2ZsYXNoIjthOjI6e3M6Mzoib2xkIjthOjA6e31zOjM6Im5ldyI7YTowOnt9fX0=',1793132599),('gYJkYn5seM8Tc92cbarBio7IMhHGzwZ3Kx27UcLn',NULL,'43.135.138.128','Mozilla/5.0 (iPhone; CPU iPhone OS 13_2_3 like Mac OS X) AppleWebKit/605.1.15 (KHTML, like Gecko) Version/13.0.3 Mobile/15E148 Safari/604.1','YTozOntzOjY6Il90b2tlbiI7czo0MDoidENKV0JmV3B6eGcwTTdhVHZiUmRUQ1prdW9FWXdsT0V2a0QwM3BaciI7czo5OiJfcHJldmlvdXMiO2E6MTp7czozOiJ1cmwiO3M6MzQ6Imh0dHBzOi8vd3d3LmZlbmluZ3NjaG9vbC5jb20vbG9naW4iO31zOjY6Il9mbGFzaCI7YToyOntzOjM6Im9sZCI7YTowOnt9czozOiJuZXciO2E6MDp7fX19',1793063610),('H21syZdwpbZtqvKb8dUha3kE3YCpQagFGVLaGOyG',NULL,'85.25.46.192','Mozilla/5.0','YTozOntzOjY6Il90b2tlbiI7czo0MDoiUTl1SmM3eTJhd05iWFRRM3NwWW9WaEgwY0lQVTVSdDVsRTZaMjVwZiI7czo5OiJfcHJldmlvdXMiO2E6MTp7czozOiJ1cmwiO3M6MjQ6Imh0dHBzOi8vZmVuaW5nc2Nob29sLmNvbSI7fXM6NjoiX2ZsYXNoIjthOjI6e3M6Mzoib2xkIjthOjA6e31zOjM6Im5ldyI7YTowOnt9fX0=',1793142896),('h6KkYiuPRxpCHSt3EGfV2jYKk2yy4jlgmwayMOVA',NULL,'139.155.134.17','Mozilla/5.0 (iPhone; CPU iPhone OS 13_2_3 like Mac OS X) AppleWebKit/605.1.15 (KHTML, like Gecko) Version/13.0.3 Mobile/15E148 Safari/604.1','YTozOntzOjY6Il90b2tlbiI7czo0MDoieFMzVEEzMU5VWlRUdGNJV2xtMFo3a2RCUkh5NkwzWERoM05aMHlkZCI7czo5OiJfcHJldmlvdXMiO2E6MTp7czozOiJ1cmwiO3M6MzA6Imh0dHBzOi8vZmVuaW5nc2Nob29sLmNvbS9sb2dpbiI7fXM6NjoiX2ZsYXNoIjthOjI6e3M6Mzoib2xkIjthOjA6e31zOjM6Im5ldyI7YTowOnt9fX0=',1793061869),('HJBFcafNy2kXdoXFmH5cwpMfCOJi2kkBHZu0PjWp',NULL,'47.79.205.202','Mozilla/5.0 (Linux; Android 10; K) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/132.0.0.0 Mobile Safari/537.36','YTozOntzOjY6Il90b2tlbiI7czo0MDoiZU9ncktCTjd4Q0tseUQ1aWZISExSWVRSTDV0dm5abDU3Nng2QzdzOSI7czo5OiJfcHJldmlvdXMiO2E6MTp7czozOiJ1cmwiO3M6Mzk6Imh0dHBzOi8vZmVuaW5nc2Nob29sLmNvbS9wYXNzd29yZC9yZXNldCI7fXM6NjoiX2ZsYXNoIjthOjI6e3M6Mzoib2xkIjthOjA6e31zOjM6Im5ldyI7YTowOnt9fX0=',1793067695),('hJozADGgbebArVyrudwXgp3WFyjIyJ4HKfMnrdYp',NULL,'98.88.70.84','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/91.0.4472.124 Safari/537.36','YTozOntzOjY6Il90b2tlbiI7czo0MDoiY2E3UHpjcm1IRVpIWHlkSmxHNEpPOUF5Q1Z5MUtVNGxlTXRueEN3UCI7czo5OiJfcHJldmlvdXMiO2E6MTp7czozOiJ1cmwiO3M6MjQ6Imh0dHBzOi8vZmVuaW5nc2Nob29sLmNvbSI7fXM6NjoiX2ZsYXNoIjthOjI6e3M6Mzoib2xkIjthOjA6e31zOjM6Im5ldyI7YTowOnt9fX0=',1793136786),('HpRnqwFC76TYK1HuaE1DJIfwuV56FgPE8HkmQpx4',NULL,'43.134.78.217','Mozilla/5.0 (iPhone; CPU iPhone OS 13_2_3 like Mac OS X) AppleWebKit/605.1.15 (KHTML, like Gecko) Version/13.0.3 Mobile/15E148 Safari/604.1','YTozOntzOjY6Il90b2tlbiI7czo0MDoiWVJPalpGTmdvbWx5NDlzSHBUaUlzYzFCbFNLQ0dTZnBvMXh5MFAydyI7czo5OiJfcHJldmlvdXMiO2E6MTp7czozOiJ1cmwiO3M6MzA6Imh0dHBzOi8vZmVuaW5nc2Nob29sLmNvbS9sb2dpbiI7fXM6NjoiX2ZsYXNoIjthOjI6e3M6Mzoib2xkIjthOjA6e31zOjM6Im5ldyI7YTowOnt9fX0=',1793088696),('HPvNtj5bcbhlG3ulJVOsC2lXYrBAjTEW9Pk4ddcD',NULL,'85.25.46.192','Mozilla/5.0','YTozOntzOjY6Il90b2tlbiI7czo0MDoiSTZXNkJ6VjhORkprYThOZERZcUlzSnpKTTRDZ0Q5YkZReE5Sb1BvQSI7czo5OiJfcHJldmlvdXMiO2E6MTp7czozOiJ1cmwiO3M6MzA6Imh0dHBzOi8vZmVuaW5nc2Nob29sLmNvbS9sb2dpbiI7fXM6NjoiX2ZsYXNoIjthOjI6e3M6Mzoib2xkIjthOjA6e31zOjM6Im5ldyI7YTowOnt9fX0=',1793047447),('hPyUSIKu5FHh5biXovPY46Nw4mNPdAXJmNugHqtK',NULL,'54.174.104.1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/114.0.0.0 Safari/537.36','YTozOntzOjY6Il90b2tlbiI7czo0MDoiSzkxS05zMlE4Y1h0QVJ1QkZLWHpPUE11RGFVMHg5OEVvSFBWbjBSTSI7czo5OiJfcHJldmlvdXMiO2E6MTp7czozOiJ1cmwiO3M6MjQ6Imh0dHBzOi8vZmVuaW5nc2Nob29sLmNvbSI7fXM6NjoiX2ZsYXNoIjthOjI6e3M6Mzoib2xkIjthOjA6e31zOjM6Im5ldyI7YTowOnt9fX0=',1793118430),('IC7OouuyZKonQTpiPsPvktWlyFN5OloF3TtnNzBV',NULL,'217.199.247.56','Python/3.11 aiohttp/3.13.5','YTozOntzOjY6Il90b2tlbiI7czo0MDoic0thVHd0Yld3UDBTcTJKQ0t5YmlwbkdjUzFNd1BHVW5MMGtkZkZwQSI7czo5OiJfcHJldmlvdXMiO2E6MTp7czozOiJ1cmwiO3M6MzA6Imh0dHBzOi8vZmVuaW5nc2Nob29sLmNvbS9sb2dpbiI7fXM6NjoiX2ZsYXNoIjthOjI6e3M6Mzoib2xkIjthOjA6e31zOjM6Im5ldyI7YTowOnt9fX0=',1793138150),('IRTsGvilGF85hmZpAKNzFcAyhi5zrnHyBi4KDCMw',NULL,'43.164.0.96','Mozilla/5.0 (iPhone; CPU iPhone OS 13_2_3 like Mac OS X) AppleWebKit/605.1.15 (KHTML, like Gecko) Version/13.0.3 Mobile/15E148 Safari/604.1','YTozOntzOjY6Il90b2tlbiI7czo0MDoiaUVrSnl3WVlNd2owVktFZ3h4VVM1TklmeHFYbXJnUmk3QmpUN3RFeSI7czo5OiJfcHJldmlvdXMiO2E6MTp7czozOiJ1cmwiO3M6MzA6Imh0dHBzOi8vZmVuaW5nc2Nob29sLmNvbS9sb2dpbiI7fXM6NjoiX2ZsYXNoIjthOjI6e3M6Mzoib2xkIjthOjA6e31zOjM6Im5ldyI7YTowOnt9fX0=',1793095392),('JkwlfjwrplVqxHbQKqRhnxMnAVgvvy7O99OSncyx',NULL,'47.254.47.156','Mozilla/5.0 (iPhone; CPU iPhone OS 13_2_3 like Mac OS X) AppleWebKit/605.1.15 (KHTML, like Gecko) Version/13.0.3 Mobile/15E148 Safari/604.1','YTozOntzOjY6Il90b2tlbiI7czo0MDoiTnZKNWI0QmRCMm5LRVgxZEtsaDBzREU2a3RrZTF0Z2h4UlhFMnNkSiI7czo5OiJfcHJldmlvdXMiO2E6MTp7czozOiJ1cmwiO3M6MzA6Imh0dHBzOi8vZmVuaW5nc2Nob29sLmNvbS9sb2dpbiI7fXM6NjoiX2ZsYXNoIjthOjI6e3M6Mzoib2xkIjthOjA6e31zOjM6Im5ldyI7YTowOnt9fX0=',1793065968),('JPZy0DzpJwN7etbjBFNnJawXEklogeoDbQdoI7IE',NULL,'47.89.129.126','Mozilla/5.0 (iPhone; CPU iPhone OS 13_2_3 like Mac OS X) AppleWebKit/605.1.15 (KHTML, like Gecko) Version/13.0.3 Mobile/15E148 Safari/604.1','YTozOntzOjY6Il90b2tlbiI7czo0MDoiclo2eG1ta1NpT1VjRlRJaEl6bVNQY1BzaVZmaTdhUGc2OFBFeng4NSI7czo5OiJfcHJldmlvdXMiO2E6MTp7czozOiJ1cmwiO3M6MzA6Imh0dHBzOi8vZmVuaW5nc2Nob29sLmNvbS9sb2dpbiI7fXM6NjoiX2ZsYXNoIjthOjI6e3M6Mzoib2xkIjthOjA6e31zOjM6Im5ldyI7YTowOnt9fX0=',1793127832),('jUwG00dESIS6DR6VHyrF8dgwrDsGNaIaPEfb43qb',NULL,'150.109.230.210','Mozilla/5.0 (iPhone; CPU iPhone OS 13_2_3 like Mac OS X) AppleWebKit/605.1.15 (KHTML, like Gecko) Version/13.0.3 Mobile/15E148 Safari/604.1','YTozOntzOjY6Il90b2tlbiI7czo0MDoiMzFCamlvU0E1a29DcTdIWlVyNjZKNVNqNWZoQ1ZYSU56S2ZTM3FBciI7czo5OiJfcHJldmlvdXMiO2E6MTp7czozOiJ1cmwiO3M6MzA6Imh0dHBzOi8vZmVuaW5nc2Nob29sLmNvbS9sb2dpbiI7fXM6NjoiX2ZsYXNoIjthOjI6e3M6Mzoib2xkIjthOjA6e31zOjM6Im5ldyI7YTowOnt9fX0=',1793131817),('k25NOR9ChWvLZs6hkcfLxEhi2A2FqbUVjx69Ymxp',NULL,'5.39.202.123','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/60.0.3112.113 Safari/537.36','YTozOntzOjY6Il90b2tlbiI7czo0MDoieGo0RGgydm9xWmVIcGpjdXhvYlNsUWdqbzVGakxPZ1ZwcEFuMHlpYSI7czo5OiJfcHJldmlvdXMiO2E6MTp7czozOiJ1cmwiO3M6MzQ6Imh0dHBzOi8vd3d3LmZlbmluZ3NjaG9vbC5jb20vbG9naW4iO31zOjY6Il9mbGFzaCI7YToyOntzOjM6Im9sZCI7YTowOnt9czozOiJuZXciO2E6MDp7fX19',1793058455),('KgUTGGkgtNzB3TQfa9qjLKM6UAvs5cfFgGVDpU2Z',NULL,'98.88.70.84','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/91.0.4472.124 Safari/537.36','YTozOntzOjY6Il90b2tlbiI7czo0MDoiY0Z1SG1WYVZxRlhiaUhEZFE2WFJNNnVLM1pKdUZETGc4eXdYSHdTcyI7czo5OiJfcHJldmlvdXMiO2E6MTp7czozOiJ1cmwiO3M6Mjg6Imh0dHBzOi8vd3d3LmZlbmluZ3NjaG9vbC5jb20iO31zOjY6Il9mbGFzaCI7YToyOntzOjM6Im9sZCI7YTowOnt9czozOiJuZXciO2E6MDp7fX19',1793136787),('kmapUOzrb6TSmS3HmBdYJ3KDUDxY1YxssWVx8HMe',NULL,'102.176.75.97','Mozilla/5.0 (Linux; Android 10; K) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/151.0.0.0 Mobile Safari/537.36','YTozOntzOjY6Il90b2tlbiI7czo0MDoibUd1TU5mMGV1YlQ2T3Exbk9vVGdiQVNlQktHVDBUZmhscWNxaUp6SiI7czo5OiJfcHJldmlvdXMiO2E6MTp7czozOiJ1cmwiO3M6MzA6Imh0dHBzOi8vZmVuaW5nc2Nob29sLmNvbS9sb2dpbiI7fXM6NjoiX2ZsYXNoIjthOjI6e3M6Mzoib2xkIjthOjA6e31zOjM6Im5ldyI7YTowOnt9fX0=',1793045952),('kSBOyaCpDqB7LRsLegGXXc7rycg1sGpjN673bYEQ',NULL,'188.245.193.111','Mozilla/5.0 (Macintosh; Intel Mac OS X 10_15_7) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/122.0.0.0 Safari/537.36','YTozOntzOjY6Il90b2tlbiI7czo0MDoiNXFCY1JQQ0VuY01nRlRnTnZqSWdNaUFxYll2TzVzMVNTMlNQaFJqUiI7czo5OiJfcHJldmlvdXMiO2E6MTp7czozOiJ1cmwiO3M6MzQ6Imh0dHBzOi8vd3d3LmZlbmluZ3NjaG9vbC5jb20vbG9naW4iO31zOjY6Il9mbGFzaCI7YToyOntzOjM6Im9sZCI7YTowOnt9czozOiJuZXciO2E6MDp7fX19',1793076573),('l55npWiz92HJaGww5Lwkc4u9gkNbnkPsoqkhRW45',NULL,'188.245.193.111','Mozilla/5.0 (Macintosh; Intel Mac OS X 10_15_7) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/122.0.0.0 Safari/537.36','YTozOntzOjY6Il90b2tlbiI7czo0MDoiMHVWTkVzQ0lxc0tJNUVsRGhlZk5RM2FqY1poWURCVFdMa2IzNGQ5bCI7czo5OiJfcHJldmlvdXMiO2E6MTp7czozOiJ1cmwiO3M6MzQ6Imh0dHBzOi8vd3d3LmZlbmluZ3NjaG9vbC5jb20vbG9naW4iO31zOjY6Il9mbGFzaCI7YToyOntzOjM6Im9sZCI7YTowOnt9czozOiJuZXciO2E6MDp7fX19',1793049222),('LbOVFwEOuQo1gPGuQxfFKOaCB3bmjRyKUrYRInT1',NULL,'43.155.27.244','Mozilla/5.0 (iPhone; CPU iPhone OS 13_2_3 like Mac OS X) AppleWebKit/605.1.15 (KHTML, like Gecko) Version/13.0.3 Mobile/15E148 Safari/604.1','YTozOntzOjY6Il90b2tlbiI7czo0MDoiVExqbWRUWVpyM01KMkpwVVlHSUhPeXJQVG00NjVVclI5V0ZTdlY1ZCI7czo5OiJfcHJldmlvdXMiO2E6MTp7czozOiJ1cmwiO3M6MzQ6Imh0dHBzOi8vd3d3LmZlbmluZ3NjaG9vbC5jb20vbG9naW4iO31zOjY6Il9mbGFzaCI7YToyOntzOjM6Im9sZCI7YTowOnt9czozOiJuZXciO2E6MDp7fX19',1793106898),('LchoySD8AW71sRwgeWQLshqNsiFtLfLVjKAPqPX9',NULL,'77.95.9.12','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/60.0.3112.113 Safari/537.36','YToyOntzOjY6Il90b2tlbiI7czo0MDoianpVUkNKTWtISEpCS1lka1ZnalliT1NDZEFaT0M2YlZITENyc0VpTiI7czo2OiJfZmxhc2giO2E6Mjp7czozOiJvbGQiO2E6MDp7fXM6MzoibmV3IjthOjA6e319fQ==',1793058480),('LliciJxyJHYdgZNmiyzNdZW2ReZtubG3yALojjpE',NULL,'113.31.186.197','Dalvik/2.1.0 (Linux; U; Android 9.0; ZTE BA520 Build/MRA58K)','YTozOntzOjY6Il90b2tlbiI7czo0MDoidE5WbUVTN3RKdWF0N0xzVkM3SWpXSTF6THpYQWU0WlpianYzcTNLZCI7czo5OiJfcHJldmlvdXMiO2E6MTp7czozOiJ1cmwiO3M6MzA6Imh0dHBzOi8vZmVuaW5nc2Nob29sLmNvbS9sb2dpbiI7fXM6NjoiX2ZsYXNoIjthOjI6e3M6Mzoib2xkIjthOjA6e31zOjM6Im5ldyI7YTowOnt9fX0=',1793071281),('LRvRGjOMaAIFUjSILaTGs5L1siQcf6lZLelW9WPA',NULL,'43.167.239.66','Mozilla/5.0 (iPhone; CPU iPhone OS 13_2_3 like Mac OS X) AppleWebKit/605.1.15 (KHTML, like Gecko) Version/13.0.3 Mobile/15E148 Safari/604.1','YTozOntzOjY6Il90b2tlbiI7czo0MDoiaVpLYXpWMG9xdUJHS0VzQXVHM1RFeVU3cm01NUpDbXdVNGlvNkNiTyI7czo5OiJfcHJldmlvdXMiO2E6MTp7czozOiJ1cmwiO3M6MzA6Imh0dHBzOi8vZmVuaW5nc2Nob29sLmNvbS9sb2dpbiI7fXM6NjoiX2ZsYXNoIjthOjI6e3M6Mzoib2xkIjthOjA6e31zOjM6Im5ldyI7YTowOnt9fX0=',1793080292),('mJykdVdnLCJb5p4TQk92LkGxsprIqkErSIAXhc71',NULL,'47.89.129.126','Mozilla/5.0 (iPhone; CPU iPhone OS 13_2_3 like Mac OS X) AppleWebKit/605.1.15 (KHTML, like Gecko) Version/13.0.3 Mobile/15E148 Safari/604.1','YTozOntzOjY6Il90b2tlbiI7czo0MDoicnRHcVBWWlV1cXlDbU53T3dWWWVFUU9iRmRONUw2OW9nTmkxcWdNViI7czo5OiJfcHJldmlvdXMiO2E6MTp7czozOiJ1cmwiO3M6MzA6Imh0dHBzOi8vZmVuaW5nc2Nob29sLmNvbS9sb2dpbiI7fXM6NjoiX2ZsYXNoIjthOjI6e3M6Mzoib2xkIjthOjA6e31zOjM6Im5ldyI7YTowOnt9fX0=',1793096887),('mLBno5gC04Z8oW1yVRYyGZSqs4O8ncFYmhLq8IDy',NULL,'188.245.193.111','Mozilla/5.0 (Macintosh; Intel Mac OS X 10_15_7) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/122.0.0.0 Safari/537.36','YTozOntzOjY6Il90b2tlbiI7czo0MDoiUVlEeVVIallFOGhkcGIxdjhvWFdKQmJvcDFycVdraDhqWnpCM2QzdSI7czo5OiJfcHJldmlvdXMiO2E6MTp7czozOiJ1cmwiO3M6MzA6Imh0dHBzOi8vZmVuaW5nc2Nob29sLmNvbS9sb2dpbiI7fXM6NjoiX2ZsYXNoIjthOjI6e3M6Mzoib2xkIjthOjA6e31zOjM6Im5ldyI7YTowOnt9fX0=',1793076575),('mR2owBAmk668ZfbDfnTjOg6C73dtWYVHtr0ynmcI',NULL,'23.22.243.211','Mozilla/5.0 (Macintosh; Intel Mac OS X 10_15_7) AppleWebKit/605.1.15 (KHTML, like Gecko) Version/18.5 Safari/605.1.15','YTozOntzOjY6Il90b2tlbiI7czo0MDoiblVSSWp0dEpjcm45OVBrZlhsWE9qalRsdksyQUdXYzU5Mkd2SDhONiI7czo5OiJfcHJldmlvdXMiO2E6MTp7czozOiJ1cmwiO3M6MzQ6Imh0dHBzOi8vd3d3LmZlbmluZ3NjaG9vbC5jb20vbG9naW4iO31zOjY6Il9mbGFzaCI7YToyOntzOjM6Im9sZCI7YTowOnt9czozOiJuZXciO2E6MDp7fX19',1793118430),('NCaCJXe8XOx6rKMKERq2ViAtJ6Vwao04UKHAsFl5',NULL,'43.166.247.82','Mozilla/5.0 (iPhone; CPU iPhone OS 13_2_3 like Mac OS X) AppleWebKit/605.1.15 (KHTML, like Gecko) Version/13.0.3 Mobile/15E148 Safari/604.1','YTozOntzOjY6Il90b2tlbiI7czo0MDoiY0ZhemxIRUNKNHR4Y0JSazViMm54QXpVTjJ0Q2k1R0xYS2w2VXVCMSI7czo5OiJfcHJldmlvdXMiO2E6MTp7czozOiJ1cmwiO3M6MzA6Imh0dHBzOi8vZmVuaW5nc2Nob29sLmNvbS9sb2dpbiI7fXM6NjoiX2ZsYXNoIjthOjI6e3M6Mzoib2xkIjthOjA6e31zOjM6Im5ldyI7YTowOnt9fX0=',1793106085),('NOy4kuTnhHXGxFAe7VTy9sCX0B9h0UB87FgANuMC',NULL,'5.39.202.123','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/60.0.3112.113 Safari/537.36','YTozOntzOjY6Il90b2tlbiI7czo0MDoidUd5UXdaMWdYSkI1S29meXJGT01CNjNGZFZpNG9kTW5LZGZMdEE2biI7czo5OiJfcHJldmlvdXMiO2E6MTp7czozOiJ1cmwiO3M6Mjg6Imh0dHBzOi8vd3d3LmZlbmluZ3NjaG9vbC5jb20iO31zOjY6Il9mbGFzaCI7YToyOntzOjM6Im9sZCI7YTowOnt9czozOiJuZXciO2E6MDp7fX19',1793058454),('NPRV9EqDUd6MgejIIaLTj1oBakgRdSSVUeYO2b0U',NULL,'85.25.46.192','Mozilla/5.0','YTozOntzOjY6Il90b2tlbiI7czo0MDoiaXl3SzcwRk9RRjQ1eDRGUmR2MkJaaHg0enNST2VNeGVqMGNxNXZrdiI7czo5OiJfcHJldmlvdXMiO2E6MTp7czozOiJ1cmwiO3M6MjQ6Imh0dHBzOi8vZmVuaW5nc2Nob29sLmNvbSI7fXM6NjoiX2ZsYXNoIjthOjI6e3M6Mzoib2xkIjthOjA6e31zOjM6Im5ldyI7YTowOnt9fX0=',1793047446),('nwYP7z470twicpDSMR9VuPXLq5GXNDHCuCirqWr3',NULL,'113.31.186.197','Mozilla/5.0 (Macintosh; Intel Mac OS X 10_11) AppleWebKit/601.1.27 (KHTML, like Gecko) Chrome/47.0.2526.106 Safari/601.1.27','YTozOntzOjY6Il90b2tlbiI7czo0MDoiTHVTM3ZFVEZMV2QwMHFFNEdkcXh2OGZ4dnZmR1Z0cU5TanQ0MjJQZCI7czo5OiJfcHJldmlvdXMiO2E6MTp7czozOiJ1cmwiO3M6MzA6Imh0dHBzOi8vZmVuaW5nc2Nob29sLmNvbS9sb2dpbiI7fXM6NjoiX2ZsYXNoIjthOjI6e3M6Mzoib2xkIjthOjA6e31zOjM6Im5ldyI7YTowOnt9fX0=',1793071616),('OnbACYRy2xpWgo3btYipk31IlDrrMkhujNnsdNFM',NULL,'188.245.193.111','Mozilla/5.0 (Macintosh; Intel Mac OS X 10_15_7) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/122.0.0.0 Safari/537.36','YTozOntzOjY6Il90b2tlbiI7czo0MDoidjk5YWRUdVJlU3oxZm00SFc2T291MXRYRVJ0bWd5a2JzTERJclFmMCI7czo5OiJfcHJldmlvdXMiO2E6MTp7czozOiJ1cmwiO3M6MzA6Imh0dHBzOi8vZmVuaW5nc2Nob29sLmNvbS9sb2dpbiI7fXM6NjoiX2ZsYXNoIjthOjI6e3M6Mzoib2xkIjthOjA6e31zOjM6Im5ldyI7YTowOnt9fX0=',1793049222),('oTr0uLAnKd3HvWj8kRKbfqcZxGeUjauZNnNUcUDJ',NULL,'81.196.20.141','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/124.0.0.0 Safari/537.36','YTozOntzOjY6Il90b2tlbiI7czo0MDoiajBESldxb3RKWkh1MDBkcVN1TVZpMmpWQWUzQ3d1Z2ZYSnJZNXdUMSI7czo5OiJfcHJldmlvdXMiO2E6MTp7czozOiJ1cmwiO3M6MjQ6Imh0dHBzOi8vZmVuaW5nc2Nob29sLmNvbSI7fXM6NjoiX2ZsYXNoIjthOjI6e3M6Mzoib2xkIjthOjA6e31zOjM6Im5ldyI7YTowOnt9fX0=',1793072470),('pikEdu4f0b3XldnbtwuMQHVqHI4XHo8gCtjOdP4U',NULL,'113.31.186.197','Mozilla/5.0 (Windows NT 5.1) AppleWebKit/534.25 (KHTML, like Gecko) Chrome/12.0.706.0 Safari/534.25','YTozOntzOjY6Il90b2tlbiI7czo0MDoiTko5WGFjNDVaWXZwQTZYS1pXSUt6aDFjbVVSSzVEcUt5YTBpbDBZZSI7czo5OiJfcHJldmlvdXMiO2E6MTp7czozOiJ1cmwiO3M6MjQ6Imh0dHBzOi8vZmVuaW5nc2Nob29sLmNvbSI7fXM6NjoiX2ZsYXNoIjthOjI6e3M6Mzoib2xkIjthOjA6e31zOjM6Im5ldyI7YTowOnt9fX0=',1793071296),('Pub2xBUrlqqwdtSETQyYfhIBluCrMP1xs6F7VRyQ',NULL,'35.199.81.164','Mozilla/5.0 (X11; Linux x86_64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/131.0.0.0 Safari/537.36','YTozOntzOjY6Il90b2tlbiI7czo0MDoiREdnU1JFMFNhZEhDVjF1eGhLd1J6M3JMNkk0a0JlS09tcTZFUmZ4MyI7czo5OiJfcHJldmlvdXMiO2E6MTp7czozOiJ1cmwiO3M6Mjg6Imh0dHBzOi8vd3d3LmZlbmluZ3NjaG9vbC5jb20iO31zOjY6Il9mbGFzaCI7YToyOntzOjM6Im9sZCI7YTowOnt9czozOiJuZXciO2E6MDp7fX19',1793073246),('pYIDD3WZvOAt5deoVADxkET3iJeRUI7tRH5MA847',NULL,'47.254.47.156','Mozilla/5.0 (iPhone; CPU iPhone OS 13_2_3 like Mac OS X) AppleWebKit/605.1.15 (KHTML, like Gecko) Version/13.0.3 Mobile/15E148 Safari/604.1','YTozOntzOjY6Il90b2tlbiI7czo0MDoiSmhhaXp2QkFEa0VucFFQbWw3THFsMDVkQmtHWUtxNkFqWVBRdmtOcSI7czo5OiJfcHJldmlvdXMiO2E6MTp7czozOiJ1cmwiO3M6MzA6Imh0dHBzOi8vZmVuaW5nc2Nob29sLmNvbS9sb2dpbiI7fXM6NjoiX2ZsYXNoIjthOjI6e3M6Mzoib2xkIjthOjA6e31zOjM6Im5ldyI7YTowOnt9fX0=',1793081102),('pZ7GgOaJ4Y71WeslGTKfYXLQvFwT1ROVf3lWwtp1',NULL,'43.164.190.124','Mozilla/5.0 (iPhone; CPU iPhone OS 13_2_3 like Mac OS X) AppleWebKit/605.1.15 (KHTML, like Gecko) Version/13.0.3 Mobile/15E148 Safari/604.1','YTozOntzOjY6Il90b2tlbiI7czo0MDoiMFpRZFZPaml5MW9JckxPdEk0ejJOVzBaRDBQeWJDRThub2RMUzdqaiI7czo5OiJfcHJldmlvdXMiO2E6MTp7czozOiJ1cmwiO3M6MzA6Imh0dHBzOi8vZmVuaW5nc2Nob29sLmNvbS9sb2dpbiI7fXM6NjoiX2ZsYXNoIjthOjI6e3M6Mzoib2xkIjthOjA6e31zOjM6Im5ldyI7YTowOnt9fX0=',1793070224),('RQFj5l9U09ilfQybaCDzUS70y1vTX3zjmbtxWt9n',NULL,'127.0.0.1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/156.0.0.0 Safari/537.36','YTozOntzOjY6Il90b2tlbiI7czo0MDoiSzZqWndCaTZFSWphYUhEeDE4bjg2MUEwWll2R2I1VjBRYjhoODU0VyI7czo5OiJfcHJldmlvdXMiO2E6MTp7czozOiJ1cmwiO3M6Mjc6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9sb2dpbiI7fXM6NjoiX2ZsYXNoIjthOjI6e3M6Mzoib2xkIjthOjA6e31zOjM6Im5ldyI7YTowOnt9fX0=',1793143457),('rRk6Xu385edT25dH7llwoOTOcAYjmFAeZW4UJrro',NULL,'43.155.27.244','Mozilla/5.0 (iPhone; CPU iPhone OS 13_2_3 like Mac OS X) AppleWebKit/605.1.15 (KHTML, like Gecko) Version/13.0.3 Mobile/15E148 Safari/604.1','YTozOntzOjY6Il90b2tlbiI7czo0MDoiT1BlRVU3WDFWUFQzdUVRSlpSUDRzZ0RwOHJBWHNlaGtKREU4d3ZmRSI7czo5OiJfcHJldmlvdXMiO2E6MTp7czozOiJ1cmwiO3M6MzQ6Imh0dHBzOi8vd3d3LmZlbmluZ3NjaG9vbC5jb20vbG9naW4iO31zOjY6Il9mbGFzaCI7YToyOntzOjM6Im9sZCI7YTowOnt9czozOiJuZXciO2E6MDp7fX19',1793136612),('S4EPtgIkxphVycgXbapiQCZPADKyOVoq6JlI4hh2',NULL,'124.236.115.22','Mozilla/5.0 (Macintosh; Intel Mac OS X 10_15_7) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/142.0.0.0 Safari/537.36','YTozOntzOjY6Il90b2tlbiI7czo0MDoiMGprc0pRVDhmUFJCUkN3QlRwNWNDdExjb0xlV1gxbkZock5oVHZXMiI7czo5OiJfcHJldmlvdXMiO2E6MTp7czozOiJ1cmwiO3M6MzA6Imh0dHBzOi8vZmVuaW5nc2Nob29sLmNvbS9sb2dpbiI7fXM6NjoiX2ZsYXNoIjthOjI6e3M6Mzoib2xkIjthOjA6e31zOjM6Im5ldyI7YTowOnt9fX0=',1793134379),('sAHGH81Z8I36xGQWCbhaIU5PMitlHVGV2si1nFlT',NULL,'216.25.124.26','RecordedFuture Global Inventory Crawler','YTozOntzOjY6Il90b2tlbiI7czo0MDoiZ0l4d0xMUm13TURzYlZnSGszenRaSlBjQVhXbmdtcnlrdjRIcXJmUSI7czo5OiJfcHJldmlvdXMiO2E6MTp7czozOiJ1cmwiO3M6MzQ6Imh0dHBzOi8vd3d3LmZlbmluZ3NjaG9vbC5jb20vbG9naW4iO31zOjY6Il9mbGFzaCI7YToyOntzOjM6Im9sZCI7YTowOnt9czozOiJuZXciO2E6MDp7fX19',1793096035),('SIGkiFAi1y5qewHvxylZS3gUay8x6nPG02zZAPiK',NULL,'119.28.140.106','Mozilla/5.0 (iPhone; CPU iPhone OS 13_2_3 like Mac OS X) AppleWebKit/605.1.15 (KHTML, like Gecko) Version/13.0.3 Mobile/15E148 Safari/604.1','YTozOntzOjY6Il90b2tlbiI7czo0MDoiVTYyQWFqMjEwckRZTXFtWVB1Y3EzSW8zSWVjTjdPMnJZRXVza1g2UCI7czo5OiJfcHJldmlvdXMiO2E6MTp7czozOiJ1cmwiO3M6MzA6Imh0dHBzOi8vZmVuaW5nc2Nob29sLmNvbS9sb2dpbiI7fXM6NjoiX2ZsYXNoIjthOjI6e3M6Mzoib2xkIjthOjA6e31zOjM6Im5ldyI7YTowOnt9fX0=',1793127749),('Su0wAPYnVbZHB7m3kfIWrGsRUOhfP4T0BZXpc96k',NULL,'216.25.124.26','RecordedFuture Global Inventory Crawler','YTozOntzOjY6Il90b2tlbiI7czo0MDoiYlFMWDdRRVoyNkRmdUJKWEpPODA0dlM5WnVxRnc5TFI5VTZYWHBHbCI7czo5OiJfcHJldmlvdXMiO2E6MTp7czozOiJ1cmwiO3M6Mjg6Imh0dHBzOi8vd3d3LmZlbmluZ3NjaG9vbC5jb20iO31zOjY6Il9mbGFzaCI7YToyOntzOjM6Im9sZCI7YTowOnt9czozOiJuZXciO2E6MDp7fX19',1793096035),('SvGaYk4qja63wKczx7iWiCs43w0inJuuB2r6DTln',NULL,'23.22.243.211','Mozilla/5.0 (Macintosh; Intel Mac OS X 10_15_7) AppleWebKit/605.1.15 (KHTML, like Gecko) Version/18.5 Safari/605.1.15','YTozOntzOjY6Il90b2tlbiI7czo0MDoiSWNuaElMYnBJMkFQcmZmbmVPNFN2OGlZcUpIY1d2RzhJV2tHWW85eiI7czo5OiJfcHJldmlvdXMiO2E6MTp7czozOiJ1cmwiO3M6Mjg6Imh0dHBzOi8vd3d3LmZlbmluZ3NjaG9vbC5jb20iO31zOjY6Il9mbGFzaCI7YToyOntzOjM6Im9sZCI7YTowOnt9czozOiJuZXciO2E6MDp7fX19',1793118430),('tiwYX58KFfJOFZPNPGP89weEuBgOv0UbY6uAkvUh',NULL,'188.245.193.111','Mozilla/5.0 (Macintosh; Intel Mac OS X 10_15_7) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/122.0.0.0 Safari/537.36','YTozOntzOjY6Il90b2tlbiI7czo0MDoiTms3dkw4aVJOVUJVWGJaRDBpeTRwSHZ1RUJ5OHdWUDQ0TlF5MEJHMSI7czo5OiJfcHJldmlvdXMiO2E6MTp7czozOiJ1cmwiO3M6MzA6Imh0dHBzOi8vZmVuaW5nc2Nob29sLmNvbS9sb2dpbiI7fXM6NjoiX2ZsYXNoIjthOjI6e3M6Mzoib2xkIjthOjA6e31zOjM6Im5ldyI7YTowOnt9fX0=',1793047877),('tJICfQ9u0oSGv9uhFSr5Dp5yFteynXVh2y6ZcAPU',NULL,'43.131.36.84','Mozilla/5.0 (iPhone; CPU iPhone OS 13_2_3 like Mac OS X) AppleWebKit/605.1.15 (KHTML, like Gecko) Version/13.0.3 Mobile/15E148 Safari/604.1','YTozOntzOjY6Il90b2tlbiI7czo0MDoiN2dXOGFLSXA1cWhmVFk4QzBzUTBwVlNlcTdRdnY1T0lKWkxJbndVMSI7czo5OiJfcHJldmlvdXMiO2E6MTp7czozOiJ1cmwiO3M6MzQ6Imh0dHBzOi8vd3d3LmZlbmluZ3NjaG9vbC5jb20vbG9naW4iO31zOjY6Il9mbGFzaCI7YToyOntzOjM6Im9sZCI7YTowOnt9czozOiJuZXciO2E6MDp7fX19',1793106279),('tr5mMiwBSRKHAmqPgdrx8sOOzu2xvMzTirGuzK6W',NULL,'43.165.174.53','Mozilla/5.0 (iPhone; CPU iPhone OS 13_2_3 like Mac OS X) AppleWebKit/605.1.15 (KHTML, like Gecko) Version/13.0.3 Mobile/15E148 Safari/604.1','YTozOntzOjY6Il90b2tlbiI7czo0MDoicVFYOWh3VDdWd0xsTGk5a1o0dzBPQ1BXTjE5ZmNVWGFNTENrVTY2bCI7czo5OiJfcHJldmlvdXMiO2E6MTp7czozOiJ1cmwiO3M6MzA6Imh0dHBzOi8vZmVuaW5nc2Nob29sLmNvbS9sb2dpbiI7fXM6NjoiX2ZsYXNoIjthOjI6e3M6Mzoib2xkIjthOjA6e31zOjM6Im5ldyI7YTowOnt9fX0=',1793102916),('TS3luyOrw6B0cRWT1xwbMpDYdJxglvyW7ccz8ygy',NULL,'205.169.39.214','Mozilla/5.0 (Windows NT 6.1; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/83.0.4103.61 Safari/537.36','YTozOntzOjY6Il90b2tlbiI7czo0MDoiOEFiaklVaE5YNlVEZG9MMlZucG0weWxncDhZeGZnN2JYQ3FFTFowUSI7czo5OiJfcHJldmlvdXMiO2E6MTp7czozOiJ1cmwiO3M6MzA6Imh0dHBzOi8vZmVuaW5nc2Nob29sLmNvbS9sb2dpbiI7fXM6NjoiX2ZsYXNoIjthOjI6e3M6Mzoib2xkIjthOjA6e31zOjM6Im5ldyI7YTowOnt9fX0=',1793046027),('tUPij22n86gV3FtoaDAZUaI5V9G9xiz1eqVCC32V',NULL,'43.159.135.203','Mozilla/5.0 (iPhone; CPU iPhone OS 13_2_3 like Mac OS X) AppleWebKit/605.1.15 (KHTML, like Gecko) Version/13.0.3 Mobile/15E148 Safari/604.1','YTozOntzOjY6Il90b2tlbiI7czo0MDoiamdWTDJxeGZlaTlvMzV6MU9rYm1wYVp1enBCQ0JMV0kzcXJNRVVtNiI7czo5OiJfcHJldmlvdXMiO2E6MTp7czozOiJ1cmwiO3M6MzA6Imh0dHBzOi8vZmVuaW5nc2Nob29sLmNvbS9sb2dpbiI7fXM6NjoiX2ZsYXNoIjthOjI6e3M6Mzoib2xkIjthOjA6e31zOjM6Im5ldyI7YTowOnt9fX0=',1793113460),('ufi1RCIqEF8uZ6ypmh9eL4ugwedKTwk7RqqhBoQG',NULL,'77.95.9.12','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/60.0.3112.113 Safari/537.36','YToyOntzOjY6Il90b2tlbiI7czo0MDoiRFliZExESXg4TW9URWFibmQ2NGRpczR1S1lqaWdZQWN1R2ozNWZORSI7czo2OiJfZmxhc2giO2E6Mjp7czozOiJvbGQiO2E6MDp7fXM6MzoibmV3IjthOjA6e319fQ==',1793058469),('v3tKHbaw2sQVNcQfltMnk6aHrzARDp4rWquRdDyY',NULL,'113.31.186.197','Dalvik/2.1.0 (Linux; U; Android 9.0; ZTE BA520 Build/MRA58K)','YTozOntzOjY6Il90b2tlbiI7czo0MDoiSEhtZnlqdFR4aTdqcFFnQnhpdnc4SXZqOW1lY0hnQUVWU2JpYmowdSI7czo5OiJfcHJldmlvdXMiO2E6MTp7czozOiJ1cmwiO3M6MzA6Imh0dHBzOi8vZmVuaW5nc2Nob29sLmNvbS9sb2dpbiI7fXM6NjoiX2ZsYXNoIjthOjI6e3M6Mzoib2xkIjthOjA6e31zOjM6Im5ldyI7YTowOnt9fX0=',1793071345),('v5j22sxsbGsP9nXuqR6Z1tdkKktGxJSqdXCPUbR2',NULL,'18.232.169.55','Mozilla/5.0 (Macintosh; Intel Mac OS X 10_11_5) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/51.0.2704.84 Safari/537.36','YTozOntzOjY6Il90b2tlbiI7czo0MDoiSmVTVnB5T2l6QllCY1MzWjcxamFsaVBpa0N4ajVjM1BQSGNGd3puMCI7czo5OiJfcHJldmlvdXMiO2E6MTp7czozOiJ1cmwiO3M6MjQ6Imh0dHBzOi8vZmVuaW5nc2Nob29sLmNvbSI7fXM6NjoiX2ZsYXNoIjthOjI6e3M6Mzoib2xkIjthOjA6e31zOjM6Im5ldyI7YTowOnt9fX0=',1793052756),('vEH3EWjXFtgrdxwVXJz4IlEm6GCVHjA8EWWOnu1H',NULL,'173.249.63.80','Mozilla/5.0 (X11; Ubuntu; Linux x86_64; rv:131.0) Gecko/20100101 Firefox/131.0','YTozOntzOjY6Il90b2tlbiI7czo0MDoiMFl1T3FhVjBCN09wZnVmRVpreUNxMmk5Z3I4YTkyQmtyOXFIVDJtbiI7czo5OiJfcHJldmlvdXMiO2E6MTp7czozOiJ1cmwiO3M6MzA6Imh0dHBzOi8vZmVuaW5nc2Nob29sLmNvbS9sb2dpbiI7fXM6NjoiX2ZsYXNoIjthOjI6e3M6Mzoib2xkIjthOjA6e31zOjM6Im5ldyI7YTowOnt9fX0=',1793050099),('WaAZMkod9eaDxHI2okiHELHxzOYPyThdPuE1DqEz',NULL,'47.89.129.126','Mozilla/5.0 (iPhone; CPU iPhone OS 13_2_3 like Mac OS X) AppleWebKit/605.1.15 (KHTML, like Gecko) Version/13.0.3 Mobile/15E148 Safari/604.1','YTozOntzOjY6Il90b2tlbiI7czo0MDoiY3FaVlpzc1lGQ0o5VzA3ejk1QWRQeDRPUDZ1bEJ3Rm80bG9RdE5XZiI7czo5OiJfcHJldmlvdXMiO2E6MTp7czozOiJ1cmwiO3M6MzA6Imh0dHBzOi8vZmVuaW5nc2Nob29sLmNvbS9sb2dpbiI7fXM6NjoiX2ZsYXNoIjthOjI6e3M6Mzoib2xkIjthOjA6e31zOjM6Im5ldyI7YTowOnt9fX0=',1793112294),('wGhYKfZMpETrJZvpOs3KAG5W0M58ydWjLa9rmEBv',NULL,'47.254.47.156','Mozilla/5.0 (iPhone; CPU iPhone OS 13_2_3 like Mac OS X) AppleWebKit/605.1.15 (KHTML, like Gecko) Version/13.0.3 Mobile/15E148 Safari/604.1','YTozOntzOjY6Il90b2tlbiI7czo0MDoia2RrOWJIWTlOdUNSaG9aNDN5bm1IR0I3OHRMS05YdHNYRHNxdU81SCI7czo5OiJfcHJldmlvdXMiO2E6MTp7czozOiJ1cmwiO3M6MzA6Imh0dHBzOi8vZmVuaW5nc2Nob29sLmNvbS9sb2dpbiI7fXM6NjoiX2ZsYXNoIjthOjI6e3M6Mzoib2xkIjthOjA6e31zOjM6Im5ldyI7YTowOnt9fX0=',1793051127),('WsqDsOME7tP1RvXT2DHmoe3uDd0PQEkhMK0GP4Up',NULL,'85.25.46.192','Mozilla/5.0','YTozOntzOjY6Il90b2tlbiI7czo0MDoiUlNub0hDaWRxVmlBbElxNzJmTWpheTZ3RFhwYU9laU9YNnNXcUhEZyI7czo5OiJfcHJldmlvdXMiO2E6MTp7czozOiJ1cmwiO3M6MzA6Imh0dHBzOi8vZmVuaW5nc2Nob29sLmNvbS9sb2dpbiI7fXM6NjoiX2ZsYXNoIjthOjI6e3M6Mzoib2xkIjthOjA6e31zOjM6Im5ldyI7YTowOnt9fX0=',1793142897),('X34ywVya5U5lS2gq8RixuVWP3AWfzKLqjYbH0f55',NULL,'43.161.224.78','Mozilla/5.0 (iPhone; CPU iPhone OS 13_2_3 like Mac OS X) AppleWebKit/605.1.15 (KHTML, like Gecko) Version/13.0.3 Mobile/15E148 Safari/604.1','YTozOntzOjY6Il90b2tlbiI7czo0MDoiV1lSc1B4R3RVSnVJSnFqeVdmcG9tR3hhcVpPZUM4ZHRvQk94NWk5QiI7czo5OiJfcHJldmlvdXMiO2E6MTp7czozOiJ1cmwiO3M6MzQ6Imh0dHBzOi8vd3d3LmZlbmluZ3NjaG9vbC5jb20vbG9naW4iO31zOjY6Il9mbGFzaCI7YToyOntzOjM6Im9sZCI7YTowOnt9czozOiJuZXciO2E6MDp7fX19',1793054491),('X5U0MpyYPPIzjMpAgAmVo1WXGTpPnVLKbMDgbl1A',NULL,'188.245.193.111','Mozilla/5.0 (Macintosh; Intel Mac OS X 10_15_7) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/122.0.0.0 Safari/537.36','YTozOntzOjY6Il90b2tlbiI7czo0MDoiN3F2SjZvRzRZdTJoRlpsb2xXYUJWSGx1d01XQW95b1I3ekNHRVlteiI7czo5OiJfcHJldmlvdXMiO2E6MTp7czozOiJ1cmwiO3M6MzQ6Imh0dHBzOi8vd3d3LmZlbmluZ3NjaG9vbC5jb20vbG9naW4iO31zOjY6Il9mbGFzaCI7YToyOntzOjM6Im9sZCI7YTowOnt9czozOiJuZXciO2E6MDp7fX19',1793047879),('XOxbYT3sMNUYr9ERgzZNsHuG8xDhMsXMYcAj18zJ',NULL,'102.176.78.12','Mozilla/5.0 (X11; Ubuntu; Linux i686; rv:24.0) Gecko/20100101 Firefox/24.0 Chrome/80.0.3987.132 Safari/537.36','YTozOntzOjY6Il90b2tlbiI7czo0MDoiZ2s3dDVZRDhvSzFFSHpjamwzd1pMUzVsaW9sVnJ2R25rVXEwelRFcyI7czo5OiJfcHJldmlvdXMiO2E6MTp7czozOiJ1cmwiO3M6MzA6Imh0dHBzOi8vZmVuaW5nc2Nob29sLmNvbS9sb2dpbiI7fXM6NjoiX2ZsYXNoIjthOjI6e3M6Mzoib2xkIjthOjA6e31zOjM6Im5ldyI7YTowOnt9fX0=',1793045958),('xQg3CG2YrU0wuH2YZqXGJGZ1AFzLoQYxHPchgLzw',NULL,'154.160.8.135','Mozilla/5.0 (Linux; Android 10; K) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/151.0.0.0 Mobile Safari/537.36','YTozOntzOjY6Il90b2tlbiI7czo0MDoiNDE4UGw0UjBHWFZ2aUlFZE5QeUdWNUkwUzhIcFNJMEprT2FuNERZNyI7czo5OiJfcHJldmlvdXMiO2E6MTp7czozOiJ1cmwiO3M6MzA6Imh0dHBzOi8vZmVuaW5nc2Nob29sLmNvbS9sb2dpbiI7fXM6NjoiX2ZsYXNoIjthOjI6e3M6Mzoib2xkIjthOjA6e31zOjM6Im5ldyI7YTowOnt9fX0=',1793045958),('XRL5Tz6LMdvfQsbeDzY890yqmGTJKwSMJlyPUqRf',NULL,'159.69.248.113','PipericBot/1.0 (+https://piperic.com/bot)','YTozOntzOjY6Il90b2tlbiI7czo0MDoiNWFNRkRoZlR3Y0tvR3c3dGZmTnhTYlFpUDlyU3RjeGlha0swWURiZiI7czo5OiJfcHJldmlvdXMiO2E6MTp7czozOiJ1cmwiO3M6MjQ6Imh0dHBzOi8vZmVuaW5nc2Nob29sLmNvbSI7fXM6NjoiX2ZsYXNoIjthOjI6e3M6Mzoib2xkIjthOjA6e31zOjM6Im5ldyI7YTowOnt9fX0=',1793112482),('y215qsrvAwR3WymrMKOrujuKW2sE2ZmFa8owDZqw',NULL,'188.245.193.111','Mozilla/5.0 (Macintosh; Intel Mac OS X 10_15_7) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/122.0.0.0 Safari/537.36','YTozOntzOjY6Il90b2tlbiI7czo0MDoiajZoTkpCTHNzc1ZKbldPY0JENE1UU3o1ZmlJZW9mQzlqWDNNV1k0QSI7czo5OiJfcHJldmlvdXMiO2E6MTp7czozOiJ1cmwiO3M6MzA6Imh0dHBzOi8vZmVuaW5nc2Nob29sLmNvbS9sb2dpbiI7fXM6NjoiX2ZsYXNoIjthOjI6e3M6Mzoib2xkIjthOjA6e31zOjM6Im5ldyI7YTowOnt9fX0=',1793055774),('YbMERjCSlHjrogaK1sdyTTtDdQ0VkeLycSSPC2on',NULL,'79.137.11.208','Mozilla/5.0 (Linux; Android 14; Pixel 8) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/140.0.0.0 Mobile Safari/537.36','YTozOntzOjY6Il90b2tlbiI7czo0MDoiY2doUjk0R0d4bEhjTktvUFVSM0tLTEtCanVNaGFpV1ExWmNhMjN1aiI7czo5OiJfcHJldmlvdXMiO2E6MTp7czozOiJ1cmwiO3M6MjQ6Imh0dHBzOi8vZmVuaW5nc2Nob29sLmNvbSI7fXM6NjoiX2ZsYXNoIjthOjI6e3M6Mzoib2xkIjthOjA6e31zOjM6Im5ldyI7YTowOnt9fX0=',1793058616),('YJ8cUzrFbyp7SE0UnMd0FiYZ1Zgvv0QKV2Bj67kx',NULL,'205.169.39.214','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/79.0.3945.79 Safari/537.36','YTozOntzOjY6Il90b2tlbiI7czo0MDoiSzFXbTc4T04yYW44MUZ4Wlhxdmd2YzlWZzVnenRVcFR4ejVTQTlpWiI7czo5OiJfcHJldmlvdXMiO2E6MTp7czozOiJ1cmwiO3M6MzA6Imh0dHBzOi8vZmVuaW5nc2Nob29sLmNvbS9sb2dpbiI7fXM6NjoiX2ZsYXNoIjthOjI6e3M6Mzoib2xkIjthOjA6e31zOjM6Im5ldyI7YTowOnt9fX0=',1793046032);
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
INSERT INTO `sms_logs` VALUES (1,NULL,'grades',NULL,'+233 24 987 6543','Dear Parent/Guardian, Kwesi Mensah\'s (525SHS001) results for First Semester are ready. 1 subject(s) graded so far. View the full report card: http://localhost:8000/report-card/1?expires=1788065216&signature=8844c30a200031f17ce77085a32a17066326295bce0cadedf5bd6e68ee91b9d0 - [Your School Name]',1,'1000','Message submitted successfully','2026-08-16 04:47:00','2026-08-16 04:47:00'),(2,NULL,'grades',NULL,'+233 24 987 6543','Dear Parent/Guardian, Kwesi Mensah\'s (525SHS001) results for First Semester are ready. 1 subject(s) graded so far. View the full report card: http://localhost:8000/report-card/1?expires=1788065328&signature=767a2d09d4abc3b9c98d1be53ef0ca8435cd4ea66852c498bfda4f34736c4d0b - [Your School Name]',1,'1000','Message submitted successfully','2026-08-16 04:48:52','2026-08-16 04:48:52');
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
) ENGINE=InnoDB AUTO_INCREMENT=335 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `students`
--

LOCK TABLES `students` WRITE;
/*!40000 ALTER TABLE `students` DISABLE KEYS */;
INSERT INTO `students` VALUES (103,'SCH/2026/0001',NULL,NULL,NULL,'Uzziel Akwasi Gyasi Asabere',NULL,'Male',NULL,4,6,'active',NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,'2026-10-27 23:35:48','2026-10-27 23:35:48',NULL,NULL,NULL),(104,'SCH/2026/0002',NULL,NULL,NULL,'Sandra Agyeiwaa Adomako',NULL,'Female',NULL,4,6,'active',NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,'2026-10-27 23:35:49','2026-10-27 23:35:49',NULL,NULL,NULL),(105,'SCH/2026/0003',NULL,NULL,NULL,'Brian Nimo Sarfo',NULL,'Male',NULL,4,6,'active',NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,'2026-10-27 23:35:49','2026-10-27 23:35:49',NULL,NULL,NULL),(106,'SCH/2026/0004',NULL,NULL,NULL,'Uttara Amoako',NULL,'Female',NULL,4,6,'active',NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,'2026-10-27 23:35:49','2026-10-27 23:35:49',NULL,NULL,NULL),(107,'SCH/2026/0005',NULL,NULL,NULL,'Jayden Nyarko Amissah',NULL,'Male',NULL,4,6,'active',NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,'2026-10-27 23:35:49','2026-10-27 23:35:49',NULL,NULL,NULL),(108,'SCH/2026/0006',NULL,NULL,NULL,'Garvin Frimpong Boakye',NULL,'Male',NULL,4,6,'active',NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,'2026-10-27 23:35:49','2026-10-27 23:35:49',NULL,NULL,NULL),(109,'SCH/2026/0007',NULL,NULL,NULL,'Obrempong Kwasi Darkwah',NULL,'Male',NULL,4,6,'active',NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,'2026-10-27 23:35:49','2026-10-27 23:35:49',NULL,NULL,NULL),(110,'SCH/2026/0008',NULL,NULL,NULL,'Thomas Kwarfo',NULL,'Male',NULL,4,6,'active',NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,'2026-10-27 23:35:49','2026-10-27 23:35:49',NULL,NULL,NULL),(111,'SCH/2026/0009',NULL,NULL,NULL,'Abena Nyarko Oppong',NULL,'Female',NULL,4,6,'active',NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,'2026-10-27 23:35:49','2026-10-27 23:35:49',NULL,NULL,NULL),(112,'SCH/2026/0010',NULL,NULL,NULL,'Amy Pokuaa Asamoah',NULL,'Female',NULL,4,6,'active',NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,'2026-10-27 23:35:49','2026-10-27 23:35:49',NULL,NULL,NULL),(113,'SCH/2026/0011',NULL,NULL,NULL,'Esther Owusuwaah Addo Offori',NULL,'Female',NULL,4,6,'active',NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,'2026-10-27 23:35:49','2026-10-27 23:35:49',NULL,NULL,NULL),(114,'SCH/2026/0012',NULL,NULL,NULL,'Richenda Pomaa Mensah',NULL,'Female',NULL,4,6,'active',NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,'2026-10-27 23:35:49','2026-10-27 23:35:49',NULL,NULL,NULL),(115,'SCH/2026/0013',NULL,NULL,NULL,'Matthew Akpeen',NULL,'Male',NULL,4,6,'active',NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,'2026-10-27 23:35:49','2026-10-27 23:35:49',NULL,NULL,NULL),(116,'SCH/2026/0014',NULL,NULL,NULL,'Regina Nhyiraba Boansi',NULL,'Female',NULL,4,6,'active',NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,'2026-10-27 23:35:49','2026-10-27 23:35:49',NULL,NULL,NULL),(117,'SCH/2026/0015',NULL,NULL,NULL,'Menorah Arthur Addison',NULL,'Female',NULL,4,6,'active',NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,'2026-10-27 23:35:49','2026-10-27 23:35:49',NULL,NULL,NULL),(118,'SCH/2026/0016',NULL,NULL,NULL,'Adriel Addai',NULL,'Male',NULL,4,6,'active',NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,'2026-10-27 23:35:49','2026-10-27 23:35:49',NULL,NULL,NULL),(119,'SCH/2026/0017',NULL,NULL,NULL,'Kelly Harpar Mensah',NULL,'Female',NULL,4,6,'active',NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,'2026-10-27 23:35:49','2026-10-27 23:35:49',NULL,NULL,NULL),(120,'SCH/2026/0018',NULL,NULL,NULL,'Ethan Okyere Obrempong Mensah',NULL,'Male',NULL,4,6,'active',NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,'2026-10-27 23:35:49','2026-10-27 23:35:49',NULL,NULL,NULL),(121,'SCH/2026/0019',NULL,NULL,NULL,'Fanuel Danso Yeboah',NULL,'Male',NULL,4,6,'active',NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,'2026-10-27 23:35:49','2026-10-27 23:35:49',NULL,NULL,NULL),(122,'SCH/2026/0020',NULL,NULL,NULL,'Shadrica Serwaa Mensah',NULL,'Female',NULL,4,6,'active',NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,'2026-10-27 23:35:49','2026-10-27 23:35:49',NULL,NULL,NULL),(123,'SCH/2026/0021',NULL,NULL,NULL,'Emeric Nana Danso',NULL,'Male',NULL,4,6,'active',NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,'2026-10-27 23:35:49','2026-10-27 23:35:49',NULL,NULL,NULL),(124,'SCH/2026/0022',NULL,NULL,NULL,'Afia Gyamfua Tuffour Antwi',NULL,'Female',NULL,4,6,'active',NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,'2026-10-27 23:35:49','2026-10-27 23:35:49',NULL,NULL,NULL),(125,'SCH/2026/0023',NULL,NULL,NULL,'Joyce Acheampong Oppong',NULL,'Female',NULL,4,6,'active',NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,'2026-10-27 23:35:49','2026-10-27 23:35:49',NULL,NULL,NULL),(126,'SCH/2026/0024',NULL,NULL,NULL,'Favor Joel Gaizie',NULL,'Female',NULL,4,6,'active',NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,'2026-10-27 23:35:49','2026-10-27 23:35:49',NULL,NULL,NULL),(127,'SCH/2026/0025',NULL,NULL,NULL,'Taslim Abdul Karim',NULL,'Male',NULL,4,6,'active',NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,'2026-10-27 23:35:49','2026-10-27 23:35:49',NULL,NULL,NULL),(128,'SCH/2026/0026',NULL,NULL,NULL,'Efua Nkunim Obeng',NULL,'Female',NULL,4,6,'active',NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,'2026-10-27 23:35:49','2026-10-27 23:35:49',NULL,NULL,NULL),(129,'SCH/2026/0027',NULL,NULL,NULL,'Philadel Clancy Adjei Darkwah',NULL,'Other',NULL,4,6,'active',NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,'2026-10-27 23:35:49','2026-10-27 23:35:49',NULL,NULL,NULL),(130,'SCH/2026/0028',NULL,NULL,NULL,'Rayna Veronica Osei',NULL,'Female',NULL,4,6,'active',NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,'2026-10-27 23:35:49','2026-10-27 23:35:49',NULL,NULL,NULL),(131,'SCH/2026/0029',NULL,NULL,NULL,'Othniel Sarfo Frimpong',NULL,'Male',NULL,4,6,'active',NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,'2026-10-27 23:35:49','2026-10-27 23:35:49',NULL,NULL,NULL),(132,'SCH/2026/0030',NULL,NULL,NULL,'Lilian Ohenewaa Yeboah',NULL,'Female',NULL,4,6,'active',NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,'2026-10-27 23:35:49','2026-10-27 23:35:49',NULL,NULL,NULL),(133,'SCH/2026/0031',NULL,NULL,NULL,'Lorreal Adayem Akolgo',NULL,'Other',NULL,4,6,'active',NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,'2026-10-27 23:35:49','2026-10-27 23:35:49',NULL,NULL,NULL),(134,'SCH/2026/0032',NULL,NULL,NULL,'Adelp Ayewah Nuamah',NULL,'Other',NULL,4,6,'active',NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,'2026-10-27 23:35:49','2026-10-27 23:35:49',NULL,NULL,NULL),(135,'SCH/2026/0033',NULL,NULL,NULL,'Williams Bonsu Bempah',NULL,'Male',NULL,4,6,'active',NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,'2026-10-27 23:35:49','2026-10-27 23:35:49',NULL,NULL,NULL),(136,'SCH/2026/0034',NULL,NULL,NULL,'Kwaku Frimpong Sarkodie Korankye',NULL,'Male',NULL,4,6,'active',NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,'2026-10-27 23:35:49','2026-10-27 23:35:49',NULL,NULL,NULL),(137,'SCH/2026/0035',NULL,NULL,NULL,'Daniel Mwinture',NULL,'Male',NULL,4,6,'active',NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,'2026-10-27 23:35:49','2026-10-27 23:35:49',NULL,NULL,NULL),(138,'SCH/2026/0036',NULL,NULL,NULL,'Roman-Perez Fosu Sika Bawuah',NULL,'Other',NULL,4,6,'active',NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,'2026-10-27 23:35:49','2026-10-27 23:35:49',NULL,NULL,NULL),(139,'SCH/2026/0037',NULL,NULL,NULL,'Nana Akua Serwaa Turkson',NULL,'Female',NULL,5,7,'active',NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,'2026-10-27 23:35:49','2026-10-27 23:35:49',NULL,NULL,NULL),(140,'SCH/2026/0038',NULL,NULL,NULL,'Emmalyn Saaniano',NULL,'Female',NULL,5,7,'active',NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,'2026-10-27 23:35:49','2026-10-27 23:35:49',NULL,NULL,NULL),(141,'SCH/2026/0039',NULL,NULL,NULL,'Elsa Gloria Wiafe',NULL,'Female',NULL,5,7,'active',NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,'2026-10-27 23:35:49','2026-10-27 23:35:49',NULL,NULL,NULL),(142,'SCH/2026/0040',NULL,NULL,NULL,'Philip Addai',NULL,'Male',NULL,5,7,'active',NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,'2026-10-27 23:35:49','2026-10-27 23:35:49',NULL,NULL,NULL),(143,'SCH/2026/0041',NULL,NULL,NULL,'Elke Sintim-Amankwah Yeboah',NULL,'Female',NULL,5,7,'active',NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,'2026-10-27 23:35:49','2026-10-27 23:35:49',NULL,NULL,NULL),(144,'SCH/2026/0042',NULL,NULL,NULL,'Destiny Oduro',NULL,'Female',NULL,5,7,'active',NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,'2026-10-27 23:35:49','2026-10-27 23:35:49',NULL,NULL,NULL),(145,'SCH/2026/0043',NULL,NULL,NULL,'Emerald Obeng',NULL,'Female',NULL,5,7,'active',NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,'2026-10-27 23:35:49','2026-10-27 23:35:49',NULL,NULL,NULL),(146,'SCH/2026/0044',NULL,NULL,NULL,'Emmanuella Twum',NULL,'Female',NULL,5,7,'active',NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,'2026-10-27 23:35:49','2026-10-27 23:35:49',NULL,NULL,NULL),(147,'SCH/2026/0045',NULL,NULL,NULL,'Rahma Akua Nyamekye',NULL,'Female',NULL,5,7,'active',NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,'2026-10-27 23:35:49','2026-10-27 23:35:49',NULL,NULL,NULL),(148,'SCH/2026/0046',NULL,NULL,NULL,'Queenzy Owusu Amankwah',NULL,'Female',NULL,5,7,'active',NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,'2026-10-27 23:35:49','2026-10-27 23:35:49',NULL,NULL,NULL),(149,'SCH/2026/0047',NULL,NULL,NULL,'Godslove Agyei Twum Agyekum',NULL,'Male',NULL,5,7,'active',NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,'2026-10-27 23:35:49','2026-10-27 23:35:49',NULL,NULL,NULL),(150,'SCH/2026/0048',NULL,NULL,NULL,'Albert Noble Nhyiraba Kaakyire Amoah',NULL,'Male',NULL,5,7,'active',NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,'2026-10-27 23:35:49','2026-10-27 23:35:49',NULL,NULL,NULL),(151,'SCH/2026/0049',NULL,NULL,NULL,'Alexis Ohemaa Baffour',NULL,'Female',NULL,5,7,'active',NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,'2026-10-27 23:35:49','2026-10-27 23:35:49',NULL,NULL,NULL),(152,'SCH/2026/0050',NULL,NULL,NULL,'Obrempong Ahenkorah Berchie',NULL,'Male',NULL,5,7,'active',NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,'2026-10-27 23:35:49','2026-10-27 23:35:49',NULL,NULL,NULL),(153,'SCH/2026/0051',NULL,NULL,NULL,'Gregory Nana Boakye Acheampong',NULL,'Male',NULL,5,7,'active',NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,'2026-10-27 23:35:49','2026-10-27 23:35:49',NULL,NULL,NULL),(154,'SCH/2026/0052',NULL,NULL,NULL,'Denzel Osei Kuffour',NULL,'Male',NULL,5,7,'active',NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,'2026-10-27 23:35:49','2026-10-27 23:35:49',NULL,NULL,NULL),(155,'SCH/2026/0053',NULL,NULL,NULL,'Godfred Paul Boakye',NULL,'Male',NULL,5,7,'active',NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,'2026-10-27 23:35:49','2026-10-27 23:35:49',NULL,NULL,NULL),(156,'SCH/2026/0054',NULL,NULL,NULL,'Obrempong Atta Payin Opoku',NULL,'Male',NULL,5,7,'active',NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,'2026-10-27 23:35:49','2026-10-27 23:35:49',NULL,NULL,NULL),(157,'SCH/2026/0055',NULL,NULL,NULL,'Okatakyie Atta Kakra Opoku',NULL,'Male',NULL,5,7,'active',NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,'2026-10-27 23:35:49','2026-10-27 23:35:49',NULL,NULL,NULL),(158,'SCH/2026/0056',NULL,NULL,NULL,'John Asomaning',NULL,'Male',NULL,5,7,'active',NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,'2026-10-27 23:35:49','2026-10-27 23:35:49',NULL,NULL,NULL),(159,'SCH/2026/0057',NULL,NULL,NULL,'Nana Yaa Adutwumwaa Gyamfi',NULL,'Female',NULL,5,7,'active',NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,'2026-10-27 23:35:49','2026-10-27 23:35:49',NULL,NULL,NULL),(160,'SCH/2026/0058',NULL,NULL,NULL,'Kaytlyn Ohemaa Asia Gyimah',NULL,'Female',NULL,5,7,'active',NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,'2026-10-27 23:35:49','2026-10-27 23:35:49',NULL,NULL,NULL),(161,'SCH/2026/0059',NULL,NULL,NULL,'Audrey Osei Kuffour',NULL,'Female',NULL,5,7,'active',NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,'2026-10-27 23:35:49','2026-10-27 23:35:49',NULL,NULL,NULL),(162,'SCH/2026/0060',NULL,NULL,NULL,'Eric Gyamfi',NULL,'Male',NULL,5,7,'active',NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,'2026-10-27 23:35:49','2026-10-27 23:35:49',NULL,NULL,NULL),(163,'SCH/2026/0061',NULL,NULL,NULL,'Caleb Kofi Armah',NULL,'Male',NULL,5,7,'active',NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,'2026-10-27 23:35:49','2026-10-27 23:35:49',NULL,NULL,NULL),(164,'SCH/2026/0062',NULL,NULL,NULL,'Princess Adom Owusu Ansah Donkor',NULL,'Female',NULL,5,7,'active',NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,'2026-10-27 23:35:49','2026-10-27 23:35:49',NULL,NULL,NULL),(165,'SCH/2026/0063',NULL,NULL,NULL,'Precious Afia Serwaa Frimpong',NULL,'Female',NULL,5,7,'active',NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,'2026-10-27 23:35:49','2026-10-27 23:35:49',NULL,NULL,NULL),(166,'SCH/2026/0064',NULL,NULL,NULL,'Nana Ama Adams',NULL,'Female',NULL,5,7,'active',NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,'2026-10-27 23:35:49','2026-10-27 23:35:49',NULL,NULL,NULL),(167,'SCH/2026/0065',NULL,NULL,NULL,'Nana Kwabena Appiah',NULL,'Male',NULL,5,7,'active',NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,'2026-10-27 23:35:49','2026-10-27 23:35:49',NULL,NULL,NULL),(168,'SCH/2026/0066',NULL,NULL,NULL,'Eliana Kissiwaa Yeboah',NULL,'Female',NULL,5,7,'active',NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,'2026-10-27 23:35:49','2026-10-27 23:35:49',NULL,NULL,NULL),(169,'SCH/2026/0067',NULL,NULL,NULL,'Lauren Ankama Antwi Ababio',NULL,'Female',NULL,5,7,'active',NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,'2026-10-27 23:35:49','2026-10-27 23:35:49',NULL,NULL,NULL),(170,'SCH/2026/0068',NULL,NULL,NULL,'Joy Ofori Addo',NULL,'Female',NULL,5,7,'active',NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,'2026-10-27 23:35:49','2026-10-27 23:35:49',NULL,NULL,NULL),(171,'SCH/2026/0069',NULL,NULL,NULL,'Nsonwaa Nyameye Akua Yamoah',NULL,'Female',NULL,5,7,'active',NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,'2026-10-27 23:35:49','2026-10-27 23:35:49',NULL,NULL,NULL),(172,'SCH/2026/0070',NULL,NULL,NULL,'Rayna Esi Koufie',NULL,'Female',NULL,5,7,'active',NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,'2026-10-27 23:35:49','2026-10-27 23:35:49',NULL,NULL,NULL),(173,'SCH/2026/0071',NULL,NULL,NULL,'Ellis Nyamedea Afriyie Owusu Baah',NULL,'Male',NULL,6,8,'active',NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,'2026-10-27 23:35:49','2026-10-27 23:35:49',NULL,NULL,NULL),(174,'SCH/2026/0072',NULL,NULL,NULL,'Owura Kwadwo Asiedu Brefo',NULL,'Male',NULL,6,8,'active',NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,'2026-10-27 23:35:49','2026-10-27 23:35:49',NULL,NULL,NULL),(175,'SCH/2026/0073',NULL,NULL,NULL,'Tenenee-Ahwehwe Gyamfua Boakye',NULL,'Female',NULL,6,8,'active',NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,'2026-10-27 23:35:49','2026-10-27 23:35:49',NULL,NULL,NULL),(176,'SCH/2026/0074',NULL,NULL,NULL,'Nhyiraba Kwartenf Adusei',NULL,'Other',NULL,6,8,'active',NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,'2026-10-27 23:35:49','2026-10-27 23:35:49',NULL,NULL,NULL),(177,'SCH/2026/0075',NULL,NULL,NULL,'Ezra Bemah Asamoah',NULL,'Male',NULL,6,8,'active',NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,'2026-10-27 23:35:49','2026-10-27 23:35:49',NULL,NULL,NULL),(178,'SCH/2026/0076',NULL,NULL,NULL,'Jayden Agyemang Duah',NULL,'Male',NULL,6,8,'active',NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,'2026-10-27 23:35:49','2026-10-27 23:35:49',NULL,NULL,NULL),(179,'SCH/2026/0077',NULL,NULL,NULL,'Barima Osei Yaw Odoom',NULL,'Male',NULL,6,8,'active',NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,'2026-10-27 23:35:49','2026-10-27 23:35:49',NULL,NULL,NULL),(180,'SCH/2026/0078',NULL,NULL,NULL,'Adwoa Ntiwaa Kyeremateng',NULL,'Female',NULL,6,8,'active',NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,'2026-10-27 23:35:49','2026-10-27 23:35:49',NULL,NULL,NULL),(181,'SCH/2026/0079',NULL,NULL,NULL,'Kylie Otoo-Boison',NULL,'Female',NULL,6,8,'active',NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,'2026-10-27 23:35:49','2026-10-27 23:35:49',NULL,NULL,NULL),(182,'SCH/2026/0080',NULL,NULL,NULL,'Brian Nana Ekow Bondzie Ackom',NULL,'Male',NULL,6,8,'active',NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,'2026-10-27 23:35:49','2026-10-27 23:35:49',NULL,NULL,NULL),(183,'SCH/2026/0081',NULL,NULL,NULL,'Edward Kofi Amankwa',NULL,'Male',NULL,6,8,'active',NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,'2026-10-27 23:35:49','2026-10-27 23:35:49',NULL,NULL,NULL),(184,'SCH/2026/0082',NULL,NULL,NULL,'Desmond Tawiah Coffie',NULL,'Male',NULL,6,8,'active',NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,'2026-10-27 23:35:49','2026-10-27 23:35:49',NULL,NULL,NULL),(185,'SCH/2026/0083',NULL,NULL,NULL,'Elvira Nana Serwaah Mensah Okyere',NULL,'Female',NULL,6,8,'active',NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,'2026-10-27 23:35:49','2026-10-27 23:35:49',NULL,NULL,NULL),(186,'SCH/2026/0084',NULL,NULL,NULL,'Kwame Ntiamoah Jnr.',NULL,'Male',NULL,6,8,'active',NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,'2026-10-27 23:35:49','2026-10-27 23:35:49',NULL,NULL,NULL),(187,'SCH/2026/0085',NULL,NULL,NULL,'Reign Adom Ewusiwaa Salami',NULL,'Female',NULL,6,8,'active',NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,'2026-10-27 23:35:49','2026-10-27 23:35:49',NULL,NULL,NULL),(188,'SCH/2026/0086',NULL,NULL,NULL,'Israel Appiagyei Boakye',NULL,'Male',NULL,6,8,'active',NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,'2026-10-27 23:35:49','2026-10-27 23:35:49',NULL,NULL,NULL),(189,'SCH/2026/0087',NULL,NULL,NULL,'Cyril Wimpang Ayariba Ayendago',NULL,'Male',NULL,6,8,'active',NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,'2026-10-27 23:35:49','2026-10-27 23:35:49',NULL,NULL,NULL),(190,'SCH/2026/0088',NULL,NULL,NULL,'Godfred Okyem Addai',NULL,'Male',NULL,6,8,'active',NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,'2026-10-27 23:35:49','2026-10-27 23:35:49',NULL,NULL,NULL),(191,'SCH/2026/0089',NULL,NULL,NULL,'Abena Antwi Tuffour',NULL,'Female',NULL,6,8,'active',NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,'2026-10-27 23:35:49','2026-10-27 23:35:49',NULL,NULL,NULL),(192,'SCH/2026/0090',NULL,NULL,NULL,'Alvin Baffour Kyei',NULL,'Male',NULL,6,8,'active',NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,'2026-10-27 23:35:49','2026-10-27 23:35:49',NULL,NULL,NULL),(193,'SCH/2026/0091',NULL,NULL,NULL,'Delph Amankwah Nana Wiafe',NULL,'Male',NULL,6,8,'active',NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,'2026-10-27 23:35:49','2026-10-27 23:35:49',NULL,NULL,NULL),(194,'SCH/2026/0092',NULL,NULL,NULL,'Henry Acheampong Oppong',NULL,'Male',NULL,6,8,'active',NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,'2026-10-27 23:35:49','2026-10-27 23:35:49',NULL,NULL,NULL),(195,'SCH/2026/0093',NULL,NULL,NULL,'Acheampong Nkum Ofori',NULL,'Other',NULL,6,8,'active',NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,'2026-10-27 23:35:49','2026-10-27 23:35:49',NULL,NULL,NULL),(196,'SCH/2026/0094',NULL,NULL,NULL,'Loiscious Appiah',NULL,'Male',NULL,6,8,'active',NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,'2026-10-27 23:35:49','2026-10-27 23:35:49',NULL,NULL,NULL),(197,'SCH/2026/0095',NULL,NULL,NULL,'Ivan Owusu Bempah',NULL,'Male',NULL,6,8,'active',NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,'2026-10-27 23:35:49','2026-10-27 23:35:49',NULL,NULL,NULL),(198,'SCH/2026/0096',NULL,NULL,NULL,'Nana Oppong Asamoah',NULL,'Other',NULL,6,8,'active',NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,'2026-10-27 23:35:49','2026-10-27 23:35:49',NULL,NULL,NULL),(199,'SCH/2026/0097',NULL,NULL,NULL,'Kristin Elsie Fosuaa Frimpong',NULL,'Female',NULL,6,8,'active',NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,'2026-10-27 23:35:49','2026-10-27 23:35:49',NULL,NULL,NULL),(200,'SCH/2026/0098',NULL,NULL,NULL,'Lawrence Adoko',NULL,'Male',NULL,6,8,'active',NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,'2026-10-27 23:35:49','2026-10-27 23:35:49',NULL,NULL,NULL),(201,'SCH/2026/0099',NULL,NULL,NULL,'Ann Louisa Antwiwaa Sarfo',NULL,'Female',NULL,7,9,'active',NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,'2026-10-27 23:35:49','2026-10-27 23:35:49',NULL,NULL,NULL),(202,'SCH/2026/0100',NULL,NULL,NULL,'McJayvyn Jnr. Kuffour',NULL,'Male',NULL,7,9,'active',NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,'2026-10-27 23:35:49','2026-10-27 23:35:49',NULL,NULL,NULL),(203,'SCH/2026/0101',NULL,NULL,NULL,'Ama Nhyira Amankwah Darkwah',NULL,'Female',NULL,7,9,'active',NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,'2026-10-27 23:35:49','2026-10-27 23:35:49',NULL,NULL,NULL),(204,'SCH/2026/0102',NULL,NULL,NULL,'Persis Appiah Yeboah',NULL,'Female',NULL,7,9,'active',NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,'2026-10-27 23:35:49','2026-10-27 23:35:49',NULL,NULL,NULL),(205,'SCH/2026/0103',NULL,NULL,NULL,'Papa Owusu Ankomah',NULL,'Male',NULL,7,9,'active',NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,'2026-10-27 23:35:49','2026-10-27 23:35:49',NULL,NULL,NULL),(206,'SCH/2026/0104',NULL,NULL,NULL,'Kemuel Owusu Afriyie',NULL,'Male',NULL,7,9,'active',NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,'2026-10-27 23:35:49','2026-10-27 23:35:49',NULL,NULL,NULL),(207,'SCH/2026/0105',NULL,NULL,NULL,'Barimah Boakye Boateng Opoku',NULL,'Male',NULL,7,9,'active',NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,'2026-10-27 23:35:49','2026-10-27 23:35:49',NULL,NULL,NULL),(208,'SCH/2026/0106',NULL,NULL,NULL,'Ernest Opoku',NULL,'Male',NULL,7,9,'active',NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,'2026-10-27 23:35:49','2026-10-27 23:35:49',NULL,NULL,NULL),(209,'SCH/2026/0107',NULL,NULL,NULL,'Teddy Chrystar Adeleyine',NULL,'Male',NULL,7,9,'active',NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,'2026-10-27 23:35:49','2026-10-27 23:35:49',NULL,NULL,NULL),(210,'SCH/2026/0108',NULL,NULL,NULL,'Marcel Kyeretwie-Agyemang',NULL,'Male',NULL,7,9,'active',NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,'2026-10-27 23:35:49','2026-10-27 23:35:49',NULL,NULL,NULL),(211,'SCH/2026/0109',NULL,NULL,NULL,'Nana Afia Appiah Assibey',NULL,'Female',NULL,7,9,'active',NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,'2026-10-27 23:35:49','2026-10-27 23:35:49',NULL,NULL,NULL),(212,'SCH/2026/0110',NULL,NULL,NULL,'Shullamite A. Dzidulali Opoku',NULL,'Female',NULL,7,9,'active',NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,'2026-10-27 23:35:49','2026-10-27 23:35:49',NULL,NULL,NULL),(213,'SCH/2026/0111',NULL,NULL,NULL,'Patrick Agyei Amoako',NULL,'Male',NULL,7,9,'active',NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,'2026-10-27 23:35:49','2026-10-27 23:35:49',NULL,NULL,NULL),(214,'SCH/2026/0112',NULL,NULL,NULL,'Akosua Eduwaa Nimako Baah',NULL,'Female',NULL,7,9,'active',NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,'2026-10-27 23:35:49','2026-10-27 23:35:49',NULL,NULL,NULL),(215,'SCH/2026/0113',NULL,NULL,NULL,'Collins Tuffour Antwi Osei',NULL,'Male',NULL,7,9,'active',NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,'2026-10-27 23:35:49','2026-10-27 23:35:49',NULL,NULL,NULL),(216,'SCH/2026/0114',NULL,NULL,NULL,'Tuffour Boateng',NULL,'Other',NULL,7,9,'active',NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,'2026-10-27 23:35:49','2026-10-27 23:35:49',NULL,NULL,NULL),(217,'SCH/2026/0115',NULL,NULL,NULL,'Solomon Salali',NULL,'Male',NULL,7,9,'active',NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,'2026-10-27 23:35:49','2026-10-27 23:35:49',NULL,NULL,NULL),(218,'SCH/2026/0116',NULL,NULL,NULL,'Asmond Boakye Marfo',NULL,'Male',NULL,7,9,'active',NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,'2026-10-27 23:35:49','2026-10-27 23:35:49',NULL,NULL,NULL),(219,'SCH/2026/0117',NULL,NULL,NULL,'Joshua Yaw Anane',NULL,'Male',NULL,7,9,'active',NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,'2026-10-27 23:35:49','2026-10-27 23:35:49',NULL,NULL,NULL),(220,'SCH/2026/0118',NULL,NULL,NULL,'Veilla Nyarko Bempah',NULL,'Female',NULL,7,9,'active',NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,'2026-10-27 23:35:49','2026-10-27 23:35:49',NULL,NULL,NULL),(221,'SCH/2026/0119',NULL,NULL,NULL,'Nana Akua Serwaa Acheampong',NULL,'Female',NULL,7,9,'active',NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,'2026-10-27 23:35:49','2026-10-27 23:35:49',NULL,NULL,NULL),(222,'SCH/2026/0120',NULL,NULL,NULL,'Isaiah Agyemang Yeboah',NULL,'Male',NULL,7,9,'active',NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,'2026-10-27 23:35:49','2026-10-27 23:35:49',NULL,NULL,NULL),(223,'SCH/2026/0121',NULL,NULL,NULL,'Benaiah Kusi Fosu',NULL,'Male',NULL,7,9,'active',NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,'2026-10-27 23:35:49','2026-10-27 23:35:49',NULL,NULL,NULL),(224,'SCH/2026/0122',NULL,NULL,NULL,'Blessing Asima Dartey',NULL,'Female',NULL,7,9,'active',NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,'2026-10-27 23:35:49','2026-10-27 23:35:49',NULL,NULL,NULL),(225,'SCH/2026/0123',NULL,NULL,NULL,'Wisdom Ofori Addo',NULL,'Male',NULL,7,9,'active',NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,'2026-10-27 23:35:49','2026-10-27 23:35:49',NULL,NULL,NULL),(226,'SCH/2026/0124',NULL,NULL,NULL,'Mavis Nyamekye Yiadom',NULL,'Female',NULL,7,9,'active',NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,'2026-10-27 23:35:49','2026-10-27 23:35:49',NULL,NULL,NULL),(227,'SCH/2026/0125',NULL,NULL,NULL,'Chrissy Saaniano',NULL,'Female',NULL,8,10,'active',NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,'2026-10-27 23:35:49','2026-10-27 23:35:49',NULL,NULL,NULL),(228,'SCH/2026/0126',NULL,NULL,NULL,'Eric Ekow Atta Ackom',NULL,'Male',NULL,8,10,'active',NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,'2026-10-27 23:35:49','2026-10-27 23:35:49',NULL,NULL,NULL),(229,'SCH/2026/0127',NULL,NULL,NULL,'Eden Asiedu',NULL,'Male',NULL,8,10,'active',NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,'2026-10-27 23:35:49','2026-10-27 23:35:49',NULL,NULL,NULL),(230,'SCH/2026/0128',NULL,NULL,NULL,'Oceane Yeboah Kwarfo',NULL,'Female',NULL,8,10,'active',NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,'2026-10-27 23:35:49','2026-10-27 23:35:49',NULL,NULL,NULL),(231,'SCH/2026/0129',NULL,NULL,NULL,'Emerald Tiwaa Opoku Ware',NULL,'Female',NULL,8,10,'active',NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,'2026-10-27 23:35:49','2026-10-27 23:35:49',NULL,NULL,NULL),(232,'SCH/2026/0130',NULL,NULL,NULL,'Asonsen-Abanten Adu Boakye',NULL,'Other',NULL,8,10,'active',NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,'2026-10-27 23:35:49','2026-10-27 23:35:49',NULL,NULL,NULL),(233,'SCH/2026/0131',NULL,NULL,NULL,'Evlogia Pokuaa Boateng',NULL,'Female',NULL,8,10,'active',NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,'2026-10-27 23:35:49','2026-10-27 23:35:49',NULL,NULL,NULL),(234,'SCH/2026/0132',NULL,NULL,NULL,'Perez Nana Akwasi Sarpong',NULL,'Male',NULL,8,10,'active',NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,'2026-10-27 23:35:49','2026-10-27 23:35:49',NULL,NULL,NULL),(235,'SCH/2026/0133',NULL,NULL,NULL,'Neriah Sarponmaa Berchie',NULL,'Female',NULL,8,10,'active',NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,'2026-10-27 23:35:49','2026-10-27 23:35:49',NULL,NULL,NULL),(236,'SCH/2026/0134',NULL,NULL,NULL,'Gad Sams Graham',NULL,'Male',NULL,8,10,'active',NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,'2026-10-27 23:35:49','2026-10-27 23:35:49',NULL,NULL,NULL),(237,'SCH/2026/0135',NULL,NULL,NULL,'Justin Nana Osei Sarfo',NULL,'Male',NULL,8,10,'active',NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,'2026-10-27 23:35:49','2026-10-27 23:35:49',NULL,NULL,NULL),(238,'SCH/2026/0136',NULL,NULL,NULL,'Genesis Nana Afrah Adjei',NULL,'Female',NULL,8,10,'active',NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,'2026-10-27 23:35:49','2026-10-27 23:35:49',NULL,NULL,NULL),(239,'SCH/2026/0137',NULL,NULL,NULL,'Lord Nhyiraba Yankey',NULL,'Male',NULL,8,10,'active',NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,'2026-10-27 23:35:49','2026-10-27 23:35:49',NULL,NULL,NULL),(240,'SCH/2026/0138',NULL,NULL,NULL,'Yaa Agyeiwaa Brenyah',NULL,'Female',NULL,8,10,'active',NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,'2026-10-27 23:35:49','2026-10-27 23:35:49',NULL,NULL,NULL),(241,'SCH/2026/0139',NULL,NULL,NULL,'Nyameama Twum-Barimah Adusei',NULL,'Female',NULL,8,10,'active',NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,'2026-10-27 23:35:49','2026-10-27 23:35:49',NULL,NULL,NULL),(242,'SCH/2026/0140',NULL,NULL,NULL,'Agnes Nhyiraba Agyemang',NULL,'Female',NULL,8,10,'active',NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,'2026-10-27 23:35:49','2026-10-27 23:35:49',NULL,NULL,NULL),(243,'SCH/2026/0141',NULL,NULL,NULL,'Caleb Kwadwo Agyekum Jnr.',NULL,'Male',NULL,8,10,'active',NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,'2026-10-27 23:35:49','2026-10-27 23:35:49',NULL,NULL,NULL),(244,'SCH/2026/0142',NULL,NULL,NULL,'George Nana Antwi Koduah',NULL,'Male',NULL,8,10,'active',NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,'2026-10-27 23:35:49','2026-10-27 23:35:49',NULL,NULL,NULL),(245,'SCH/2026/0143',NULL,NULL,NULL,'Lilly-Ann Amoo-Mensah',NULL,'Female',NULL,8,10,'active',NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,'2026-10-27 23:35:49','2026-10-27 23:35:49',NULL,NULL,NULL),(246,'SCH/2026/0144',NULL,NULL,NULL,'Gracious Redeemer Appiah',NULL,'Female',NULL,8,10,'active',NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,'2026-10-27 23:35:49','2026-10-27 23:35:49',NULL,NULL,NULL),(247,'SCH/2026/0145',NULL,NULL,NULL,'Nana Kwadwo Takyi Asuman-Frimpong',NULL,'Male',NULL,8,10,'active',NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,'2026-10-27 23:35:49','2026-10-27 23:35:49',NULL,NULL,NULL),(248,'SCH/2026/0146',NULL,NULL,NULL,'Dylin Donavin Owusu',NULL,'Male',NULL,8,10,'active',NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,'2026-10-27 23:35:49','2026-10-27 23:35:49',NULL,NULL,NULL),(249,'SCH/2026/0147',NULL,NULL,NULL,'Richlove Owusu Bempah',NULL,'Male',NULL,8,10,'active',NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,'2026-10-27 23:35:49','2026-10-27 23:35:49',NULL,NULL,NULL),(250,'SCH/2026/0148',NULL,NULL,NULL,'Kwame Oppong Akwaboah',NULL,'Male',NULL,8,10,'active',NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,'2026-10-27 23:35:49','2026-10-27 23:35:49',NULL,NULL,NULL),(251,'SCH/2026/0149',NULL,NULL,NULL,'Miracle Oti Antwis',NULL,'Female',NULL,8,10,'active',NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,'2026-10-27 23:35:49','2026-10-27 23:35:49',NULL,NULL,NULL),(252,'SCH/2026/0150',NULL,NULL,NULL,'Nhyira Owusu',NULL,'Other',NULL,9,11,'active',NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,'2026-10-27 23:35:49','2026-10-27 23:35:49',NULL,NULL,NULL),(253,'SCH/2026/0151',NULL,NULL,NULL,'Elisah Nyamekye Owusu Baah',NULL,'Other',NULL,9,11,'active',NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,'2026-10-27 23:35:49','2026-10-27 23:35:49',NULL,NULL,NULL),(254,'SCH/2026/0152',NULL,NULL,NULL,'David Kofi Adom',NULL,'Male',NULL,9,11,'active',NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,'2026-10-27 23:35:49','2026-10-27 23:35:49',NULL,NULL,NULL),(255,'SCH/2026/0153',NULL,NULL,NULL,'Reginald Ackoh Turkson',NULL,'Male',NULL,9,11,'active',NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,'2026-10-27 23:35:49','2026-10-27 23:35:49',NULL,NULL,NULL),(256,'SCH/2026/0154',NULL,NULL,NULL,'Felicia Aseda Kwarteng',NULL,'Female',NULL,9,11,'active',NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,'2026-10-27 23:35:49','2026-10-27 23:35:49',NULL,NULL,NULL),(257,'SCH/2026/0155',NULL,NULL,NULL,'Josephine Ama Ayebea Cantey',NULL,'Female',NULL,9,11,'active',NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,'2026-10-27 23:35:49','2026-10-27 23:35:49',NULL,NULL,NULL),(258,'SCH/2026/0156',NULL,NULL,NULL,'Josephina Ama Adzkyee Cantey',NULL,'Female',NULL,9,11,'active',NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,'2026-10-27 23:35:49','2026-10-27 23:35:49',NULL,NULL,NULL),(259,'SCH/2026/0157',NULL,NULL,NULL,'Ketrah Serwaa Afriyie',NULL,'Female',NULL,9,11,'active',NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,'2026-10-27 23:35:49','2026-10-27 23:35:49',NULL,NULL,NULL),(260,'SCH/2026/0158',NULL,NULL,NULL,'Briana Agyemang Duah',NULL,'Female',NULL,9,11,'active',NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,'2026-10-27 23:35:49','2026-10-27 23:35:49',NULL,NULL,NULL),(261,'SCH/2026/0159',NULL,NULL,NULL,'Kofi Ampomah A. Acquah',NULL,'Male',NULL,9,11,'active',NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,'2026-10-27 23:35:49','2026-10-27 23:35:49',NULL,NULL,NULL),(262,'SCH/2026/0160',NULL,NULL,NULL,'Johan Nana Ampofo Incoom',NULL,'Male',NULL,9,11,'active',NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,'2026-10-27 23:35:49','2026-10-27 23:35:49',NULL,NULL,NULL),(263,'SCH/2026/0161',NULL,NULL,NULL,'Nana Kwadwo Ampomah-Ayisi',NULL,'Male',NULL,9,11,'active',NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,'2026-10-27 23:35:49','2026-10-27 23:35:49',NULL,NULL,NULL),(264,'SCH/2026/0162',NULL,NULL,NULL,'Nathaniel Coffie Snr.',NULL,'Male',NULL,9,11,'active',NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,'2026-10-27 23:35:49','2026-10-27 23:35:49',NULL,NULL,NULL),(265,'SCH/2026/0163',NULL,NULL,NULL,'Nathaniel Coffie Jnr.',NULL,'Male',NULL,9,11,'active',NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,'2026-10-27 23:35:49','2026-10-27 23:35:49',NULL,NULL,NULL),(266,'SCH/2026/0164',NULL,NULL,NULL,'Samuel Mcjakes Sackey Osei',NULL,'Male',NULL,9,11,'active',NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,'2026-10-27 23:35:49','2026-10-27 23:35:49',NULL,NULL,NULL),(267,'SCH/2026/0165',NULL,NULL,NULL,'Catherine Armah',NULL,'Female',NULL,9,11,'active',NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,'2026-10-27 23:35:49','2026-10-27 23:35:49',NULL,NULL,NULL),(268,'SCH/2026/0166',NULL,NULL,NULL,'David Salali',NULL,'Male',NULL,9,11,'active',NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,'2026-10-27 23:35:49','2026-10-27 23:35:49',NULL,NULL,NULL),(269,'SCH/2026/0167',NULL,NULL,NULL,'Ama Adepa Gyamfua Acheampong',NULL,'Female',NULL,9,11,'active',NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,'2026-10-27 23:35:49','2026-10-27 23:35:49',NULL,NULL,NULL),(270,'SCH/2026/0168',NULL,NULL,NULL,'Marcel Alex Sarfo Frimpong',NULL,'Male',NULL,9,11,'active',NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,'2026-10-27 23:35:49','2026-10-27 23:35:49',NULL,NULL,NULL),(271,'SCH/2026/0169',NULL,NULL,NULL,'Angelin Acheampomaa Yeboah',NULL,'Female',NULL,9,11,'active',NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,'2026-10-27 23:35:49','2026-10-27 23:35:49',NULL,NULL,NULL),(272,'SCH/2026/0170',NULL,NULL,NULL,'Eron Ampomah Boateng',NULL,'Male',NULL,9,11,'active',NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,'2026-10-27 23:35:49','2026-10-27 23:35:49',NULL,NULL,NULL),(273,'SCH/2026/0171',NULL,NULL,NULL,'Blessing Ofori Addo',NULL,'Female',NULL,9,11,'active',NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,'2026-10-27 23:35:49','2026-10-27 23:35:49',NULL,NULL,NULL),(274,'SCH/2026/0172',NULL,NULL,NULL,'Aaron Kwasi Adomako',NULL,'Male',NULL,9,11,'active',NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,'2026-10-27 23:35:49','2026-10-27 23:35:49',NULL,NULL,NULL),(275,'SCH/2026/0173',NULL,NULL,NULL,'Jaedon Acquah Wesley',NULL,'Male',NULL,10,12,'active',NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,'2026-10-27 23:35:49','2026-10-27 23:35:49',NULL,NULL,NULL),(276,'SCH/2026/0174',NULL,NULL,NULL,'David Anim Kontor',NULL,'Male',NULL,10,12,'active',NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,'2026-10-27 23:35:49','2026-10-27 23:35:49',NULL,NULL,NULL),(277,'SCH/2026/0175',NULL,NULL,NULL,'Abishaq Brempomaa Saah',NULL,'Female',NULL,10,12,'active',NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,'2026-10-27 23:35:49','2026-10-27 23:35:49',NULL,NULL,NULL),(278,'SCH/2026/0176',NULL,NULL,NULL,'Barima Kofi Okyere Sarpong',NULL,'Male',NULL,10,12,'active',NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,'2026-10-27 23:35:49','2026-10-27 23:35:49',NULL,NULL,NULL),(279,'SCH/2026/0177',NULL,NULL,NULL,'Stacy Durowaa Opoku',NULL,'Female',NULL,10,12,'active',NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,'2026-10-27 23:35:49','2026-10-27 23:35:49',NULL,NULL,NULL),(280,'SCH/2026/0178',NULL,NULL,NULL,'Kwame Annu Odoom',NULL,'Male',NULL,10,12,'active',NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,'2026-10-27 23:35:49','2026-10-27 23:35:49',NULL,NULL,NULL),(281,'SCH/2026/0179',NULL,NULL,NULL,'Peggy Ramos',NULL,'Female',NULL,10,12,'active',NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,'2026-10-27 23:35:49','2026-10-27 23:35:49',NULL,NULL,NULL),(282,'SCH/2026/0180',NULL,NULL,NULL,'Melissa Amanimaa Kwarteng',NULL,'Female',NULL,10,12,'active',NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,'2026-10-27 23:35:49','2026-10-27 23:35:49',NULL,NULL,NULL),(283,'SCH/2026/0181',NULL,NULL,NULL,'Armstrong Nana Asiedu Koduah',NULL,'Male',NULL,10,12,'active',NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,'2026-10-27 23:35:49','2026-10-27 23:35:49',NULL,NULL,NULL),(284,'SCH/2026/0182',NULL,NULL,NULL,'Eliana Adoma Mensah',NULL,'Female',NULL,10,12,'active',NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,'2026-10-27 23:35:49','2026-10-27 23:35:49',NULL,NULL,NULL),(285,'SCH/2026/0183',NULL,NULL,NULL,'Evana Aseda Mensah',NULL,'Female',NULL,10,12,'active',NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,'2026-10-27 23:35:50','2026-10-27 23:35:50',NULL,NULL,NULL),(286,'SCH/2026/0184',NULL,NULL,NULL,'Omari Boateng',NULL,'Male',NULL,10,12,'active',NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,'2026-10-27 23:35:50','2026-10-27 23:35:50',NULL,NULL,NULL),(287,'SCH/2026/0185',NULL,NULL,NULL,'Adelaide Ama Takyiwaah Mensah',NULL,'Female',NULL,10,12,'active',NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,'2026-10-27 23:35:50','2026-10-27 23:35:50',NULL,NULL,NULL),(288,'SCH/2026/0186',NULL,NULL,NULL,'Kofi Obrempong Acheampong',NULL,'Male',NULL,10,12,'active',NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,'2026-10-27 23:35:50','2026-10-27 23:35:50',NULL,NULL,NULL),(289,'SCH/2026/0187',NULL,NULL,NULL,'Alex A. Yeboah',NULL,'Male',NULL,10,12,'active',NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,'2026-10-27 23:35:50','2026-10-27 23:35:50',NULL,NULL,NULL),(290,'SCH/2026/0188',NULL,NULL,NULL,'Jayden Baffour Awuah',NULL,'Male',NULL,10,12,'active',NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,'2026-10-27 23:35:50','2026-10-27 23:35:50',NULL,NULL,NULL),(291,'SCH/2026/0189',NULL,NULL,NULL,'Mispa Oforiwaa',NULL,'Female',NULL,10,12,'active',NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,'2026-10-27 23:35:50','2026-10-27 23:35:50',NULL,NULL,NULL),(292,'SCH/2026/0190',NULL,NULL,NULL,'Aseda Yaw Ohene Gyasi-Yamoah',NULL,'Male',NULL,10,12,'active',NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,'2026-10-27 23:35:50','2026-10-27 23:35:50',NULL,NULL,NULL),(293,'SCH/2026/0191',NULL,NULL,NULL,'Layton Saaniano',NULL,'Male',NULL,11,13,'active',NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,'2026-10-27 23:35:50','2026-10-27 23:35:50',NULL,NULL,NULL),(294,'SCH/2026/0192',NULL,NULL,NULL,'Yaa Atwiwaa Sarkodie Agyei',NULL,'Female',NULL,11,13,'active',NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,'2026-10-27 23:35:50','2026-10-27 23:35:50',NULL,NULL,NULL),(295,'SCH/2026/0193',NULL,NULL,NULL,'Andrews Nhyiraba Kwarteng',NULL,'Male',NULL,11,13,'active',NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,'2026-10-27 23:35:50','2026-10-27 23:35:50',NULL,NULL,NULL),(296,'SCH/2026/0194',NULL,NULL,NULL,'Emmanuella Sarfo Dickson',NULL,'Female',NULL,11,13,'active',NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,'2026-10-27 23:35:50','2026-10-27 23:35:50',NULL,NULL,NULL),(297,'SCH/2026/0195',NULL,NULL,NULL,'Godline Kofi Asante',NULL,'Male',NULL,11,13,'active',NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,'2026-10-27 23:35:50','2026-10-27 23:35:50',NULL,NULL,NULL),(298,'SCH/2026/0196',NULL,NULL,NULL,'Harriet Opoku',NULL,'Female',NULL,11,13,'active',NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,'2026-10-27 23:35:50','2026-10-27 23:35:50',NULL,NULL,NULL),(299,'SCH/2026/0197',NULL,NULL,NULL,'Chantel Asarewaa Obeng',NULL,'Female',NULL,11,13,'active',NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,'2026-10-27 23:35:50','2026-10-27 23:35:50',NULL,NULL,NULL),(300,'SCH/2026/0198',NULL,NULL,NULL,'Emerald Otooba Otoo-Boison',NULL,'Female',NULL,11,13,'active',NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,'2026-10-27 23:35:50','2026-10-27 23:35:50',NULL,NULL,NULL),(301,'SCH/2026/0199',NULL,NULL,NULL,'Richard Owusu Agyemang Sallah',NULL,'Male',NULL,11,13,'active',NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,'2026-10-27 23:35:50','2026-10-27 23:35:50',NULL,NULL,NULL),(302,'SCH/2026/0200',NULL,NULL,NULL,'John Owusu Boadi',NULL,'Male',NULL,11,13,'active',NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,'2026-10-27 23:35:50','2026-10-27 23:35:50',NULL,NULL,NULL),(303,'SCH/2026/0201',NULL,NULL,NULL,'Nana Yaw Ampomah-Ayisi',NULL,'Male',NULL,11,13,'active',NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,'2026-10-27 23:35:50','2026-10-27 23:35:50',NULL,NULL,NULL),(304,'SCH/2026/0202',NULL,NULL,NULL,'Elisha Armah',NULL,'Male',NULL,11,13,'active',NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,'2026-10-27 23:35:50','2026-10-27 23:35:50',NULL,NULL,NULL),(305,'SCH/2026/0203',NULL,NULL,NULL,'Malvin Osei Kuffour',NULL,'Male',NULL,11,13,'active',NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,'2026-10-27 23:35:50','2026-10-27 23:35:50',NULL,NULL,NULL),(306,'SCH/2026/0204',NULL,NULL,NULL,'Shawn Donald Ofori Anane',NULL,'Male',NULL,11,13,'active',NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,'2026-10-27 23:35:50','2026-10-27 23:35:50',NULL,NULL,NULL),(307,'SCH/2026/0205',NULL,NULL,NULL,'Mekayla Nhyiraba Appiah',NULL,'Female',NULL,11,13,'active',NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,'2026-10-27 23:35:50','2026-10-27 23:35:50',NULL,NULL,NULL),(308,'SCH/2026/0206',NULL,NULL,NULL,'Gabriel-Joshua Adom Siaw',NULL,'Male',NULL,11,13,'active',NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,'2026-10-27 23:35:50','2026-10-27 23:35:50',NULL,NULL,NULL),(309,'SCH/2026/0207',NULL,NULL,NULL,'Jaden Bohyeba Danso',NULL,'Male',NULL,11,13,'active',NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,'2026-10-27 23:35:50','2026-10-27 23:35:50',NULL,NULL,NULL),(310,'SCH/2026/0208',NULL,NULL,NULL,'Doddrige Freduah Oppongs',NULL,'Male',NULL,11,13,'active',NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,'2026-10-27 23:35:50','2026-10-27 23:35:50',NULL,NULL,NULL),(311,'SCH/2026/0209',NULL,NULL,NULL,'Akosuah Afriyie Gyimah',NULL,'Female',NULL,12,14,'active',NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,'2026-10-27 23:35:50','2026-10-27 23:35:50',NULL,NULL,NULL),(312,'SCH/2026/0210',NULL,NULL,NULL,'Jeremy Acquah Wesley',NULL,'Male',NULL,12,14,'active',NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,'2026-10-27 23:35:50','2026-10-27 23:35:50',NULL,NULL,NULL),(313,'SCH/2026/0211',NULL,NULL,NULL,'Ethan Boakye Yiadom Kontor',NULL,'Male',NULL,12,14,'active',NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,'2026-10-27 23:35:50','2026-10-27 23:35:50',NULL,NULL,NULL),(314,'SCH/2026/0212',NULL,NULL,NULL,'Ramsey Amandi',NULL,'Male',NULL,12,14,'active',NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,'2026-10-27 23:35:50','2026-10-27 23:35:50',NULL,NULL,NULL),(315,'SCH/2026/0213',NULL,NULL,NULL,'Joel Owusu',NULL,'Male',NULL,12,14,'active',NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,'2026-10-27 23:35:50','2026-10-27 23:35:50',NULL,NULL,NULL),(316,'SCH/2026/0214',NULL,NULL,NULL,'Perkins Owusu Adade Mensah',NULL,'Male',NULL,12,14,'active',NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,'2026-10-27 23:35:50','2026-10-27 23:35:50',NULL,NULL,NULL),(317,'SCH/2026/0215',NULL,NULL,NULL,'Abigail Asantewaa Kwarfo',NULL,'Female',NULL,12,14,'active',NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,'2026-10-27 23:35:50','2026-10-27 23:35:50',NULL,NULL,NULL),(318,'SCH/2026/0216',NULL,NULL,NULL,'Jennell Appiagyei Boakye',NULL,'Female',NULL,12,14,'active',NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,'2026-10-27 23:35:50','2026-10-27 23:35:50',NULL,NULL,NULL),(319,'SCH/2026/0217',NULL,NULL,NULL,'Daniel Kingslord Owusu Achiaw',NULL,'Male',NULL,12,14,'active',NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,'2026-10-27 23:35:50','2026-10-27 23:35:50',NULL,NULL,NULL),(320,'SCH/2026/0218',NULL,NULL,NULL,'Paul Ababio Boakye-Gyamfi',NULL,'Male',NULL,12,14,'active',NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,'2026-10-27 23:35:50','2026-10-27 23:35:50',NULL,NULL,NULL),(321,'SCH/2026/0219',NULL,NULL,NULL,'Nathan Sarfo Frimpong',NULL,'Male',NULL,12,14,'active',NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,'2026-10-27 23:35:50','2026-10-27 23:35:50',NULL,NULL,NULL),(322,'SCH/2026/0220',NULL,NULL,NULL,'Monica Nimo Kwarteng',NULL,'Female',NULL,13,15,'active',NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,'2026-10-27 23:35:50','2026-10-27 23:35:50',NULL,NULL,NULL),(323,'SCH/2026/0221',NULL,NULL,NULL,'Bernard Kofi Aseda Opoku',NULL,'Male',NULL,13,15,'active',NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,'2026-10-27 23:35:50','2026-10-27 23:35:50',NULL,NULL,NULL),(324,'SCH/2026/0222',NULL,NULL,NULL,'Hilary Owusu Anane',NULL,'Male',NULL,13,15,'active',NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,'2026-10-27 23:35:50','2026-10-27 23:35:50',NULL,NULL,NULL),(325,'SCH/2026/0223',NULL,NULL,NULL,'Megan Agyemang Duah',NULL,'Female',NULL,13,15,'active',NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,'2026-10-27 23:35:50','2026-10-27 23:35:50',NULL,NULL,NULL),(326,'SCH/2026/0224',NULL,NULL,NULL,'Stephen Opoku',NULL,'Male',NULL,13,15,'active',NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,'2026-10-27 23:35:50','2026-10-27 23:35:50',NULL,NULL,NULL),(327,'SCH/2026/0225',NULL,NULL,NULL,'Lorraine Owusu Agyemang',NULL,'Female',NULL,13,15,'active',NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,'2026-10-27 23:35:50','2026-10-27 23:35:50',NULL,NULL,NULL),(328,'SCH/2026/0226',NULL,NULL,NULL,'Anthony Owusu Gyapong',NULL,'Male',NULL,13,15,'active',NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,'2026-10-27 23:35:50','2026-10-27 23:35:50',NULL,NULL,NULL),(329,'SCH/2026/0227',NULL,NULL,NULL,'Chloe Abena Bening',NULL,'Female',NULL,13,15,'active',NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,'2026-10-27 23:35:50','2026-10-27 23:35:50',NULL,NULL,NULL),(330,'SCH/2026/0228',NULL,NULL,NULL,'Jesmirac Boafowaa Appiah',NULL,'Female',NULL,13,15,'active',NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,'2026-10-27 23:35:50','2026-10-27 23:35:50',NULL,NULL,NULL),(331,'SCH/2026/0229',NULL,NULL,NULL,'El-Kennedy Nyarko Duah',NULL,'Male',NULL,13,15,'active',NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,'2026-10-27 23:35:50','2026-10-27 23:35:50',NULL,NULL,NULL),(332,'SCH/2026/0230',NULL,NULL,NULL,'Gilbert Nana Amoako Appiah',NULL,'Male',NULL,13,15,'active',NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,'2026-10-27 23:35:50','2026-10-27 23:35:50',NULL,NULL,NULL),(333,'SCH/2026/0231',NULL,NULL,NULL,'Nadia Mohammed',NULL,'Female',NULL,13,15,'active',NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,'2026-10-27 23:35:50','2026-10-27 23:35:50',NULL,NULL,NULL),(334,'SCH/2026/0232',NULL,NULL,NULL,'Precious Agyena Adomaa',NULL,'Female',NULL,13,15,'active',NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,'2026-10-27 23:35:50','2026-10-27 23:35:50',NULL,NULL,NULL);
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
INSERT INTO `subject_teacher` VALUES (2,2,1,NULL,NULL),(6,96,14,NULL,NULL),(7,102,14,NULL,NULL),(8,129,14,NULL,NULL),(9,111,14,NULL,NULL),(10,88,14,NULL,NULL),(11,147,14,NULL,NULL),(12,138,14,NULL,NULL),(13,120,14,NULL,NULL),(14,160,16,NULL,NULL),(15,97,16,NULL,NULL),(16,103,16,NULL,NULL),(17,154,16,NULL,NULL),(18,130,16,NULL,NULL),(19,151,16,NULL,NULL),(20,112,16,NULL,NULL),(21,89,16,NULL,NULL),(22,148,16,NULL,NULL),(23,139,16,NULL,NULL),(24,121,16,NULL,NULL),(47,95,17,NULL,NULL),(48,101,17,NULL,NULL),(49,128,17,NULL,NULL),(50,110,17,NULL,NULL),(51,87,17,NULL,NULL),(52,146,17,NULL,NULL),(53,137,17,NULL,NULL),(54,119,17,NULL,NULL),(55,92,18,NULL,NULL),(56,80,18,NULL,NULL),(57,82,18,NULL,NULL),(58,84,18,NULL,NULL),(59,92,19,NULL,NULL),(60,80,19,NULL,NULL),(61,82,19,NULL,NULL),(62,84,19,NULL,NULL),(63,163,20,NULL,NULL),(64,115,20,NULL,NULL),(65,124,20,NULL,NULL),(66,164,20,NULL,NULL),(67,116,20,NULL,NULL),(68,125,20,NULL,NULL),(69,93,21,NULL,NULL),(70,81,21,NULL,NULL),(71,83,21,NULL,NULL),(72,85,21,NULL,NULL),(73,161,22,NULL,NULL),(74,98,22,NULL,NULL),(75,104,22,NULL,NULL),(76,155,22,NULL,NULL),(77,131,22,NULL,NULL),(78,152,22,NULL,NULL),(79,113,22,NULL,NULL),(80,90,22,NULL,NULL),(81,149,22,NULL,NULL),(82,140,22,NULL,NULL),(83,122,22,NULL,NULL),(84,94,15,NULL,NULL),(85,100,15,NULL,NULL),(86,127,15,NULL,NULL),(87,109,15,NULL,NULL),(88,86,15,NULL,NULL),(89,145,15,NULL,NULL),(90,136,15,NULL,NULL),(91,118,15,NULL,NULL),(92,151,23,NULL,NULL),(93,139,23,NULL,NULL),(94,152,23,NULL,NULL),(95,140,23,NULL,NULL),(96,153,23,NULL,NULL),(97,141,23,NULL,NULL),(98,142,23,NULL,NULL),(99,176,23,NULL,NULL);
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
INSERT INTO `subjects` VALUES (2,'ENG201','English Language','',3.00,13,NULL,NULL,1,'2026-08-16 04:21:03','2026-08-16 04:21:03'),(80,'LIT-KG1','Language and Literacy',NULL,1.00,4,NULL,NULL,1,'2026-09-24 08:11:31','2026-09-24 08:11:31'),(81,'LIT-KG2','Language and Literacy',NULL,1.00,5,NULL,NULL,1,'2026-09-24 08:11:31','2026-09-24 08:11:31'),(82,'NUM-KG1','Numeracy',NULL,1.00,4,NULL,NULL,1,'2026-09-24 08:11:31','2026-09-24 08:11:31'),(83,'NUM-KG2','Numeracy',NULL,1.00,5,NULL,NULL,1,'2026-09-24 08:11:31','2026-09-24 08:11:31'),(84,'OWOP-KG1','Our World Our People',NULL,1.00,4,NULL,NULL,0,'2026-09-24 08:11:31','2026-09-24 08:11:31'),(85,'OWOP-KG2','Our World Our People',NULL,1.00,5,NULL,NULL,0,'2026-09-24 08:11:31','2026-09-24 08:11:31'),(86,'OWOP-B1','Our World Our People',NULL,1.00,6,NULL,NULL,0,'2026-09-24 08:11:31','2026-09-24 08:11:31'),(87,'OWOP-B2','Our World Our People',NULL,1.00,7,NULL,NULL,0,'2026-09-24 08:11:31','2026-09-24 08:11:31'),(88,'OWOP-B3','Our World Our People',NULL,1.00,8,NULL,NULL,0,'2026-09-24 08:11:31','2026-09-24 08:11:31'),(89,'OWOP-B4','Our World Our People',NULL,1.00,9,NULL,NULL,0,'2026-09-24 08:11:31','2026-09-24 08:11:31'),(90,'OWOP-B5','Our World Our People',NULL,1.00,10,NULL,NULL,0,'2026-09-24 08:11:31','2026-09-24 08:11:31'),(91,'OWOP-B6','Our World Our People',NULL,1.00,11,NULL,NULL,0,'2026-09-24 08:11:31','2026-09-24 08:11:31'),(92,'CA-KG1','Creative Arts',NULL,1.00,4,NULL,NULL,0,'2026-09-24 08:11:31','2026-09-24 08:11:31'),(93,'CA-KG2','Creative Arts',NULL,1.00,5,NULL,NULL,0,'2026-09-24 08:11:31','2026-09-24 08:11:31'),(94,'CA-B1','Creative Arts',NULL,1.00,6,NULL,NULL,0,'2026-09-24 08:11:31','2026-09-24 08:11:31'),(95,'CA-B2','Creative Arts',NULL,1.00,7,NULL,NULL,0,'2026-09-24 08:11:31','2026-09-24 08:11:31'),(96,'CA-B3','Creative Arts',NULL,1.00,8,NULL,NULL,0,'2026-09-24 08:11:31','2026-09-24 08:11:31'),(97,'CA-B4','Creative Arts',NULL,1.00,9,NULL,NULL,0,'2026-09-24 08:11:31','2026-09-24 08:11:31'),(98,'CA-B5','Creative Arts',NULL,1.00,10,NULL,NULL,0,'2026-09-24 08:11:31','2026-09-24 08:11:31'),(99,'CA-B6','Creative Arts',NULL,1.00,11,NULL,NULL,0,'2026-09-24 08:11:31','2026-09-24 08:11:31'),(100,'ENG-B1','English Language',NULL,1.00,6,NULL,NULL,1,'2026-09-24 08:11:31','2026-09-24 08:11:31'),(101,'ENG-B2','English Language',NULL,1.00,7,NULL,NULL,1,'2026-09-24 08:11:31','2026-09-24 08:11:31'),(102,'ENG-B3','English Language',NULL,1.00,8,NULL,NULL,1,'2026-09-24 08:11:31','2026-09-24 08:11:31'),(103,'ENG-B4','English Language',NULL,1.00,9,NULL,NULL,1,'2026-09-24 08:11:31','2026-09-24 08:11:31'),(104,'ENG-B5','English Language',NULL,1.00,10,NULL,NULL,1,'2026-09-24 08:11:31','2026-09-24 08:11:31'),(105,'ENG-B6','English Language',NULL,1.00,11,NULL,NULL,1,'2026-09-24 08:11:31','2026-09-24 08:11:31'),(106,'ENG-J1','English Language',NULL,1.00,12,NULL,NULL,1,'2026-09-24 08:11:31','2026-09-24 08:11:31'),(107,'ENG-J2','English Language',NULL,1.00,13,NULL,NULL,1,'2026-09-24 08:11:31','2026-09-24 08:11:31'),(108,'ENG-J3','English Language',NULL,1.00,14,NULL,NULL,1,'2026-09-24 08:11:31','2026-09-24 08:11:31'),(109,'MATH-B1','Mathematics',NULL,1.00,6,NULL,NULL,1,'2026-09-24 08:11:31','2026-09-24 08:11:31'),(110,'MATH-B2','Mathematics',NULL,1.00,7,NULL,NULL,1,'2026-09-24 08:11:31','2026-09-24 08:11:31'),(111,'MATH-B3','Mathematics',NULL,1.00,8,NULL,NULL,1,'2026-09-24 08:11:31','2026-09-24 08:11:31'),(112,'MATH-B4','Mathematics',NULL,1.00,9,NULL,NULL,1,'2026-09-24 08:11:31','2026-09-24 08:11:31'),(113,'MATH-B5','Mathematics',NULL,1.00,10,NULL,NULL,1,'2026-09-24 08:11:31','2026-09-24 08:11:31'),(114,'MATH-B6','Mathematics',NULL,1.00,11,NULL,NULL,1,'2026-09-24 08:11:31','2026-09-24 08:11:31'),(115,'MATH-J1','Mathematics',NULL,1.00,12,NULL,NULL,1,'2026-09-24 08:11:32','2026-09-24 08:11:32'),(116,'MATH-J2','Mathematics',NULL,1.00,13,NULL,NULL,1,'2026-09-24 08:11:32','2026-09-24 08:11:32'),(117,'MATH-J3','Mathematics',NULL,1.00,14,NULL,NULL,1,'2026-09-24 08:11:32','2026-09-24 08:11:32'),(118,'SCI-B1','Science',NULL,1.00,6,NULL,NULL,1,'2026-09-24 08:11:32','2026-09-24 08:11:32'),(119,'SCI-B2','Science',NULL,1.00,7,NULL,NULL,1,'2026-09-24 08:11:32','2026-09-24 08:11:32'),(120,'SCI-B3','Science',NULL,1.00,8,NULL,NULL,1,'2026-09-24 08:11:32','2026-09-24 08:11:32'),(121,'SCI-B4','Science',NULL,1.00,9,NULL,NULL,1,'2026-09-24 08:11:32','2026-09-24 08:11:32'),(122,'SCI-B5','Science',NULL,1.00,10,NULL,NULL,1,'2026-09-24 08:11:32','2026-09-24 08:11:32'),(123,'SCI-B6','Science',NULL,1.00,11,NULL,NULL,1,'2026-09-24 08:11:32','2026-09-24 08:11:32'),(124,'SCI-J1','Science',NULL,1.00,12,NULL,NULL,1,'2026-09-24 08:11:32','2026-09-24 08:11:32'),(125,'SCI-J2','Science',NULL,1.00,13,NULL,NULL,1,'2026-09-24 08:11:32','2026-09-24 08:11:32'),(126,'SCI-J3','Science',NULL,1.00,14,NULL,NULL,1,'2026-09-24 08:11:32','2026-09-24 08:11:32'),(127,'GHL-B1','Ghanaian Language',NULL,1.00,6,NULL,NULL,0,'2026-09-24 08:11:32','2026-09-24 08:11:32'),(128,'GHL-B2','Ghanaian Language',NULL,1.00,7,NULL,NULL,0,'2026-09-24 08:11:32','2026-09-24 08:11:32'),(129,'GHL-B3','Ghanaian Language',NULL,1.00,8,NULL,NULL,0,'2026-09-24 08:11:32','2026-09-24 08:11:32'),(130,'GHL-B4','Ghanaian Language',NULL,1.00,9,NULL,NULL,0,'2026-09-24 08:11:32','2026-09-24 08:11:32'),(131,'GHL-B5','Ghanaian Language',NULL,1.00,10,NULL,NULL,0,'2026-09-24 08:11:32','2026-09-24 08:11:32'),(132,'GHL-B6','Ghanaian Language',NULL,1.00,11,NULL,NULL,0,'2026-09-24 08:11:32','2026-09-24 08:11:32'),(133,'GHL-J1','Ghanaian Language',NULL,1.00,12,NULL,NULL,0,'2026-09-24 08:11:32','2026-09-24 08:11:32'),(134,'GHL-J2','Ghanaian Language',NULL,1.00,13,NULL,NULL,0,'2026-09-24 08:11:32','2026-09-24 08:11:32'),(135,'GHL-J3','Ghanaian Language',NULL,1.00,14,NULL,NULL,0,'2026-09-24 08:11:32','2026-09-24 08:11:32'),(136,'RME-B1','Religious and Moral Education',NULL,1.00,6,NULL,NULL,0,'2026-09-24 08:11:32','2026-09-24 08:11:32'),(137,'RME-B2','Religious and Moral Education',NULL,1.00,7,NULL,NULL,0,'2026-09-24 08:11:32','2026-09-24 08:11:32'),(138,'RME-B3','Religious and Moral Education',NULL,1.00,8,NULL,NULL,0,'2026-09-24 08:11:32','2026-09-24 08:11:32'),(139,'RME-B4','Religious and Moral Education',NULL,1.00,9,NULL,NULL,0,'2026-09-24 08:11:32','2026-09-24 08:11:32'),(140,'RME-B5','Religious and Moral Education',NULL,1.00,10,NULL,NULL,0,'2026-09-24 08:11:32','2026-09-24 08:11:32'),(141,'RME-B6','Religious and Moral Education',NULL,1.00,11,NULL,NULL,0,'2026-09-24 08:11:32','2026-09-24 08:11:32'),(142,'RME-J1','Religious and Moral Education',NULL,1.00,12,NULL,NULL,0,'2026-09-24 08:11:32','2026-09-24 08:11:32'),(143,'RME-J2','Religious and Moral Education',NULL,1.00,13,NULL,NULL,0,'2026-09-24 08:11:32','2026-09-24 08:11:32'),(144,'RME-J3','Religious and Moral Education',NULL,1.00,14,NULL,NULL,0,'2026-09-24 08:11:32','2026-09-24 08:11:32'),(145,'PE-B1','Physical Education',NULL,1.00,6,NULL,NULL,0,'2026-09-24 08:11:32','2026-09-24 08:11:32'),(146,'PE-B2','Physical Education',NULL,1.00,7,NULL,NULL,0,'2026-09-24 08:11:32','2026-09-24 08:11:32'),(147,'PE-B3','Physical Education',NULL,1.00,8,NULL,NULL,0,'2026-09-24 08:11:32','2026-09-24 08:11:32'),(148,'PE-B4','Physical Education',NULL,1.00,9,NULL,NULL,0,'2026-09-24 08:11:32','2026-09-24 08:11:32'),(149,'PE-B5','Physical Education',NULL,1.00,10,NULL,NULL,0,'2026-09-24 08:11:32','2026-09-24 08:11:32'),(150,'PE-B6','Physical Education',NULL,1.00,11,NULL,NULL,0,'2026-09-24 08:11:32','2026-09-24 08:11:32'),(151,'HIST-B4','History',NULL,1.00,9,NULL,NULL,0,'2026-09-24 08:11:32','2026-09-24 08:11:32'),(152,'HIST-B5','History',NULL,1.00,10,NULL,NULL,0,'2026-09-24 08:11:32','2026-09-24 08:11:32'),(153,'HIST-B6','History',NULL,1.00,11,NULL,NULL,0,'2026-09-24 08:11:32','2026-09-24 08:11:32'),(154,'FRE-B4','French',NULL,1.00,9,NULL,NULL,0,'2026-09-24 08:11:32','2026-09-24 08:11:32'),(155,'FRE-B5','French',NULL,1.00,10,NULL,NULL,0,'2026-09-24 08:11:32','2026-09-24 08:11:32'),(156,'FRE-B6','French',NULL,1.00,11,NULL,NULL,0,'2026-09-24 08:11:32','2026-09-24 08:11:32'),(157,'FRE-J1','French',NULL,1.00,12,NULL,NULL,0,'2026-09-24 08:11:32','2026-09-24 08:11:32'),(158,'FRE-J2','French',NULL,1.00,13,NULL,NULL,0,'2026-09-24 08:11:32','2026-09-24 08:11:32'),(159,'FRE-J3','French',NULL,1.00,14,NULL,NULL,0,'2026-09-24 08:11:32','2026-09-24 08:11:32'),(160,'COMP-B4','Computing',NULL,1.00,9,NULL,NULL,0,'2026-09-24 08:11:32','2026-09-24 08:11:32'),(161,'COMP-B5','Computing',NULL,1.00,10,NULL,NULL,0,'2026-09-24 08:11:32','2026-09-24 08:11:32'),(162,'COMP-B6','Computing',NULL,1.00,11,NULL,NULL,0,'2026-09-24 08:11:32','2026-09-24 08:11:32'),(163,'COMP-J1','Computing',NULL,1.00,12,NULL,NULL,0,'2026-09-24 08:11:32','2026-09-24 08:11:32'),(164,'COMP-J2','Computing',NULL,1.00,13,NULL,NULL,0,'2026-09-24 08:11:32','2026-09-24 08:11:32'),(165,'COMP-J3','Computing',NULL,1.00,14,NULL,NULL,0,'2026-09-24 08:11:32','2026-09-24 08:11:32'),(166,'SOC-J1','Social Studies',NULL,1.00,12,NULL,NULL,1,'2026-09-24 08:11:32','2026-09-24 08:11:32'),(167,'SOC-J2','Social Studies',NULL,1.00,13,NULL,NULL,1,'2026-09-24 08:11:32','2026-09-24 08:11:32'),(168,'SOC-J3','Social Studies',NULL,1.00,14,NULL,NULL,1,'2026-09-24 08:11:32','2026-09-24 08:11:32'),(169,'CT-J1','Career Technology',NULL,1.00,12,NULL,NULL,0,'2026-09-24 08:11:32','2026-09-24 08:11:32'),(170,'CT-J2','Career Technology',NULL,1.00,13,NULL,NULL,0,'2026-09-24 08:11:32','2026-09-24 08:11:32'),(171,'CT-J3','Career Technology',NULL,1.00,14,NULL,NULL,0,'2026-09-24 08:11:32','2026-09-24 08:11:32'),(172,'CAD-J1','Creative Arts and Design',NULL,1.00,12,NULL,NULL,0,'2026-09-24 08:11:32','2026-09-24 08:11:32'),(173,'CAD-J2','Creative Arts and Design',NULL,1.00,13,NULL,NULL,0,'2026-09-24 08:11:32','2026-09-24 08:11:32'),(174,'CAD-J3','Creative Arts and Design',NULL,1.00,14,NULL,NULL,0,'2026-09-24 08:11:32','2026-09-24 08:11:32'),(175,'PHE-J1','Physical and Health Education',NULL,1.00,12,NULL,NULL,0,'2026-09-24 08:11:32','2026-09-24 08:11:32'),(176,'PHE-J2','Physical and Health Education',NULL,1.00,13,NULL,NULL,0,'2026-09-24 08:11:32','2026-09-24 08:11:32'),(177,'PHE-J3','Physical and Health Education',NULL,1.00,14,NULL,NULL,0,'2026-09-24 08:11:32','2026-09-24 08:11:32');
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
INSERT INTO `teachers` VALUES (1,'Ama Owusu','aowusu@school.example.com',NULL,NULL,'STF010',NULL,'2026-08-16 04:21:20','2026-08-16 04:21:20'),(14,'MAXWELL ASANTE','jsscwelson@gmail.com','0241296812','lecturer-photos/kFCP628Gry9pE8hojXOsck764vu6jVSAQ2dRCbwI.png','TCH013',NULL,'2026-10-16 14:52:24','2026-10-16 14:52:24'),(15,'Amoah Agyemang','kojoamoah943@gmail.com','0249489304',NULL,'TCH014',NULL,'2026-10-16 14:54:37','2026-10-16 14:54:37'),(16,'Bimpong Oliver Baidoo','oliverbaidoo7@gmail.com','0594012728',NULL,'TCH015',NULL,'2026-10-16 14:59:08','2026-10-16 14:59:08'),(17,'Samuel Agbawu','agbawusamuel475@gmail.com','0247940272',NULL,'TCH016',NULL,'2026-10-16 15:01:06','2026-10-16 15:01:06'),(18,'Diana Gyimah','dianagyimah198@gmail.com','0242624538',NULL,'TCH017',NULL,'2026-10-16 15:03:28','2026-10-16 15:30:33'),(19,'Rebecca Atia','rebeccaatia30@gmail.com','0247617371',NULL,'TCH018',NULL,'2026-10-16 15:07:10','2026-10-16 15:07:10'),(20,'THEOPHILUS ATTA-OWUSU','tattaowusu1@gmail.com','0559179945',NULL,'TCH019',NULL,'2026-10-16 15:09:08','2026-10-16 15:09:08'),(21,'MR. SOLOMON ARHIN','solomonpent1992@gmail.com','0593907688',NULL,'TCH020',NULL,'2026-10-16 15:09:11','2026-10-16 15:34:31'),(22,'MR. DAMPTEY-AKOM ADJEI','obrempongkwaku74@gmail.com','0207168132',NULL,'TCH021',NULL,'2026-10-16 15:12:35','2026-10-16 15:12:35'),(23,'AGYAPONG STEPHEN','afriyie989@gmail.com','0554980066',NULL,'TCH022',NULL,'2026-10-16 15:20:59','2026-10-16 15:20:59');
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
) ENGINE=InnoDB AUTO_INCREMENT=25 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `users`
--

LOCK TABLES `users` WRITE;
/*!40000 ALTER TABLE `users` DISABLE KEYS */;
INSERT INTO `users` VALUES (1,'Admin User','admin@example.com',NULL,NULL,NULL,'$2y$12$IVS5i5FW205/PKk1X3ManOCjXTX.2ChMFtM2jWaL/dN/H.ppTpcOK','admin',NULL,0,NULL,NULL,NULL,'2026-08-16 04:21:02','2026-10-16 12:02:24'),(2,'Kwame Nkrumah','knkrumah@example.com',NULL,NULL,NULL,'$2y$12$7pF/yZqoT0yUo4R574hKNOY6JXmHX4VrxVj/IoyFEfbazeX1bbSxW','admin',NULL,1,NULL,NULL,NULL,'2026-08-16 04:21:05','2026-08-16 04:21:05'),(3,'Ama Ata Aidoo','aaidoo@example.com',NULL,NULL,NULL,'$2y$12$VUpzyMY9qFX.1H.WlsBQluIOjDaH6A0pbrLdMskBq7JkeoyRSBH0S','admin',NULL,1,NULL,NULL,NULL,'2026-08-16 04:21:05','2026-08-16 04:21:05'),(5,'Test User','test@example.com',NULL,NULL,'2026-08-16 04:21:06','$2y$12$i6UqbZuvsrgSXUJu6iyoCOXijcb0DzbcQBwP8v/EfuKlBUOqiL8Ni','admin',NULL,1,NULL,NULL,'4iURG5q5qZ','2026-08-16 04:21:06','2026-08-16 04:21:06'),(6,'Ama Owusu','aowusu@school.example.com',NULL,NULL,NULL,'$2y$12$zmtpWQnamq5WQ9doKKgm0.8vYrT/vggbSQr7crp72k6WKJ50ikjdm','admin',NULL,0,NULL,1,NULL,'2026-08-16 04:35:36','2026-08-16 11:03:42'),(12,'Demo Admin','devoduro@gmail.com',NULL,NULL,NULL,'$2y$12$.LMAHHu.XSIAJtj60KXnoOQ2lTuDRvP0IT2XCjO02Bpbd.pIgQdMq','admin',NULL,0,NULL,NULL,NULL,'2026-10-16 14:46:30','2026-10-16 14:46:30'),(13,'Demo Bursar','accounts@demo.school',NULL,NULL,NULL,'$2y$12$4voYeDS2243pReA1hvRSvOMQR2LIPYxTAkSZfQa7QdiivTnINMzG6','admin',NULL,0,NULL,NULL,NULL,'2026-10-16 14:46:31','2026-10-16 14:46:31'),(14,'MAXWELL ASANTE','jsscwelson@gmail.com',NULL,NULL,NULL,'$2y$12$EZIgx7oUqvKsd4/VynzEAOqo/jRQ6xgo9971qR2LQ.DCzPKcQPixS','admin',NULL,0,NULL,14,'ZHtj6GQik8PYJV4jtJviPTHUQeIyAGeTwSFbn4fp22cR4VSKiCCK0lzgZQCM','2026-10-16 14:52:24','2026-10-16 15:00:13'),(15,'Amoah Agyemang','kojoamoah943@gmail.com',NULL,NULL,NULL,'$2y$12$joiNp3cA/yD/LlurwKybkOEi85HhwzLobhdxvN.JMXfaZIhpOKYQi','admin',NULL,0,NULL,15,NULL,'2026-10-16 14:55:12','2026-10-16 15:10:45'),(16,'Bimpong Oliver Baidoo','oliverbaidoo7@gmail.com',NULL,NULL,NULL,'$2y$12$.ZkDTuAs2DlISzNVaNvP6eDdvOrRO2zp77ZE3e/7HEencAUHRyVRG','admin',NULL,0,NULL,16,'Bqs6UHwbDGWRj3LYZOB95rL4hXigAcUtqDApFef7rDcRtn3McbKRbfW0riLw','2026-10-16 14:59:16','2026-10-16 15:03:43'),(17,'Samuel Agbawu','agbawusamuel475@gmail.com',NULL,NULL,NULL,'$2y$12$yVF9VbUGDw1AOCU6Kt1VSe.8YhRSp6aRLbv1gR458b0FTUiPOy1UW','admin',NULL,0,NULL,17,NULL,'2026-10-16 15:01:14','2026-10-16 15:36:43'),(18,'Rebecca Atia','rebeccaatia30@gmail.com',NULL,NULL,NULL,'$2y$12$rgDO2RuwPZUublhSb0Odx.WNIKSl680UomRxBJKROx81OEGSkHbkq','admin',NULL,1,NULL,19,NULL,'2026-10-16 15:07:21','2026-10-16 15:16:05'),(19,'THEOPHILUS ATTA-OWUSU','tattaowusu1@gmail.com','0559179945',NULL,NULL,'$2y$12$J6m1gPhy/ft3VLhhchBho.UkgGiGk6ZzrMVk4kxQcMXdexopYNM56','admin',NULL,0,NULL,20,'l8WEe3xpS2Nen7bS7oWbRbiCYwvsMVJUNwzbAVWh2Og3XD1k411mGimuCSPF','2026-10-16 15:09:09','2026-10-26 20:10:22'),(20,'MR. SOLOMON ARHIN','somonpent1992@gmail.com',NULL,NULL,NULL,'$2y$12$LsAGVhdYifkCwBFaQZZy9OmogbbCy8nqoWVfjb/b8gc2iIrasSNJq','admin',NULL,0,NULL,21,NULL,'2026-10-16 15:09:12','2026-10-16 15:34:20'),(21,'MR. DAMPTEY-AKOM ADJEI','obrempongkwaku74@gmail.com',NULL,NULL,NULL,'$2y$12$8T4tgVOAtHD2Ty.IgXo70uLsG9xawsc5MLtIOu78vD3GLjwsL21Fm','admin',NULL,0,NULL,22,'UKN8okcmWWyseyYTmC39N6me3R51CpSs5g3r3qF76tnzSTZ7FBVHaryN08hN','2026-10-16 15:12:35','2026-10-16 15:15:34'),(22,'Diana Gyimah','dianagyimah@gmail.com',NULL,NULL,NULL,'$2y$12$RY2vFT6hcpuNOn4a00B9dOLgmdUNGH/cRi.DDZCn2Zf72bHkyo30O','admin',NULL,0,NULL,18,NULL,'2026-10-16 15:14:30','2026-10-16 15:34:24'),(23,'AGYAPONG STEPHEN','afriyie989@gmail.com',NULL,NULL,NULL,'$2y$12$4l.unyfDzp9e/xhMc7Tc4.sciKAGppGLNBH3QPKqxDYr2V9wHow3y','admin',NULL,1,NULL,23,NULL,'2026-10-16 15:21:00','2026-10-16 15:25:11');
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

-- Dump completed on 2026-10-27 23:44:10
