-- MySQL dump 10.13  Distrib 8.4.13, for Win64 (x86_64)
--
-- Host: 127.0.0.1    Database: world
-- ------------------------------------------------------
-- Server version	8.4.13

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
-- Table structure for table `battle_pay_group`
--

DROP TABLE IF EXISTS `battle_pay_group`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `battle_pay_group` (
  `id` int unsigned NOT NULL,
  `idx` int unsigned NOT NULL DEFAULT '0',
  `name` varchar(16) NOT NULL,
  `icon` int unsigned NOT NULL DEFAULT '0',
  `type` tinyint unsigned NOT NULL DEFAULT '0' COMMENT '0 = grid, 1 = single',
  PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci COMMENT='Battle Pay groups';
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `battle_pay_group`
--

LOCK TABLES `battle_pay_group` WRITE;
/*!40000 ALTER TABLE `battle_pay_group` DISABLE KEYS */;
INSERT INTO `battle_pay_group` VALUES (1,1,'Featured',939376,1),(2,2,'Mounts',939379,0),(3,3,'Bags',940857,0);
/*!40000 ALTER TABLE `battle_pay_group` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `battle_pay_product`
--

DROP TABLE IF EXISTS `battle_pay_product`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `battle_pay_product` (
  `id` int unsigned NOT NULL,
  `title` varchar(55) NOT NULL,
  `description` varchar(500) NOT NULL,
  `icon` int unsigned NOT NULL DEFAULT '0',
  `price` int unsigned NOT NULL DEFAULT '0' COMMENT 'Price in points (multiplied by 10000 internally)',
  `discount` int unsigned NOT NULL DEFAULT '0' COMMENT 'Discount percent, 0..99',
  `displayId` int unsigned NOT NULL DEFAULT '0',
  `type` tinyint unsigned NOT NULL DEFAULT '0' COMMENT '0 = item, 2 = service',
  `choiceType` tinyint unsigned NOT NULL DEFAULT '0',
  `flags` int unsigned NOT NULL DEFAULT '0',
  `flagsInfo` int unsigned NOT NULL DEFAULT '0',
  PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci COMMENT='Battle Pay products';
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `battle_pay_product`
--

LOCK TABLES `battle_pay_product` WRITE;
/*!40000 ALTER TABLE `battle_pay_product` DISABLE KEYS */;
INSERT INTO `battle_pay_product` VALUES (1,'Reins of the Winterspring Frostsaber','Grants the Winterspring Frostsaber mount.',132188,5,0,0,0,1,47,0),(2,'Reins of the Black War Tiger','Grants the Black War Tiger mount.',132132,5,0,0,0,1,47,0),(3,'Gigantique Bag','A 36 slot bag.',133629,3,0,0,0,1,47,0),(4,'Papa\'s New Bag','A 36 slot bag.',133633,4,0,0,0,1,47,0),(5,'Portable Hole','A 36 slot enchanting bag.',133655,4,0,0,0,1,47,0);
/*!40000 ALTER TABLE `battle_pay_product` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `battle_pay_product_items`
--

DROP TABLE IF EXISTS `battle_pay_product_items`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `battle_pay_product_items` (
  `id` int unsigned NOT NULL AUTO_INCREMENT,
  `itemId` int unsigned NOT NULL DEFAULT '0',
  `count` int unsigned NOT NULL DEFAULT '1',
  `productId` int unsigned NOT NULL,
  PRIMARY KEY (`id`),
  KEY `idx_product` (`productId`)
) ENGINE=InnoDB AUTO_INCREMENT=6 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci COMMENT='Battle Pay product delivered items';
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `battle_pay_product_items`
--

LOCK TABLES `battle_pay_product_items` WRITE;
/*!40000 ALTER TABLE `battle_pay_product_items` DISABLE KEYS */;
INSERT INTO `battle_pay_product_items` VALUES (1,13086,1,1),(2,18242,1,2),(3,38082,1,3),(4,50317,1,4),(5,51809,1,5);
/*!40000 ALTER TABLE `battle_pay_product_items` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `battle_pay_entry`
--

DROP TABLE IF EXISTS `battle_pay_entry`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `battle_pay_entry` (
  `id` int unsigned NOT NULL,
  `productId` int unsigned NOT NULL,
  `groupId` int unsigned NOT NULL,
  `idx` int NOT NULL DEFAULT '0',
  `title` varchar(255) NOT NULL,
  `description` text NOT NULL,
  `icon` int unsigned NOT NULL DEFAULT '0',
  `displayId` int unsigned NOT NULL DEFAULT '0',
  `banner` tinyint unsigned NOT NULL DEFAULT '0' COMMENT '0 = featured, 1 = discount, 2 = new, 3 = custom',
  `flags` int unsigned NOT NULL DEFAULT '0',
  PRIMARY KEY (`id`),
  KEY `idx_product` (`productId`),
  KEY `idx_group` (`groupId`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci COMMENT='Battle Pay shop entries';
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `battle_pay_entry`
--

LOCK TABLES `battle_pay_entry` WRITE;
/*!40000 ALTER TABLE `battle_pay_entry` DISABLE KEYS */;
INSERT INTO `battle_pay_entry` VALUES (1,1,1,0,'|cffa335eeReins of the Winterspring Frostsaber|r','Grants the Winterspring Frostsaber mount.',132188,0,2,0),(2,2,2,0,'|cffa335eeReins of the Black War Tiger|r','Grants the Black War Tiger mount.',132132,0,2,0),(3,3,3,0,'|cffa335eeGigantique Bag|r','A 36 slot bag.',133629,0,2,0),(4,4,3,0,'|cffa335eePapa\'s New Bag|r','A 36 slot bag.',133633,0,2,0),(5,5,3,0,'|cff0070ddPortable Hole|r','A 36 slot enchanting bag.',133655,0,2,0);
/*!40000 ALTER TABLE `battle_pay_entry` ENABLE KEYS */;
UNLOCK TABLES;
/*!40103 SET TIME_ZONE=@OLD_TIME_ZONE */;

/*!40101 SET SQL_MODE=@OLD_SQL_MODE */;
/*!40014 SET FOREIGN_KEY_CHECKS=@OLD_FOREIGN_KEY_CHECKS */;
/*!40014 SET UNIQUE_CHECKS=@OLD_UNIQUE_CHECKS */;
/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
/*!40111 SET SQL_NOTES=@OLD_SQL_NOTES */;

-- Dump completed on 2026-12-29 17:27:33
