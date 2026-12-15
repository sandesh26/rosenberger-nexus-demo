-- MySQL dump 10.13  Distrib 8.0.46, for macos26.6 (arm64)
--
-- Host: localhost    Database: RosenbergerNexus
-- ------------------------------------------------------
-- Server version	8.0.46

/*!40101 SET @OLD_CHARACTER_SET_CLIENT=@@CHARACTER_SET_CLIENT */;
/*!40101 SET @OLD_CHARACTER_SET_RESULTS=@@CHARACTER_SET_RESULTS */;
/*!40101 SET @OLD_COLLATION_CONNECTION=@@COLLATION_CONNECTION */;
/*!50503 SET NAMES utf8mb4 */;
/*!40103 SET @OLD_TIME_ZONE=@@TIME_ZONE */;
/*!40103 SET TIME_ZONE='+00:00' */;
/*!40014 SET @OLD_UNIQUE_CHECKS=@@UNIQUE_CHECKS, UNIQUE_CHECKS=0 */;
/*!40014 SET @OLD_FOREIGN_KEY_CHECKS=@@FOREIGN_KEY_CHECKS, FOREIGN_KEY_CHECKS=0 */;
/*!40101 SET @OLD_SQL_MODE=@@SQL_MODE, SQL_MODE='NO_AUTO_VALUE_ON_ZERO' */;
/*!40111 SET @OLD_SQL_NOTES=@@SQL_NOTES, SQL_NOTES=0 */;

--
-- Table structure for table `iso_standards`
--

DROP TABLE IF EXISTS `iso_standards`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `iso_standards` (
  `id` int NOT NULL AUTO_INCREMENT,
  `code` varchar(191) COLLATE utf8mb4_unicode_ci NOT NULL,
  `name` varchar(191) COLLATE utf8mb4_unicode_ci NOT NULL,
  `description` text COLLATE utf8mb4_unicode_ci,
  `version` varchar(191) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `isActive` tinyint(1) NOT NULL DEFAULT '1',
  `createdAt` datetime(3) NOT NULL DEFAULT CURRENT_TIMESTAMP(3),
  `updatedAt` datetime(3) NOT NULL,
  `auditeeId` int DEFAULT NULL,
  `hodId` int DEFAULT NULL,
  `locationId` int DEFAULT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `iso_standards_code_key` (`code`),
  KEY `iso_standards_locationId_idx` (`locationId`),
  KEY `iso_standards_hodId_idx` (`hodId`),
  KEY `iso_standards_auditeeId_idx` (`auditeeId`),
  CONSTRAINT `iso_standards_auditeeId_fkey` FOREIGN KEY (`auditeeId`) REFERENCES `User` (`id`) ON DELETE SET NULL ON UPDATE CASCADE,
  CONSTRAINT `iso_standards_hodId_fkey` FOREIGN KEY (`hodId`) REFERENCES `User` (`id`) ON DELETE SET NULL ON UPDATE CASCADE,
  CONSTRAINT `iso_standards_locationId_fkey` FOREIGN KEY (`locationId`) REFERENCES `Location` (`id`) ON DELETE SET NULL ON UPDATE CASCADE
) ENGINE=InnoDB AUTO_INCREMENT=8 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `iso_standards`
--

LOCK TABLES `iso_standards` WRITE;
/*!40000 ALTER TABLE `iso_standards` DISABLE KEYS */;
INSERT INTO `iso_standards` VALUES (1,'ISO 9001','ISO 9001',NULL,NULL,1,'2026-10-26 13:34:13.746','2026-10-29 20:07:54.819',1,1,1),(2,'IATF 16949','IATF 16949',NULL,NULL,1,'2026-10-26 13:34:53.471','2026-10-26 17:01:49.021',NULL,NULL,NULL),(3,'ISO 45001','ISO 45001',NULL,NULL,1,'2026-10-26 13:35:11.060','2026-10-26 17:01:44.675',NULL,NULL,NULL),(4,'ISO 14001','ISO 14001',NULL,NULL,1,'2026-10-26 13:35:23.957','2026-10-26 17:01:38.719',NULL,NULL,NULL),(7,'General','General','General & Cross-Functional Audit Checkpoints',NULL,1,'2026-10-29 19:43:38.718','2026-10-29 19:43:38.718',NULL,NULL,NULL);
/*!40000 ALTER TABLE `iso_standards` ENABLE KEYS */;
UNLOCK TABLES;
/*!40103 SET TIME_ZONE=@OLD_TIME_ZONE */;

/*!40101 SET SQL_MODE=@OLD_SQL_MODE */;
/*!40014 SET FOREIGN_KEY_CHECKS=@OLD_FOREIGN_KEY_CHECKS */;
/*!40014 SET UNIQUE_CHECKS=@OLD_UNIQUE_CHECKS */;
/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
/*!40111 SET SQL_NOTES=@OLD_SQL_NOTES */;

-- Dump completed on 2026-12-15 18:21:19
