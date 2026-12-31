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
  `name` varchar(32) NOT NULL,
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
INSERT INTO `battle_pay_group` VALUES (1,1,'Featured',939376,1);
INSERT INTO `battle_pay_group` VALUES (2,2,'Mounts',939379,0);
INSERT INTO `battle_pay_group` VALUES (3,3,'Bags',940857,0);
INSERT INTO `battle_pay_group` VALUES (4,4,'Pets',939380,0);
INSERT INTO `battle_pay_group` VALUES (5,5,'Weapons',940868,0);
INSERT INTO `battle_pay_group` VALUES (6,6,'Armor',940856,0);
INSERT INTO `battle_pay_group` VALUES (7,7,'Reinforcements ',939378,0);
INSERT INTO `battle_pay_group` VALUES (8,8,'Toys',940867,0);
INSERT INTO `battle_pay_group` VALUES (9,9,'Gold',939377,0);
INSERT INTO `battle_pay_group` VALUES (10,10,'Tokens and Coins',940869,0);
INSERT INTO `battle_pay_group` VALUES (11,11,'Gaming Services',939382,0);
INSERT INTO `battle_pay_group` VALUES (12,12,'Family Heirlooms',940862,0);
/*!40000 ALTER TABLE `battle_pay_group` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `battle_pay_group_locale`
--

DROP TABLE IF EXISTS `battle_pay_group_locale`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `battle_pay_group_locale` (
  `ID` int unsigned NOT NULL,
  `Locale` varchar(4) NOT NULL,
  `Name` varchar(16) NOT NULL,
  PRIMARY KEY (`ID`,`Locale`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci COMMENT='Battle Pay group locale strings';
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `battle_pay_group_locale`
--

LOCK TABLES `battle_pay_group_locale` WRITE;
/*!40000 ALTER TABLE `battle_pay_group_locale` DISABLE KEYS */;
INSERT INTO `battle_pay_group_locale` VALUES (1,'zhCN','精选推荐');
INSERT INTO `battle_pay_group_locale` VALUES (2,'zhCN','坐骑');
INSERT INTO `battle_pay_group_locale` VALUES (3,'zhCN','背包');
INSERT INTO `battle_pay_group_locale` VALUES (4,'zhCN','宠物');
INSERT INTO `battle_pay_group_locale` VALUES (5,'zhCN','武器');
INSERT INTO `battle_pay_group_locale` VALUES (6,'zhCN','护甲');
INSERT INTO `battle_pay_group_locale` VALUES (7,'zhCN','强化补给');
INSERT INTO `battle_pay_group_locale` VALUES (8,'zhCN','玩具');
INSERT INTO `battle_pay_group_locale` VALUES (9,'zhCN','金币');
INSERT INTO `battle_pay_group_locale` VALUES (10,'zhCN','代币与货币');
INSERT INTO `battle_pay_group_locale` VALUES (11,'zhCN','游戏服务');
INSERT INTO `battle_pay_group_locale` VALUES (12,'zhCN','传家宝');
/*!40000 ALTER TABLE `battle_pay_group_locale` ENABLE KEYS */;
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
INSERT INTO `battle_pay_product` VALUES (1,'Shop: Pandaria Token (Value: 01)','Adds 1 virtual point for the Pandaria 5.4.8 shop',939375,2,0,0,0,1,47,0);
INSERT INTO `battle_pay_product` VALUES (2,'Shop: Pandaria Token (Value: 02)','Adds 2 virtual points for the Pandaria 5.4.8 shop',939375,3,0,0,0,1,47,0);
INSERT INTO `battle_pay_product` VALUES (3,'Shop: Pandaria Token (Value: 05)','Adds 5 virtual points for the Pandaria 5.4.8 shop',939375,7,0,0,0,1,47,0);
INSERT INTO `battle_pay_product` VALUES (4,'Shop: Pandaria Token (Value: 10)','Adds 10 virtual points for the Pandaria 5.4.8 shop',939375,13,0,0,0,1,47,0);
INSERT INTO `battle_pay_product` VALUES (7,'Shop: 1.000 gold','Grants you 1.000 gold.',133788,10,0,0,0,1,47,0);
INSERT INTO `battle_pay_product` VALUES (8,'Shop: 5.000 gold','Grants you 5.000 gold.',133789,40,0,0,0,1,47,0);
INSERT INTO `battle_pay_product` VALUES (9,'Shop: 10.000 gold','Grants you 10.000 gold.',133786,50,0,0,0,1,47,0);
INSERT INTO `battle_pay_product` VALUES (10,'Shop: 30.000 gold','Grants you 30.000 gold.',133787,90,0,0,0,1,47,0);
INSERT INTO `battle_pay_product` VALUES (11,'Shop: 80.000 gold','Grants you 80.000 gold.',133784,140,0,0,0,1,47,0);
INSERT INTO `battle_pay_product` VALUES (12,'Shop: 150.000 gold','Grants you 150.000 gold.',133785,200,0,0,0,1,47,0);
INSERT INTO `battle_pay_product` VALUES (13,'Shop: Foror\'s Crate of Endless Resist Gear Storage','36 Slot Bag\nThe bottom of the crate is leaking. Leaking tears...',132764,12,0,0,0,1,47,0);
INSERT INTO `battle_pay_product` VALUES (14,'Shop: Royal Satchel','28 Slot Bag',348521,9,0,0,0,1,47,0);
INSERT INTO `battle_pay_product` VALUES (15,'Shop: Lure Master Tackle Box','36 Slot Tackle Box',466035,8,0,0,0,1,47,0);
INSERT INTO `battle_pay_product` VALUES (16,'Shop: Otherworldly Bag','36 Slot Enchanting Bag',348521,8,0,0,0,1,47,0);
INSERT INTO `battle_pay_product` VALUES (17,'Shop: Luxurious Silk Gem Bag','36 Slot Gem Bag',133655,8,0,0,0,1,47,0);
INSERT INTO `battle_pay_product` VALUES (18,'Shop: Hyjal Expedition Bag','36 Slot Herb Bag',348520,8,0,0,0,1,47,0);
INSERT INTO `battle_pay_product` VALUES (19,'Shop: Elementium Toolbox','36 Slot Engineering Bag\nPossibly the finest toolbox ever made, embellished with gold inlay.',465841,8,0,0,0,1,47,0);
INSERT INTO `battle_pay_product` VALUES (20,'Shop: Royal Scribe\'s Satchel','36 Slot Inscription Bag',348526,8,0,0,0,1,47,0);
INSERT INTO `battle_pay_product` VALUES (21,'Shop: Triple-Reinforced Mining Bag','36 Slot Mining Bag',348519,8,0,0,0,1,47,0);
INSERT INTO `battle_pay_product` VALUES (22,'Shop: Magnificent Hide Pack','36 Slot Leatherworking Bag',133633,8,0,0,0,1,47,0);
INSERT INTO `battle_pay_product` VALUES (23,'Shop: Illusionary Bag','26 Slot Bag',348527,8,0,0,0,1,47,0);
INSERT INTO `battle_pay_product` VALUES (24,'Shop: Tattered Hexcloth Bag','24 Slot Bag\nMade of cloth patches from the depths of Zul\'Aman.',133645,7,0,0,0,1,47,0);
INSERT INTO `battle_pay_product` VALUES (25,'Shop: Glacial Bag','22 Slot Bag',133666,6,0,0,0,1,47,0);
INSERT INTO `battle_pay_product` VALUES (26,'Shop: Sun Touched Satchel','20 Slot Bag',133646,5,0,0,0,1,47,0);
INSERT INTO `battle_pay_product` VALUES (27,'Shop: Bottomless Bag','18 Slot Bag',133646,4,0,0,0,1,47,0);
INSERT INTO `battle_pay_product` VALUES (28,'Shop: Traveler\'s Backpack','16 Slot Bag',133633,3,0,0,0,1,47,0);
INSERT INTO `battle_pay_product` VALUES (29,'Shop: Journeyman\'s Backpack','14 Slot Bag',133629,2,0,0,0,1,47,0);
INSERT INTO `battle_pay_product` VALUES (30,'Shop: Large Knapsack','12 Slot Bag',133632,1,0,0,0,1,47,0);
INSERT INTO `battle_pay_product` VALUES (31,'Shop: White Stallion Bridle','Terrestrial mount',132261,1,0,2410,0,1,47,0);
INSERT INTO `battle_pay_product` VALUES (32,'Shop: Frost Ram','Terrestrial mount',132248,1,0,2787,0,1,47,0);
INSERT INTO `battle_pay_product` VALUES (33,'Shop: Black Ram','Terrestrial mount',132248,1,0,2784,0,1,47,0);
INSERT INTO `battle_pay_product` VALUES (34,'Shop: Horn of the Arctic Wolf','Terrestrial mount',132266,1,0,1166,0,1,47,0);
INSERT INTO `battle_pay_product` VALUES (35,'Shop: Horn of the Red Wolf','Terrestrial mount',132224,1,0,2326,0,1,47,0);
INSERT INTO `battle_pay_product` VALUES (36,'Shop: Teal Kodo','Terrestrial mount',132244,1,0,12242,0,1,47,0);
INSERT INTO `battle_pay_product` VALUES (37,'Shop: Green Kodo','Terrestrial mount',132244,1,0,12245,0,1,47,0);
INSERT INTO `battle_pay_product` VALUES (38,'Shop: Icy Blue Mechanostrider Mod A','Terrestrial mount',132247,1,0,10666,0,1,47,0);
INSERT INTO `battle_pay_product` VALUES (39,'Shop: White Mechanostrider Mod B','Terrestrial mount',132247,1,0,9474,0,1,47,0);
INSERT INTO `battle_pay_product` VALUES (40,'Shop: Reins of the Ancient Frostsaber','Terrestrial mount',132267,1,0,9695,0,1,47,0);
INSERT INTO `battle_pay_product` VALUES (41,'Shop: Reins of the Nightsaber','Terrestrial mount',132267,1,0,9991,0,1,47,0);
INSERT INTO `battle_pay_product` VALUES (42,'Shop: Whistle of the Ivory Raptor','Terrestrial mount',132253,1,0,6471,0,1,47,0);
INSERT INTO `battle_pay_product` VALUES (43,'Shop: Whistle of the Mottled Red Raptor','Terrestrial mount',132253,1,0,6469,0,1,47,0);
INSERT INTO `battle_pay_product` VALUES (44,'Shop: Reins of the Rusted Proto-Drake','Flying mount',294032,20,0,28954,0,1,47,0);
INSERT INTO `battle_pay_product` VALUES (45,'Shop: Reins of the Ironbound Proto-Drake','Flying mount',294032,20,0,28953,0,1,47,0);
INSERT INTO `battle_pay_product` VALUES (46,'Shop: Reins of the Bloodbathed Frostbrood Vanq','Flying mount',303868,20,0,31156,0,1,47,0);
INSERT INTO `battle_pay_product` VALUES (47,'Shop: Reins of the Blue Drake','Flying mount',236231,20,0,25832,0,1,47,0);
INSERT INTO `battle_pay_product` VALUES (48,'Shop: Reins of the Icebound Frostbrood Vanquis','Flying mount',303868,20,0,31154,0,1,47,0);
INSERT INTO `battle_pay_product` VALUES (49,'Shop: Reins of the Volcanic Stone Drake','Flying mount',461142,20,0,35551,0,1,47,0);
INSERT INTO `battle_pay_product` VALUES (50,'Shop: Reins of the Drake of the East Wind','Flying mount',461146,20,0,35757,0,1,47,0);
INSERT INTO `battle_pay_product` VALUES (51,'Shop: Reins of the Drake of the North Wind','Flying mount',461144,20,0,35553,0,1,47,0);
INSERT INTO `battle_pay_product` VALUES (52,'Shop: Reins of the Phosphorescent Stone Drake','Flying mount',461141,20,0,35740,0,1,47,0);
INSERT INTO `battle_pay_product` VALUES (53,'Shop: Reins of the Vitreous Stone Drake','Flying mount',461139,20,0,35751,0,1,47,0);
INSERT INTO `battle_pay_product` VALUES (54,'Shop: Reins of the Twilight Harbinger','Flying mount',236234,20,0,39562,0,1,47,0);
INSERT INTO `battle_pay_product` VALUES (55,'Shop: Swift White Hawkstrider','Terrestrial mount',132237,18,0,19483,0,1,47,0);
INSERT INTO `battle_pay_product` VALUES (56,'Shop: Reins of the Raven Lord','Terrestrial mount',132372,18,0,21473,0,1,47,0);
INSERT INTO `battle_pay_product` VALUES (57,'Shop: Reins of the Plagued Proto-Drake','Flying mount',236233,17,0,28042,0,1,47,0);
INSERT INTO `battle_pay_product` VALUES (58,'Shop: Reins of the Blue Proto-Drake','Flying mount',236233,17,0,26717,0,1,47,0);
INSERT INTO `battle_pay_product` VALUES (59,'Shop: Reins of the Black Proto-Drake','Flying mount',236233,17,0,50357,0,1,47,0);
INSERT INTO `battle_pay_product` VALUES (60,'Shop: Reins of the Red Proto-Drake','Flying mount',236233,17,0,28044,0,1,47,0);
INSERT INTO `battle_pay_product` VALUES (61,'Shop: Corrupted Egg of Millagazor','Flying mount',134336,17,0,38046,0,1,47,0);
INSERT INTO `battle_pay_product` VALUES (62,'Shop: Swift Zulian Panther','Terrestrial mount',132225,15,0,37799,0,1,47,0);
INSERT INTO `battle_pay_product` VALUES (63,'Shop: Fossilized Raptor','Terrestrial mount',456563,15,0,34410,0,1,47,0);
INSERT INTO `battle_pay_product` VALUES (64,'Shop: Armored Razzashi Raptor','Terrestrial mount',132253,15,0,14341,0,1,47,0);
INSERT INTO `battle_pay_product` VALUES (65,'Shop: Reins of the Azure Netherwing Drake','Flying mount',132250,9,0,21521,0,1,47,0);
INSERT INTO `battle_pay_product` VALUES (66,'Shop: Reins of the Cobalt Netherwing Drake','Flying mount',132250,9,0,21525,0,1,47,0);
INSERT INTO `battle_pay_product` VALUES (67,'Shop: Reins of the Purple Netherwing Drake','Flying mount',132250,9,0,21523,0,1,47,0);
INSERT INTO `battle_pay_product` VALUES (68,'Shop: Reins of the Onyx Netherwing Drake','Flying mount',132250,9,0,21520,0,1,47,0);
INSERT INTO `battle_pay_product` VALUES (69,'Shop: Reins of the Veridian Netherwing Drake','Flying mount',132250,9,0,21522,0,1,47,0);
INSERT INTO `battle_pay_product` VALUES (70,'Shop: Reins of the Violet Netherwing Drake','Flying mount',132250,9,0,21524,0,1,47,0);
INSERT INTO `battle_pay_product` VALUES (71,'Shop: Deathcharger\'s Reins','Terrestrial mount',132264,7,0,10718,0,1,47,0);
INSERT INTO `battle_pay_product` VALUES (72,'Shop: Reins of the Dark War Talbuk','Terrestrial mount',134060,7,0,19303,0,1,47,0);
INSERT INTO `battle_pay_product` VALUES (73,'Shop: Reins of the Dark Riding Talbuk','Terrestrial mount',134060,7,0,21074,0,1,47,0);
INSERT INTO `battle_pay_product` VALUES (74,'Shop: Amani Battle Bear','Terrestrial mount',132117,7,0,38261,0,1,47,0);
INSERT INTO `battle_pay_product` VALUES (75,'Shop: Reins of the Bronze Drake','Flying mount',236232,5,0,25833,0,1,47,0);
INSERT INTO `battle_pay_product` VALUES (76,'Shop: Reins of the Time-Lost Proto-Drake','Flying mount',236233,5,0,26720,0,1,47,0);
INSERT INTO `battle_pay_product` VALUES (77,'Shop: Reins of the Green Proto-Drake','Flying mount',236233,5,0,26722,0,1,47,0);
INSERT INTO `battle_pay_product` VALUES (78,'Shop: Vial of the Sands','Flying mount',236886,5,0,35750,0,1,47,0);
INSERT INTO `battle_pay_product` VALUES (79,'Shop: Mekgineer\'s Chopper','Terrestrial mount',134248,4,0,25870,0,1,47,0);
INSERT INTO `battle_pay_product` VALUES (80,'Shop: Mechano-Hog','Terrestrial mount',134240,4,0,25871,0,1,47,0);
INSERT INTO `battle_pay_product` VALUES (81,'Shop: Reins of the White Polar Bear','Terrestrial mount',236245,4,0,28428,0,1,47,0);
INSERT INTO `battle_pay_product` VALUES (82,'Shop: Whistle of the Venomhide Ravasaur','Terrestrial mount',132253,4,0,29102,0,1,47,0);
INSERT INTO `battle_pay_product` VALUES (83,'Promotion','Feature to «promote» your character.',614740,235,5,0,2,1,975,0);
INSERT INTO `battle_pay_product` VALUES (84,'Shop: Palomino Bridle','Terrestrial mount',132261,1,0,2408,0,1,47,0);
INSERT INTO `battle_pay_product` VALUES (85,'Shop: Enchanted Fey Dragon','Flying mount',841541,30,0,48714,0,1,47,0);
INSERT INTO `battle_pay_product` VALUES (86,'Shop: Imperial Quilen','Flying mount',644374,55,0,43254,0,1,47,0);
INSERT INTO `battle_pay_product` VALUES (87,'Shop: Swift Windsteed','Flying mount',773250,55,0,46729,0,1,47,0);
INSERT INTO `battle_pay_product` VALUES (88,'Shop: Swift Razzashi Raptor','Terrestrial mount',132253,27,0,15289,0,1,47,0);
INSERT INTO `battle_pay_product` VALUES (89,'Shop: Wooly White Rhino','Terrestrial mount',236194,27,0,31721,0,1,47,0);
INSERT INTO `battle_pay_product` VALUES (90,'Shop: X-53 Touring Rocket','Flying mount',370664,30,0,31992,0,1,47,0);
INSERT INTO `battle_pay_product` VALUES (91,'Shop: Profession Boost','Gives you the ability to level up any of your professions to 600.',464483,10,0,0,0,1,47,0);
INSERT INTO `battle_pay_product` VALUES (92,'Shop: Minor Profession Boost','Gives you the opportunity to level up any of your professions to the maximum available (75, 150, 225, 300, 375, 450, 525 or 600 points).',464483,2,0,0,0,1,47,0);
INSERT INTO `battle_pay_product` VALUES (93,'Shop: Level up to 90','Instantly raises the character\'s level to level 90.',614740,100,5,0,0,1,47,0);
INSERT INTO `battle_pay_product` VALUES (94,'Shop: Rename','Allows you to change the character\'s name.',136235,40,50,0,0,1,47,0);
INSERT INTO `battle_pay_product` VALUES (95,'Shop: Change faction','Allows you to change the character\'s faction.',939373,90,50,0,0,1,47,0);
INSERT INTO `battle_pay_product` VALUES (96,'Shop: Change race','Allows you to change the character\'s race.',939374,50,50,0,0,1,47,0);
INSERT INTO `battle_pay_product` VALUES (97,'Shop: Customize','Allows you to change the character\'s appearance.',136235,45,55,0,0,1,47,0);
INSERT INTO `battle_pay_product` VALUES (98,'Shop: 1000 Honor Points','Grants you 1000 Honor points',135884,2,0,0,0,1,47,0);
INSERT INTO `battle_pay_product` VALUES (99,'Shop: 1000 Justice Points','Grants you 1000 Justice points',463446,2,0,0,0,1,47,0);
INSERT INTO `battle_pay_product` VALUES (100,'Shop: 1000 Valor Points','Grants you 1000 Valor points',463447,2,0,0,0,1,47,0);
INSERT INTO `battle_pay_product` VALUES (101,'Shop: 1000 Conquest Points','Grants you 1000 Conquest points',135884,2,0,0,0,1,47,0);
INSERT INTO `battle_pay_product` VALUES (102,'Shop: Elixir of Ancient Knowledge','A faint whispering can be heard from the bottle.',236884,2,50,0,0,1,47,0);
INSERT INTO `battle_pay_product` VALUES (103,'Shop: Dread Hatchling','Promo Pet',952507,20,0,53719,0,1,47,0);
INSERT INTO `battle_pay_product` VALUES (104,'Shop: Treasure Goblin\'s Pack','Promo Pet',370211,20,0,51994,0,1,47,0);
INSERT INTO `battle_pay_product` VALUES (105,'Shop: Banana Charm','Promo Pet',133980,20,0,21362,0,1,47,0);
INSERT INTO `battle_pay_product` VALUES (106,'Shop: White Murloc Egg','Promo Pet',132834,20,0,15398,0,1,47,0);
INSERT INTO `battle_pay_product` VALUES (107,'Shop: Fortune Coin','Promo Pet',133858,20,0,21328,0,1,47,0);
INSERT INTO `battle_pay_product` VALUES (108,'Shop: Mini Thor','Promo Pet',387415,20,0,32670,0,1,47,0);
INSERT INTO `battle_pay_product` VALUES (109,'Shop: Dragon Kite','Promo Pet',133838,20,0,22966,0,1,47,0);
INSERT INTO `battle_pay_product` VALUES (110,'Shop: Orange Murloc Egg','Promo Pet',132834,20,0,15395,0,1,47,0);
INSERT INTO `battle_pay_product` VALUES (111,'Shop: Baneling','Promo Pet',656595,20,0,45527,0,1,47,0);
INSERT INTO `battle_pay_product` VALUES (112,'Shop: Pink Murloc Egg','Promo Pet',294479,20,0,15984,0,1,47,0);
INSERT INTO `battle_pay_product` VALUES (113,'Shop: Wind Rider Cub','Promo Pet',328270,20,0,30413,0,1,47,0);
INSERT INTO `battle_pay_product` VALUES (114,'Shop: Hippogryph Hatchling','Promo Pet',656241,20,0,16943,0,1,47,0);
INSERT INTO `battle_pay_product` VALUES (115,'Shop: Cenarion Hatchling','Promo Pet',656241,20,0,16943,0,1,47,0);
INSERT INTO `battle_pay_product` VALUES (116,'Shop: Guardian Cub','Promo Pet',519402,20,0,38359,0,1,47,0);
INSERT INTO `battle_pay_product` VALUES (117,'Shop: Nightsaber Cub','Promo Pet',132242,20,0,37846,0,1,47,0);
INSERT INTO `battle_pay_product` VALUES (118,'Shop: Panda Collar','Promo Pet',132494,20,0,10990,0,1,47,0);
INSERT INTO `battle_pay_product` VALUES (119,'Shop: Onyxian Whelpling','Promo Pet',134154,20,0,30356,0,1,47,0);
INSERT INTO `battle_pay_product` VALUES (120,'Shop: Gold Medallion','Promo Pet',133278,20,0,24393,0,1,47,0);
INSERT INTO `battle_pay_product` VALUES (121,'Shop: Competitor\'s Souvenir','Promo Pet',133443,20,0,24620,0,1,47,0);
INSERT INTO `battle_pay_product` VALUES (122,'Shop: Soul of the Aspects','Promo Pet',574806,20,0,40019,0,1,47,0);
INSERT INTO `battle_pay_product` VALUES (123,'Shop: Zergling Leash','Promo Pet',136217,20,0,10993,0,1,47,0);
INSERT INTO `battle_pay_product` VALUES (124,'Shop: Golden Pig Coin','Promo Pet',133784,20,0,21304,0,1,47,0);
INSERT INTO `battle_pay_product` VALUES (125,'Shop: Tuskarr Kite','Promo Pet',318523,20,0,30157,0,1,47,0);
INSERT INTO `battle_pay_product` VALUES (126,'Shop: Lil\' Phylactery','Promo Pet',134514,20,0,30507,0,1,47,0);
INSERT INTO `battle_pay_product` VALUES (127,'Shop: Lucky Quilen Cub','Promo Pet',656128,20,0,43255,0,1,47,0);
INSERT INTO `battle_pay_product` VALUES (128,'Shop: Diablo Stone','Promo Pet',132787,20,0,10992,0,1,47,0);
INSERT INTO `battle_pay_product` VALUES (129,'Shop: Tyrael\'s Hilt','Promo Pet',135277,20,0,25900,0,1,47,0);
INSERT INTO `battle_pay_product` VALUES (130,'Shop: Unhatched Mr. Chilly','Promo Pet',327502,20,0,26452,0,1,47,0);
INSERT INTO `battle_pay_product` VALUES (131,'Shop: Frosty\'s Collar','Promo Pet',237441,20,0,28456,0,1,47,0);
INSERT INTO `battle_pay_product` VALUES (132,'Shop: Murky\'s Little Soulstone','Promo Pet',237200,20,0,38803,0,1,47,0);
INSERT INTO `battle_pay_product` VALUES (133,'Shop: Murkalot\'s Flail','Promo Pet',615479,20,0,51990,0,1,47,0);
INSERT INTO `battle_pay_product` VALUES (134,'Shop: Pandaren Monk','Promo Pet',328269,20,0,30414,0,1,47,0);
INSERT INTO `battle_pay_product` VALUES (135,'Shop: Gusting Grimoire','Promo Pet',355498,20,0,47348,0,1,47,0);
INSERT INTO `battle_pay_product` VALUES (136,'Shop: Heavy Murloc Egg','Promo Pet',132834,20,0,29348,0,1,47,0);
INSERT INTO `battle_pay_product` VALUES (137,'Shop: Spectral Tiger Cub','Promo Pet',298591,20,0,30409,0,1,47,0);
INSERT INTO `battle_pay_product` VALUES (138,'Shop: Lil\' Ragnaros','Promo Pet',254652,20,0,37541,0,1,47,0);
INSERT INTO `battle_pay_product` VALUES (139,'Shop: Lil\' XT','Promo Pet',254104,20,0,32031,0,1,47,0);
INSERT INTO `battle_pay_product` VALUES (140,'Shop: Smoldering Murloc Egg','Promo Pet',134430,20,0,36896,0,1,47,0);
INSERT INTO `battle_pay_product` VALUES (141,'Shop: Lil\' Deathwing','Promo Pet',441880,20,0,35338,0,1,47,0);
INSERT INTO `battle_pay_product` VALUES (142,'Shop: Fetish Shaman\'s Spear','Promo Pet',135128,20,0,39380,0,1,47,0);
INSERT INTO `battle_pay_product` VALUES (143,'Shop: Blossoming Ancient','Promo Pet',874857,20,0,48932,0,1,47,0);
INSERT INTO `battle_pay_product` VALUES (144,'Shop: Alterac Brandy','Promo Pet',132620,20,0,51988,0,1,47,0);
INSERT INTO `battle_pay_product` VALUES (145,'Shop: Core Hound Pup','Promo Pet',236191,20,0,30462,0,1,47,0);
INSERT INTO `battle_pay_product` VALUES (146,'Shop: Soul-Trader Beacon','Promo Pet',136039,20,0,25002,0,1,47,0);
INSERT INTO `battle_pay_product` VALUES (147,'Shop: Polar Bear Collar','Promo Pet',132498,20,0,16189,0,1,47,0);
INSERT INTO `battle_pay_product` VALUES (148,'Shop: Rocket Chicken','Promo Pet',133883,20,0,22903,0,1,47,0);
INSERT INTO `battle_pay_product` VALUES (149,'Shop: Silver Pig Coin','Promo Pet',133786,20,0,22938,0,1,47,0);
INSERT INTO `battle_pay_product` VALUES (150,'Shop: Purple Puffer','Promo Pet',133920,20,0,38777,0,1,47,0);
INSERT INTO `battle_pay_product` VALUES (151,'Shop: Emerald Hippogryph','Flying mount',929300,30,0,51993,0,1,47,0);
INSERT INTO `battle_pay_product` VALUES (152,'Shop: Heart of the Nightwing','Flying mount',399041,30,0,42498,0,1,47,0);
INSERT INTO `battle_pay_product` VALUES (153,'Shop: Hearthsteed','Flying mount',853211,30,0,48931,0,1,47,0);
INSERT INTO `battle_pay_product` VALUES (154,'Shop: Reins of the Dread Raven','Flying mount',952015,30,0,53774,0,1,47,0);
INSERT INTO `battle_pay_product` VALUES (155,'Shop: Tyrael\'s Charger','Flying mount',577318,30,0,39530,0,1,47,0);
INSERT INTO `battle_pay_product` VALUES (156,'Shop: Armored Bloodwing','Flying mount',804461,30,0,48020,0,1,47,0);
INSERT INTO `battle_pay_product` VALUES (157,'Shop: Heart of the Aspects','Flying mount',576138,30,0,40029,0,1,47,0);
INSERT INTO `battle_pay_product` VALUES (158,'Shop: Iron Skyreaver','Flying mount',943739,30,0,53038,0,1,47,0);
INSERT INTO `battle_pay_product` VALUES (159,'Shop: Winged Guardian','Flying mount',526356,30,0,38260,0,1,47,0);
INSERT INTO `battle_pay_product` VALUES (160,'Shop: Reins of the Swift Spectral Tiger','Terrestrial mount',298591,20,0,21974,0,1,47,0);
INSERT INTO `battle_pay_product` VALUES (161,'Shop: Warforged Nightmare','Flying mount',986419,30,0,55896,0,1,47,0);
INSERT INTO `battle_pay_product` VALUES (162,'Shop: Magic Rooster Egg','Terrestrial mount',132834,20,0,29344,0,1,47,0);
INSERT INTO `battle_pay_product` VALUES (163,'Shop: Swift Zhevra','Terrestrial mount',132226,20,0,24745,0,1,47,0);
INSERT INTO `battle_pay_product` VALUES (164,'Shop: Reins of the Dark Phoenix','Flying mount',464141,30,0,37145,0,1,47,0);
INSERT INTO `battle_pay_product` VALUES (165,'Shop: Grinning Reaver','Flying mount',986420,30,0,55907,0,1,47,0);
INSERT INTO `battle_pay_product` VALUES (166,'Shop: Stormcrow','Flying mount',897087,30,0,51323,0,1,47,0);
INSERT INTO `battle_pay_product` VALUES (167,'Shop: Celestial Steed','Flying mount',369225,30,0,31958,0,1,47,0);
INSERT INTO `battle_pay_product` VALUES (168,'Shop: Ancient Bloodmoon Cloak','Back',133757,12,2,0,0,1,47,0);
INSERT INTO `battle_pay_product` VALUES (169,'Shop: Inherited Cape of the Black Baron','Back',133772,12,2,0,0,1,47,0);
INSERT INTO `battle_pay_product` VALUES (170,'Shop: Ripped Sandstorm Cloak','Back',133758,12,2,0,0,1,47,0);
INSERT INTO `battle_pay_product` VALUES (171,'Shop: Worn Stoneskin Gargoyle Cape','Back',133771,12,2,0,0,1,47,0);
/*!40000 ALTER TABLE `battle_pay_product` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `battle_pay_product_locale`
--

DROP TABLE IF EXISTS `battle_pay_product_locale`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `battle_pay_product_locale` (
  `ID` int unsigned NOT NULL,
  `Locale` varchar(4) NOT NULL,
  `Title` varchar(55) NOT NULL,
  `Description` varchar(500) NOT NULL,
  PRIMARY KEY (`ID`,`Locale`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci COMMENT='Battle Pay product locale strings';
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `battle_pay_product_locale`
--

LOCK TABLES `battle_pay_product_locale` WRITE;
/*!40000 ALTER TABLE `battle_pay_product_locale` DISABLE KEYS */;
INSERT INTO `battle_pay_product_locale` VALUES (1,'zhCN','商城：熊猫人之谜代币（面值：01）','为熊猫人之谜 5.4.8 商城增加 1 点虚拟点数');
INSERT INTO `battle_pay_product_locale` VALUES (2,'zhCN','商城：熊猫人之谜代币（面值：02）','为熊猫人之谜 5.4.8 商城增加 2 点虚拟点数');
INSERT INTO `battle_pay_product_locale` VALUES (3,'zhCN','商城：熊猫人之谜代币（面值：05）','为熊猫人之谜 5.4.8 商城增加 5 点虚拟点数');
INSERT INTO `battle_pay_product_locale` VALUES (4,'zhCN','商城：熊猫人之谜代币（面值：10）','为熊猫人之谜 5.4.8 商城增加 10 点虚拟点数');
INSERT INTO `battle_pay_product_locale` VALUES (7,'zhCN','商城：1,000 金币','获得 1,000 金币。');
INSERT INTO `battle_pay_product_locale` VALUES (8,'zhCN','商城：5,000 金币','获得 5,000 金币。');
INSERT INTO `battle_pay_product_locale` VALUES (9,'zhCN','商城：10,000 金币','获得 10,000 金币。');
INSERT INTO `battle_pay_product_locale` VALUES (10,'zhCN','商城：30,000 金币','获得 30,000 金币。');
INSERT INTO `battle_pay_product_locale` VALUES (11,'zhCN','商城：80,000 金币','获得 80,000 金币。');
INSERT INTO `battle_pay_product_locale` VALUES (12,'zhCN','商城：150,000 金币','获得 150,000 金币。');
INSERT INTO `battle_pay_product_locale` VALUES (13,'zhCN','商城：弗洛尔的无限抗性装备储藏箱','36 格背包\n箱底正在漏水，漏出的竟是眼泪……');
INSERT INTO `battle_pay_product_locale` VALUES (14,'zhCN','商城：皇家背包','28 格背包');
INSERT INTO `battle_pay_product_locale` VALUES (15,'zhCN','商城：钓鱼大师的渔具箱','36 格渔具箱');
INSERT INTO `battle_pay_product_locale` VALUES (16,'zhCN','商城：异界背包','36 格附魔背包');
INSERT INTO `battle_pay_product_locale` VALUES (17,'zhCN','商城：华贵丝绸宝石袋','36 格宝石背包');
INSERT INTO `battle_pay_product_locale` VALUES (18,'zhCN','商城：海加尔远征背包','36 格草药背包');
INSERT INTO `battle_pay_product_locale` VALUES (19,'zhCN','商城：源质工具箱','36 格工程学背包\n可能是有史以来最精良的工具箱，镶嵌着黄金纹饰。');
INSERT INTO `battle_pay_product_locale` VALUES (20,'zhCN','商城：皇家抄写员挎包','36 格铭文背包');
INSERT INTO `battle_pay_product_locale` VALUES (21,'zhCN','商城：三重加固采矿背包','36 格采矿背包');
INSERT INTO `battle_pay_product_locale` VALUES (22,'zhCN','商城：华丽毛皮背包','36 格制皮背包');
INSERT INTO `battle_pay_product_locale` VALUES (23,'zhCN','商城：幻象背包','26 格背包');
INSERT INTO `battle_pay_product_locale` VALUES (24,'zhCN','商城：褴褛的妖术布背包','24 格背包\n由来自祖阿曼深处的碎布片缝制而成。');
INSERT INTO `battle_pay_product_locale` VALUES (25,'zhCN','商城：冰川背包','22 格背包');
INSERT INTO `battle_pay_product_locale` VALUES (26,'zhCN','商城：日光之触挎包','20 格背包');
INSERT INTO `battle_pay_product_locale` VALUES (27,'zhCN','商城：无底背包','18 格背包');
INSERT INTO `battle_pay_product_locale` VALUES (28,'zhCN','商城：旅行者的背包','16 格背包');
INSERT INTO `battle_pay_product_locale` VALUES (29,'zhCN','商城：熟练工的背包','14 格背包');
INSERT INTO `battle_pay_product_locale` VALUES (30,'zhCN','商城：大号背包','12 格背包');
INSERT INTO `battle_pay_product_locale` VALUES (31,'zhCN','商城：白色骏马缰绳','地面坐骑');
INSERT INTO `battle_pay_product_locale` VALUES (32,'zhCN','商城：霜毛山羊','地面坐骑');
INSERT INTO `battle_pay_product_locale` VALUES (33,'zhCN','商城：黑色山羊','地面坐骑');
INSERT INTO `battle_pay_product_locale` VALUES (34,'zhCN','商城：极地狼号角','地面坐骑');
INSERT INTO `battle_pay_product_locale` VALUES (35,'zhCN','商城：红狼号角','地面坐骑');
INSERT INTO `battle_pay_product_locale` VALUES (36,'zhCN','商城：青色科多兽','地面坐骑');
INSERT INTO `battle_pay_product_locale` VALUES (37,'zhCN','商城：绿色科多兽','地面坐骑');
INSERT INTO `battle_pay_product_locale` VALUES (38,'zhCN','商城：冰蓝色机械陆行鸟 A 型','地面坐骑');
INSERT INTO `battle_pay_product_locale` VALUES (39,'zhCN','商城：白色机械陆行鸟 B 型','地面坐骑');
INSERT INTO `battle_pay_product_locale` VALUES (40,'zhCN','商城：远古霜刃豹的缰绳','地面坐骑');
INSERT INTO `battle_pay_product_locale` VALUES (41,'zhCN','商城：夜刃豹的缰绳','地面坐骑');
INSERT INTO `battle_pay_product_locale` VALUES (42,'zhCN','商城：象牙迅猛龙哨子','地面坐骑');
INSERT INTO `battle_pay_product_locale` VALUES (43,'zhCN','商城：斑纹红迅猛龙哨子','地面坐骑');
INSERT INTO `battle_pay_product_locale` VALUES (44,'zhCN','商城：锈蚀始祖幼龙的缰绳','飞行坐骑');
INSERT INTO `battle_pay_product_locale` VALUES (45,'zhCN','商城：铁缚始祖幼龙的缰绳','飞行坐骑');
INSERT INTO `battle_pay_product_locale` VALUES (46,'zhCN','商城：浴血冰霜巨龙征服者的缰绳','飞行坐骑');
INSERT INTO `battle_pay_product_locale` VALUES (47,'zhCN','商城：蓝色幼龙的缰绳','飞行坐骑');
INSERT INTO `battle_pay_product_locale` VALUES (48,'zhCN','商城：冰封冰霜巨龙征服者的缰绳','飞行坐骑');
INSERT INTO `battle_pay_product_locale` VALUES (49,'zhCN','商城：火山石龙的缰绳','飞行坐骑');
INSERT INTO `battle_pay_product_locale` VALUES (50,'zhCN','商城：东风之龙的缰绳','飞行坐骑');
INSERT INTO `battle_pay_product_locale` VALUES (51,'zhCN','商城：北风之龙的缰绳','飞行坐骑');
INSERT INTO `battle_pay_product_locale` VALUES (52,'zhCN','商城：磷光石龙的缰绳','飞行坐骑');
INSERT INTO `battle_pay_product_locale` VALUES (53,'zhCN','商城：玻璃石龙的缰绳','飞行坐骑');
INSERT INTO `battle_pay_product_locale` VALUES (54,'zhCN','商城：暮光先驱者的缰绳','飞行坐骑');
INSERT INTO `battle_pay_product_locale` VALUES (55,'zhCN','商城：迅捷白色陆行鸟','地面坐骑');
INSERT INTO `battle_pay_product_locale` VALUES (56,'zhCN','商城：乌鸦领主的缰绳','地面坐骑');
INSERT INTO `battle_pay_product_locale` VALUES (57,'zhCN','商城：瘟疫始祖幼龙的缰绳','飞行坐骑');
INSERT INTO `battle_pay_product_locale` VALUES (58,'zhCN','商城：蓝色始祖幼龙的缰绳','飞行坐骑');
INSERT INTO `battle_pay_product_locale` VALUES (59,'zhCN','商城：黑色始祖幼龙的缰绳','飞行坐骑');
INSERT INTO `battle_pay_product_locale` VALUES (60,'zhCN','商城：红色始祖幼龙的缰绳','飞行坐骑');
INSERT INTO `battle_pay_product_locale` VALUES (61,'zhCN','商城：腐化的米拉盖佐之卵','飞行坐骑');
INSERT INTO `battle_pay_product_locale` VALUES (62,'zhCN','商城：迅捷祖利安黑豹','地面坐骑');
INSERT INTO `battle_pay_product_locale` VALUES (63,'zhCN','商城：化石迅猛龙','地面坐骑');
INSERT INTO `battle_pay_product_locale` VALUES (64,'zhCN','商城：装甲拉扎什迅猛龙','地面坐骑');
INSERT INTO `battle_pay_product_locale` VALUES (65,'zhCN','商城：碧蓝灵翼幼龙的缰绳','飞行坐骑');
INSERT INTO `battle_pay_product_locale` VALUES (66,'zhCN','商城：钴蓝灵翼幼龙的缰绳','飞行坐骑');
INSERT INTO `battle_pay_product_locale` VALUES (67,'zhCN','商城：紫色灵翼幼龙的缰绳','飞行坐骑');
INSERT INTO `battle_pay_product_locale` VALUES (68,'zhCN','商城：玛瑙灵翼幼龙的缰绳','飞行坐骑');
INSERT INTO `battle_pay_product_locale` VALUES (69,'zhCN','商城：翠绿灵翼幼龙的缰绳','飞行坐骑');
INSERT INTO `battle_pay_product_locale` VALUES (70,'zhCN','商城：紫罗兰灵翼幼龙的缰绳','飞行坐骑');
INSERT INTO `battle_pay_product_locale` VALUES (71,'zhCN','商城：死亡军马的缰绳','地面坐骑');
INSERT INTO `battle_pay_product_locale` VALUES (72,'zhCN','商城：暗色战塔布羊的缰绳','地面坐骑');
INSERT INTO `battle_pay_product_locale` VALUES (73,'zhCN','商城：暗色骑乘塔布羊的缰绳','地面坐骑');
INSERT INTO `battle_pay_product_locale` VALUES (74,'zhCN','商城：阿曼尼战熊','地面坐骑');
INSERT INTO `battle_pay_product_locale` VALUES (75,'zhCN','商城：青铜幼龙的缰绳','飞行坐骑');
INSERT INTO `battle_pay_product_locale` VALUES (76,'zhCN','商城：迷失始祖幼龙的缰绳','飞行坐骑');
INSERT INTO `battle_pay_product_locale` VALUES (77,'zhCN','商城：绿色始祖幼龙的缰绳','飞行坐骑');
INSERT INTO `battle_pay_product_locale` VALUES (78,'zhCN','商城：时沙之瓶','飞行坐骑');
INSERT INTO `battle_pay_product_locale` VALUES (79,'zhCN','商城：机械师的摩托车','地面坐骑');
INSERT INTO `battle_pay_product_locale` VALUES (80,'zhCN','商城：机械路霸','地面坐骑');
INSERT INTO `battle_pay_product_locale` VALUES (81,'zhCN','商城：白色北极熊的缰绳','地面坐骑');
INSERT INTO `battle_pay_product_locale` VALUES (82,'zhCN','商城：毒皮暴掠龙哨子','地面坐骑');
INSERT INTO `battle_pay_product_locale` VALUES (83,'zhCN','推广特惠','为你的角色提供「推广」特权。');
INSERT INTO `battle_pay_product_locale` VALUES (84,'zhCN','商城：帕罗米诺马缰绳','地面坐骑');
INSERT INTO `battle_pay_product_locale` VALUES (85,'zhCN','商城：魔法灵龙','飞行坐骑');
INSERT INTO `battle_pay_product_locale` VALUES (86,'zhCN','商城：帝王魁麟','飞行坐骑');
INSERT INTO `battle_pay_product_locale` VALUES (87,'zhCN','商城：迅捷风驹','飞行坐骑');
INSERT INTO `battle_pay_product_locale` VALUES (88,'zhCN','商城：迅捷拉扎什迅猛龙','地面坐骑');
INSERT INTO `battle_pay_product_locale` VALUES (89,'zhCN','商城：白色毛绒犀牛','地面坐骑');
INSERT INTO `battle_pay_product_locale` VALUES (90,'zhCN','商城：X-53型观光火箭','飞行坐骑');
INSERT INTO `battle_pay_product_locale` VALUES (91,'zhCN','商城：专业技能提升','可将任意一门专业技能直接提升至 600 点。');
INSERT INTO `battle_pay_product_locale` VALUES (92,'zhCN','商城：专业小提升','可将任意一门专业技能提升至当前可达到的最高等级（75、150、225、300、375、450、525 或 600 点）。');
INSERT INTO `battle_pay_product_locale` VALUES (93,'zhCN','商城：直升 90 级','立即将角色等级提升至 90 级。');
INSERT INTO `battle_pay_product_locale` VALUES (94,'zhCN','商城：角色改名','允许你更改角色的名字。');
INSERT INTO `battle_pay_product_locale` VALUES (95,'zhCN','商城：阵营转换','允许你更改角色的阵营。');
INSERT INTO `battle_pay_product_locale` VALUES (96,'zhCN','商城：种族转换','允许你更改角色的种族。');
INSERT INTO `battle_pay_product_locale` VALUES (97,'zhCN','商城：外观定制','允许你更改角色的外观。');
INSERT INTO `battle_pay_product_locale` VALUES (98,'zhCN','商城：1000 荣誉点数','获得 1000 点荣誉点数');
INSERT INTO `battle_pay_product_locale` VALUES (99,'zhCN','商城：1000 正义点数','获得 1000 点正义点数');
INSERT INTO `battle_pay_product_locale` VALUES (100,'zhCN','商城：1000 勇气点数','获得 1000 点勇气点数');
INSERT INTO `battle_pay_product_locale` VALUES (101,'zhCN','商城：1000 征服点数','获得 1000 点征服点数');
INSERT INTO `battle_pay_product_locale` VALUES (102,'zhCN','商城：远古知识药剂','从瓶子里隐约可以听到低语声。');
INSERT INTO `battle_pay_product_locale` VALUES (103,'zhCN','商城：恐惧雏龙','促销宠物');
INSERT INTO `battle_pay_product_locale` VALUES (104,'zhCN','商城：宝藏地精的背包','促销宠物');
INSERT INTO `battle_pay_product_locale` VALUES (105,'zhCN','商城：香蕉护符','促销宠物');
INSERT INTO `battle_pay_product_locale` VALUES (106,'zhCN','商城：白色鱼人卵','促销宠物');
INSERT INTO `battle_pay_product_locale` VALUES (107,'zhCN','商城：幸运钱币','促销宠物');
INSERT INTO `battle_pay_product_locale` VALUES (108,'zhCN','商城：迷你托尔','促销宠物');
INSERT INTO `battle_pay_product_locale` VALUES (109,'zhCN','商城：龙风筝','促销宠物');
INSERT INTO `battle_pay_product_locale` VALUES (110,'zhCN','商城：橙色鱼人卵','促销宠物');
INSERT INTO `battle_pay_product_locale` VALUES (111,'zhCN','商城：毒爆虫','促销宠物');
INSERT INTO `battle_pay_product_locale` VALUES (112,'zhCN','商城：粉色鱼人卵','促销宠物');
INSERT INTO `battle_pay_product_locale` VALUES (113,'zhCN','商城：双足飞龙幼崽','促销宠物');
INSERT INTO `battle_pay_product_locale` VALUES (114,'zhCN','商城：角鹰兽幼崽','促销宠物');
INSERT INTO `battle_pay_product_locale` VALUES (115,'zhCN','商城：塞纳里奥幼雏','促销宠物');
INSERT INTO `battle_pay_product_locale` VALUES (116,'zhCN','商城：守护者幼崽','促销宠物');
INSERT INTO `battle_pay_product_locale` VALUES (117,'zhCN','商城：夜刃豹幼崽','促销宠物');
INSERT INTO `battle_pay_product_locale` VALUES (118,'zhCN','商城：熊猫项圈','促销宠物');
INSERT INTO `battle_pay_product_locale` VALUES (119,'zhCN','商城：奥妮克希亚的雏龙','促销宠物');
INSERT INTO `battle_pay_product_locale` VALUES (120,'zhCN','商城：黄金奖章','促销宠物');
INSERT INTO `battle_pay_product_locale` VALUES (121,'zhCN','商城：参赛者纪念品','促销宠物');
INSERT INTO `battle_pay_product_locale` VALUES (122,'zhCN','商城：守护巨龙之魂','促销宠物');
INSERT INTO `battle_pay_product_locale` VALUES (123,'zhCN','商城：跳虫牵绳','促销宠物');
INSERT INTO `battle_pay_product_locale` VALUES (124,'zhCN','商城：金猪硬币','促销宠物');
INSERT INTO `battle_pay_product_locale` VALUES (125,'zhCN','商城：海象人风筝','促销宠物');
INSERT INTO `battle_pay_product_locale` VALUES (126,'zhCN','商城：迷你护命匣','促销宠物');
INSERT INTO `battle_pay_product_locale` VALUES (127,'zhCN','商城：幸运魁麟幼崽','促销宠物');
INSERT INTO `battle_pay_product_locale` VALUES (128,'zhCN','商城：迪亚波罗之石','促销宠物');
INSERT INTO `battle_pay_product_locale` VALUES (129,'zhCN','商城：泰瑞尔的剑柄','促销宠物');
INSERT INTO `battle_pay_product_locale` VALUES (130,'zhCN','商城：未孵化的冰寒先生','促销宠物');
INSERT INTO `battle_pay_product_locale` VALUES (131,'zhCN','商城：霜霜的项圈','促销宠物');
INSERT INTO `battle_pay_product_locale` VALUES (132,'zhCN','商城：莫奇的小灵魂石','促销宠物');
INSERT INTO `battle_pay_product_locale` VALUES (133,'zhCN','商城：穆卡洛特的连枷','促销宠物');
INSERT INTO `battle_pay_product_locale` VALUES (134,'zhCN','商城：熊猫人武僧','促销宠物');
INSERT INTO `battle_pay_product_locale` VALUES (135,'zhCN','商城：阵风魔典','促销宠物');
INSERT INTO `battle_pay_product_locale` VALUES (136,'zhCN','商城：沉重的鱼人卵','促销宠物');
INSERT INTO `battle_pay_product_locale` VALUES (137,'zhCN','商城：幽灵虎幼崽','促销宠物');
INSERT INTO `battle_pay_product_locale` VALUES (138,'zhCN','商城：迷你拉格纳罗斯','促销宠物');
INSERT INTO `battle_pay_product_locale` VALUES (139,'zhCN','商城：迷你 XT','促销宠物');
INSERT INTO `battle_pay_product_locale` VALUES (140,'zhCN','商城：阴燃的鱼人卵','促销宠物');
INSERT INTO `battle_pay_product_locale` VALUES (141,'zhCN','商城：迷你死亡之翼','促销宠物');
INSERT INTO `battle_pay_product_locale` VALUES (142,'zhCN','商城：巫毒萨满之矛','促销宠物');
INSERT INTO `battle_pay_product_locale` VALUES (143,'zhCN','商城：绽放古树','促销宠物');
INSERT INTO `battle_pay_product_locale` VALUES (144,'zhCN','商城：奥特兰克白兰地','促销宠物');
INSERT INTO `battle_pay_product_locale` VALUES (145,'zhCN','商城：熔火犬幼崽','促销宠物');
INSERT INTO `battle_pay_product_locale` VALUES (146,'zhCN','商城：灵魂商人的信标','促销宠物');
INSERT INTO `battle_pay_product_locale` VALUES (147,'zhCN','商城：北极熊项圈','促销宠物');
INSERT INTO `battle_pay_product_locale` VALUES (148,'zhCN','商城：火箭鸡','促销宠物');
INSERT INTO `battle_pay_product_locale` VALUES (149,'zhCN','商城：银猪硬币','促销宠物');
INSERT INTO `battle_pay_product_locale` VALUES (150,'zhCN','商城：紫色河豚','促销宠物');
INSERT INTO `battle_pay_product_locale` VALUES (151,'zhCN','商城：翡翠角鹰兽','飞行坐骑');
INSERT INTO `battle_pay_product_locale` VALUES (152,'zhCN','商城：夜翼之心','飞行坐骑');
INSERT INTO `battle_pay_product_locale` VALUES (153,'zhCN','商城：炉石战马','飞行坐骑');
INSERT INTO `battle_pay_product_locale` VALUES (154,'zhCN','商城：恐惧渡鸦的缰绳','飞行坐骑');
INSERT INTO `battle_pay_product_locale` VALUES (155,'zhCN','商城：泰瑞尔的战马','飞行坐骑');
INSERT INTO `battle_pay_product_locale` VALUES (156,'zhCN','商城：装甲血翼','飞行坐骑');
INSERT INTO `battle_pay_product_locale` VALUES (157,'zhCN','商城：守护巨龙之心','飞行坐骑');
INSERT INTO `battle_pay_product_locale` VALUES (158,'zhCN','商城：铁甲掠天者','飞行坐骑');
INSERT INTO `battle_pay_product_locale` VALUES (159,'zhCN','商城：带翼守护者','飞行坐骑');
INSERT INTO `battle_pay_product_locale` VALUES (160,'zhCN','商城：迅捷幽灵虎的缰绳','地面坐骑');
INSERT INTO `battle_pay_product_locale` VALUES (161,'zhCN','商城：战争铸造梦魇','飞行坐骑');
INSERT INTO `battle_pay_product_locale` VALUES (162,'zhCN','商城：魔法公鸡蛋','地面坐骑');
INSERT INTO `battle_pay_product_locale` VALUES (163,'zhCN','商城：迅捷斑马','地面坐骑');
INSERT INTO `battle_pay_product_locale` VALUES (164,'zhCN','商城：黑暗凤凰的缰绳','飞行坐骑');
INSERT INTO `battle_pay_product_locale` VALUES (165,'zhCN','商城：狞笑掠夺者','飞行坐骑');
INSERT INTO `battle_pay_product_locale` VALUES (166,'zhCN','商城：风暴乌鸦','飞行坐骑');
INSERT INTO `battle_pay_product_locale` VALUES (167,'zhCN','商城：星界战马','飞行坐骑');
INSERT INTO `battle_pay_product_locale` VALUES (168,'zhCN','商城：远古血月披风','背部');
INSERT INTO `battle_pay_product_locale` VALUES (169,'zhCN','商城：黑色男爵的传承披风','背部');
INSERT INTO `battle_pay_product_locale` VALUES (170,'zhCN','商城：撕裂的沙尘暴披风','背部');
INSERT INTO `battle_pay_product_locale` VALUES (171,'zhCN','商城：破旧的石肤石像鬼披风','背部');
/*!40000 ALTER TABLE `battle_pay_product_locale` ENABLE KEYS */;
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
) ENGINE=InnoDB AUTO_INCREMENT=172 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci COMMENT='Battle Pay product delivered items';
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `battle_pay_product_items`
--

LOCK TABLES `battle_pay_product_items` WRITE;
/*!40000 ALTER TABLE `battle_pay_product_items` DISABLE KEYS */;
INSERT INTO `battle_pay_product_items` VALUES (1,110001,1,1);
INSERT INTO `battle_pay_product_items` VALUES (2,110002,1,2);
INSERT INTO `battle_pay_product_items` VALUES (3,110003,1,3);
INSERT INTO `battle_pay_product_items` VALUES (4,110004,1,4);
INSERT INTO `battle_pay_product_items` VALUES (7,110009,1,7);
INSERT INTO `battle_pay_product_items` VALUES (8,110010,1,8);
INSERT INTO `battle_pay_product_items` VALUES (9,110011,1,9);
INSERT INTO `battle_pay_product_items` VALUES (10,110012,1,10);
INSERT INTO `battle_pay_product_items` VALUES (11,110013,1,11);
INSERT INTO `battle_pay_product_items` VALUES (12,110014,1,12);
INSERT INTO `battle_pay_product_items` VALUES (13,23162,1,13);
INSERT INTO `battle_pay_product_items` VALUES (14,82446,1,14);
INSERT INTO `battle_pay_product_items` VALUES (15,60218,1,15);
INSERT INTO `battle_pay_product_items` VALUES (16,54445,1,16);
INSERT INTO `battle_pay_product_items` VALUES (17,70138,1,17);
INSERT INTO `battle_pay_product_items` VALUES (18,54446,1,18);
INSERT INTO `battle_pay_product_items` VALUES (19,60217,1,19);
INSERT INTO `battle_pay_product_items` VALUES (20,70136,1,20);
INSERT INTO `battle_pay_product_items` VALUES (21,70137,1,21);
INSERT INTO `battle_pay_product_items` VALUES (22,95536,1,22);
INSERT INTO `battle_pay_product_items` VALUES (23,54444,1,23);
INSERT INTO `battle_pay_product_items` VALUES (24,69748,1,24);
INSERT INTO `battle_pay_product_items` VALUES (25,41600,1,25);
INSERT INTO `battle_pay_product_items` VALUES (26,35516,1,26);
INSERT INTO `battle_pay_product_items` VALUES (27,14156,1,27);
INSERT INTO `battle_pay_product_items` VALUES (28,4500,1,28);
INSERT INTO `battle_pay_product_items` VALUES (29,3914,1,29);
INSERT INTO `battle_pay_product_items` VALUES (30,1725,1,30);
INSERT INTO `battle_pay_product_items` VALUES (31,12353,1,31);
INSERT INTO `battle_pay_product_items` VALUES (32,13329,1,32);
INSERT INTO `battle_pay_product_items` VALUES (33,13328,1,33);
INSERT INTO `battle_pay_product_items` VALUES (34,12351,1,34);
INSERT INTO `battle_pay_product_items` VALUES (35,12330,1,35);
INSERT INTO `battle_pay_product_items` VALUES (36,15293,1,36);
INSERT INTO `battle_pay_product_items` VALUES (37,15292,1,37);
INSERT INTO `battle_pay_product_items` VALUES (38,13327,1,38);
INSERT INTO `battle_pay_product_items` VALUES (39,13326,1,39);
INSERT INTO `battle_pay_product_items` VALUES (40,12302,1,40);
INSERT INTO `battle_pay_product_items` VALUES (41,12303,1,41);
INSERT INTO `battle_pay_product_items` VALUES (42,13317,1,42);
INSERT INTO `battle_pay_product_items` VALUES (43,8586,1,43);
INSERT INTO `battle_pay_product_items` VALUES (44,45802,1,44);
INSERT INTO `battle_pay_product_items` VALUES (45,45801,1,45);
INSERT INTO `battle_pay_product_items` VALUES (46,51954,1,46);
INSERT INTO `battle_pay_product_items` VALUES (47,43953,1,47);
INSERT INTO `battle_pay_product_items` VALUES (48,51955,1,48);
INSERT INTO `battle_pay_product_items` VALUES (49,62900,1,49);
INSERT INTO `battle_pay_product_items` VALUES (50,62901,1,50);
INSERT INTO `battle_pay_product_items` VALUES (51,63040,1,51);
INSERT INTO `battle_pay_product_items` VALUES (52,63042,1,52);
INSERT INTO `battle_pay_product_items` VALUES (53,63043,1,53);
INSERT INTO `battle_pay_product_items` VALUES (54,77068,1,54);
INSERT INTO `battle_pay_product_items` VALUES (55,35513,1,55);
INSERT INTO `battle_pay_product_items` VALUES (56,32768,1,56);
INSERT INTO `battle_pay_product_items` VALUES (57,44175,1,57);
INSERT INTO `battle_pay_product_items` VALUES (58,44151,1,58);
INSERT INTO `battle_pay_product_items` VALUES (59,44164,1,59);
INSERT INTO `battle_pay_product_items` VALUES (60,44160,1,60);
INSERT INTO `battle_pay_product_items` VALUES (61,69230,1,61);
INSERT INTO `battle_pay_product_items` VALUES (62,68824,1,62);
INSERT INTO `battle_pay_product_items` VALUES (63,60954,1,63);
INSERT INTO `battle_pay_product_items` VALUES (64,68823,1,64);
INSERT INTO `battle_pay_product_items` VALUES (65,32858,1,65);
INSERT INTO `battle_pay_product_items` VALUES (66,32859,1,66);
INSERT INTO `battle_pay_product_items` VALUES (67,32860,1,67);
INSERT INTO `battle_pay_product_items` VALUES (68,32857,1,68);
INSERT INTO `battle_pay_product_items` VALUES (69,32861,1,69);
INSERT INTO `battle_pay_product_items` VALUES (70,32862,1,70);
INSERT INTO `battle_pay_product_items` VALUES (71,13335,1,71);
INSERT INTO `battle_pay_product_items` VALUES (72,29228,1,72);
INSERT INTO `battle_pay_product_items` VALUES (73,28915,1,73);
INSERT INTO `battle_pay_product_items` VALUES (74,69747,1,74);
INSERT INTO `battle_pay_product_items` VALUES (75,43951,1,75);
INSERT INTO `battle_pay_product_items` VALUES (76,44168,1,76);
INSERT INTO `battle_pay_product_items` VALUES (77,44707,1,77);
INSERT INTO `battle_pay_product_items` VALUES (78,65891,1,78);
INSERT INTO `battle_pay_product_items` VALUES (79,44413,1,79);
INSERT INTO `battle_pay_product_items` VALUES (80,41508,1,80);
INSERT INTO `battle_pay_product_items` VALUES (81,43962,1,81);
INSERT INTO `battle_pay_product_items` VALUES (82,46102,1,82);
INSERT INTO `battle_pay_product_items` VALUES (83,17,1,83);
INSERT INTO `battle_pay_product_items` VALUES (84,12354,1,84);
INSERT INTO `battle_pay_product_items` VALUES (85,97989,1,85);
INSERT INTO `battle_pay_product_items` VALUES (86,85870,1,86);
INSERT INTO `battle_pay_product_items` VALUES (87,92724,1,87);
INSERT INTO `battle_pay_product_items` VALUES (88,19872,1,88);
INSERT INTO `battle_pay_product_items` VALUES (89,54068,1,89);
INSERT INTO `battle_pay_product_items` VALUES (90,54860,1,90);
INSERT INTO `battle_pay_product_items` VALUES (91,110100,1,91);
INSERT INTO `battle_pay_product_items` VALUES (92,110101,1,92);
INSERT INTO `battle_pay_product_items` VALUES (93,110015,1,93);
INSERT INTO `battle_pay_product_items` VALUES (94,110016,1,94);
INSERT INTO `battle_pay_product_items` VALUES (95,110017,1,95);
INSERT INTO `battle_pay_product_items` VALUES (96,110018,1,96);
INSERT INTO `battle_pay_product_items` VALUES (97,110019,1,97);
INSERT INTO `battle_pay_product_items` VALUES (98,110005,1,98);
INSERT INTO `battle_pay_product_items` VALUES (99,110006,1,99);
INSERT INTO `battle_pay_product_items` VALUES (100,110007,1,100);
INSERT INTO `battle_pay_product_items` VALUES (101,110008,1,101);
INSERT INTO `battle_pay_product_items` VALUES (102,86574,1,102);
INSERT INTO `battle_pay_product_items` VALUES (103,109014,1,103);
INSERT INTO `battle_pay_product_items` VALUES (104,106256,1,104);
INSERT INTO `battle_pay_product_items` VALUES (105,32588,1,105);
INSERT INTO `battle_pay_product_items` VALUES (106,22780,1,106);
INSERT INTO `battle_pay_product_items` VALUES (107,32498,1,107);
INSERT INTO `battle_pay_product_items` VALUES (108,34493,1,108);
INSERT INTO `battle_pay_product_items` VALUES (109,20651,1,109);
INSERT INTO `battle_pay_product_items` VALUES (110,90177,1,110);
INSERT INTO `battle_pay_product_items` VALUES (111,22114,1,111);
INSERT INTO `battle_pay_product_items` VALUES (112,49663,1,112);
INSERT INTO `battle_pay_product_items` VALUES (113,23713,1,113);
INSERT INTO `battle_pay_product_items` VALUES (114,70099,1,114);
INSERT INTO `battle_pay_product_items` VALUES (115,69847,1,115);
INSERT INTO `battle_pay_product_items` VALUES (116,68841,1,116);
INSERT INTO `battle_pay_product_items` VALUES (117,13583,1,117);
INSERT INTO `battle_pay_product_items` VALUES (118,49362,1,118);
INSERT INTO `battle_pay_product_items` VALUES (119,37297,1,119);
INSERT INTO `battle_pay_product_items` VALUES (120,37298,1,120);
INSERT INTO `battle_pay_product_items` VALUES (121,78916,1,121);
INSERT INTO `battle_pay_product_items` VALUES (122,13582,1,122);
INSERT INTO `battle_pay_product_items` VALUES (123,34518,1,123);
INSERT INTO `battle_pay_product_items` VALUES (124,56806,1,124);
INSERT INTO `battle_pay_product_items` VALUES (125,49287,1,125);
INSERT INTO `battle_pay_product_items` VALUES (126,49693,1,126);
INSERT INTO `battle_pay_product_items` VALUES (127,85871,1,127);
INSERT INTO `battle_pay_product_items` VALUES (128,13584,1,128);
INSERT INTO `battle_pay_product_items` VALUES (129,39656,1,129);
INSERT INTO `battle_pay_product_items` VALUES (130,41133,1,130);
INSERT INTO `battle_pay_product_items` VALUES (131,39286,1,131);
INSERT INTO `battle_pay_product_items` VALUES (132,71726,1,132);
INSERT INTO `battle_pay_product_items` VALUES (133,106244,1,133);
INSERT INTO `battle_pay_product_items` VALUES (134,49665,1,134);
INSERT INTO `battle_pay_product_items` VALUES (135,93669,1,135);
INSERT INTO `battle_pay_product_items` VALUES (136,46802,1,136);
INSERT INTO `battle_pay_product_items` VALUES (137,49343,1,137);
INSERT INTO `battle_pay_product_items` VALUES (138,68385,1,138);
INSERT INTO `battle_pay_product_items` VALUES (139,54847,1,139);
INSERT INTO `battle_pay_product_items` VALUES (140,67418,1,140);
INSERT INTO `battle_pay_product_items` VALUES (141,62540,1,141);
INSERT INTO `battle_pay_product_items` VALUES (142,76062,1,142);
INSERT INTO `battle_pay_product_items` VALUES (143,98550,1,143);
INSERT INTO `battle_pay_product_items` VALUES (144,106240,1,144);
INSERT INTO `battle_pay_product_items` VALUES (145,49646,1,145);
INSERT INTO `battle_pay_product_items` VALUES (146,38050,1,146);
INSERT INTO `battle_pay_product_items` VALUES (147,22781,1,147);
INSERT INTO `battle_pay_product_items` VALUES (148,34492,1,148);
INSERT INTO `battle_pay_product_items` VALUES (149,34519,1,149);
INSERT INTO `battle_pay_product_items` VALUES (150,71624,1,150);
INSERT INTO `battle_pay_product_items` VALUES (151,106246,1,151);
INSERT INTO `battle_pay_product_items` VALUES (152,83086,1,152);
INSERT INTO `battle_pay_product_items` VALUES (153,98618,1,153);
INSERT INTO `battle_pay_product_items` VALUES (154,109013,1,154);
INSERT INTO `battle_pay_product_items` VALUES (155,76755,1,155);
INSERT INTO `battle_pay_product_items` VALUES (156,95341,1,156);
INSERT INTO `battle_pay_product_items` VALUES (157,78924,1,157);
INSERT INTO `battle_pay_product_items` VALUES (158,107951,1,158);
INSERT INTO `battle_pay_product_items` VALUES (159,69846,1,159);
INSERT INTO `battle_pay_product_items` VALUES (160,49284,1,160);
INSERT INTO `battle_pay_product_items` VALUES (161,112326,1,161);
INSERT INTO `battle_pay_product_items` VALUES (162,49290,1,162);
INSERT INTO `battle_pay_product_items` VALUES (163,37598,1,163);
INSERT INTO `battle_pay_product_items` VALUES (164,63125,1,164);
INSERT INTO `battle_pay_product_items` VALUES (165,112327,1,165);
INSERT INTO `battle_pay_product_items` VALUES (166,104011,1,166);
INSERT INTO `battle_pay_product_items` VALUES (167,54811,1,167);
INSERT INTO `battle_pay_product_items` VALUES (168,62040,1,168);
INSERT INTO `battle_pay_product_items` VALUES (169,62039,1,169);
INSERT INTO `battle_pay_product_items` VALUES (170,69892,1,170);
INSERT INTO `battle_pay_product_items` VALUES (171,62038,1,171);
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
INSERT INTO `battle_pay_entry` VALUES (1,83,1,0,'|cffff8000Promotion|r','Feature to «promote» your character on the current account or create a new one with some bonuses.\n\nAs bonuses you will receive:\n- iLevel 408 equipment\n- iLevel 408 weapon\n- iLevel 408 accessories and cloak\n- 1000 gold\n- Instant Level 90\n- Mount: Red Wind Rider (Horde) or Snow White Gryphon (Alliance)',236544,0,2,0);
INSERT INTO `battle_pay_entry` VALUES (2,83,11,0,'|cffff8000Promotion|r','Feature to «promote» your character on the current account or create a new one with some bonuses.\n\nAs bonuses you will receive:\n- iLevel 408 equipment\n- iLevel 408 weapon\n- iLevel 408 accessories and cloak\n- 1000 gold\n- Instant Level 90\n- Mount: Red Wind Rider (Horde) or Snow White Gryphon (Alliance)',236544,0,2,0);
INSERT INTO `battle_pay_entry` VALUES (3,1,10,0,'|cff1eff00Pandaria Token (Value: 01)|r','Adds 1 virtual point for the Pandaria 5.4.8 shop',939375,0,2,0);
INSERT INTO `battle_pay_entry` VALUES (4,2,10,0,'|cff0070ddPandaria Token (Value: 02)|r','Adds 2 virtual points for the Pandaria 5.4.8 shop',939375,0,2,0);
INSERT INTO `battle_pay_entry` VALUES (5,3,10,0,'|cffa335eePandaria Token (Value: 05)|r','Adds 5 virtual points for the Pandaria 5.4.8 shop',939375,0,2,0);
INSERT INTO `battle_pay_entry` VALUES (6,4,10,0,'|cffff8000Pandaria Token (Value: 10)|r','Adds 10 virtual points for the Pandaria 5.4.8 shop',939375,0,2,0);
INSERT INTO `battle_pay_entry` VALUES (7,7,9,0,'|cff1eff001.000 gold|r','Grants you 1.000 gold.',133788,0,2,0);
INSERT INTO `battle_pay_entry` VALUES (8,8,9,0,'|cff1eff005.000 gold|r','Grants you 5.000 gold.',133789,0,2,0);
INSERT INTO `battle_pay_entry` VALUES (9,9,9,0,'|cff0070dd10.000 gold|r','Grants you 10.000 gold.',133786,0,2,0);
INSERT INTO `battle_pay_entry` VALUES (10,10,9,0,'|cff0070dd30.000 gold|r','Grants you 30.000 gold.',133787,0,2,0);
INSERT INTO `battle_pay_entry` VALUES (11,11,9,0,'|cffa335ee80.000 gold|r','Grants you 80.000 gold.',133784,0,2,0);
INSERT INTO `battle_pay_entry` VALUES (12,12,9,0,'|cffff8000150.000 gold|r','Grants you 150.000 gold.',133785,0,2,0);
INSERT INTO `battle_pay_entry` VALUES (13,13,3,0,'|cffff8000Foror\'s Crate of Endless Resist Gear Storage|r','36 Slot Bag\nThe bottom of the crate is leaking. Leaking tears...',132764,0,2,0);
INSERT INTO `battle_pay_entry` VALUES (14,14,3,0,'|cffa335eeRoyal Satchel|r','28 Slot Bag',348521,0,2,0);
INSERT INTO `battle_pay_entry` VALUES (15,15,3,0,'|cff0070ddLure Master Tackle Box|r','36 Slot Tackle Box',466035,0,2,0);
INSERT INTO `battle_pay_entry` VALUES (16,16,3,0,'|cff0070ddOtherworldly Bag|r','36 Slot Enchanting Bag',348521,0,2,0);
INSERT INTO `battle_pay_entry` VALUES (17,17,3,0,'|cff0070ddLuxurious Silk Gem Bag|r','36 Slot Gem Bag',133655,0,2,0);
INSERT INTO `battle_pay_entry` VALUES (18,18,3,0,'|cff1eff00Hyjal Expedition Bag|r','36 Slot Herb Bag',348520,0,2,0);
INSERT INTO `battle_pay_entry` VALUES (19,19,3,0,'|cff0070ddElementium Toolbox|r','36 Slot Engineering Bag\nPossibly the finest toolbox ever made, embellished with gold inlay.',465841,0,2,0);
INSERT INTO `battle_pay_entry` VALUES (20,20,3,0,'|cff0070ddRoyal Scribe\'s Satchel|r','36 Slot Inscription Bag',348526,0,2,0);
INSERT INTO `battle_pay_entry` VALUES (21,21,3,0,'|cff0070ddTriple-Reinforced Mining Bag|r','36 Slot Mining Bag',348519,0,2,0);
INSERT INTO `battle_pay_entry` VALUES (22,22,3,0,'|cff0070ddMagnificent Hide Pack|r','36 Slot Leatherworking Bag',133633,0,2,0);
INSERT INTO `battle_pay_entry` VALUES (23,23,3,0,'|cff0070ddIllusionary Bag|r','26 Slot Bag',348527,0,2,0);
INSERT INTO `battle_pay_entry` VALUES (24,24,3,0,'|cff0070ddTattered Hexcloth Bag|r','24 Slot Bag\nMade of cloth patches from the depths of Zul\'Aman.',133645,0,2,0);
INSERT INTO `battle_pay_entry` VALUES (25,25,3,0,'|cff0070ddGlacial Bag|r','22 Slot Bag',133666,0,2,0);
INSERT INTO `battle_pay_entry` VALUES (26,26,3,0,'|cff0070ddSun Touched Satchel|r','20 Slot Bag',133646,0,2,0);
INSERT INTO `battle_pay_entry` VALUES (27,27,3,0,'|cff0070ddBottomless Bag|r','18 Slot Bag',133646,0,2,0);
INSERT INTO `battle_pay_entry` VALUES (28,28,3,0,'|cff1eff00Traveler\'s Backpack|r','16 Slot Bag',133633,0,2,0);
INSERT INTO `battle_pay_entry` VALUES (29,29,3,0,'Journeyman\'s Backpack','14 Slot Bag',133629,0,2,0);
INSERT INTO `battle_pay_entry` VALUES (30,30,3,0,'Large Knapsack','12 Slot Bag',133632,0,2,0);
INSERT INTO `battle_pay_entry` VALUES (31,31,2,0,'|cffa335eeWhite Stallion Bridle|r','Terrestrial mount',132261,0,2,0);
INSERT INTO `battle_pay_entry` VALUES (32,32,2,0,'|cffa335eeFrost Ram|r','Terrestrial mount',132248,0,2,0);
INSERT INTO `battle_pay_entry` VALUES (33,33,2,0,'|cffa335eeBlack Ram|r','Terrestrial mount',132248,0,2,0);
INSERT INTO `battle_pay_entry` VALUES (34,34,2,0,'|cffa335eeHorn of the Arctic Wolf|r','Terrestrial mount',132266,0,2,0);
INSERT INTO `battle_pay_entry` VALUES (35,35,2,0,'|cffa335eeHorn of the Red Wolf|r','Terrestrial mount',132224,0,2,0);
INSERT INTO `battle_pay_entry` VALUES (36,36,2,0,'|cffa335eeTeal Kodo|r','Terrestrial mount',132244,0,2,0);
INSERT INTO `battle_pay_entry` VALUES (37,37,2,0,'|cffa335eeGreen Kodo|r','Terrestrial mount',132244,0,2,0);
INSERT INTO `battle_pay_entry` VALUES (38,38,2,0,'|cffa335eeIcy Blue Mechanostrider Mod A|r','Terrestrial mount',132247,0,2,0);
INSERT INTO `battle_pay_entry` VALUES (39,39,2,0,'|cffa335eeWhite Mechanostrider Mod B|r','Terrestrial mount',132247,0,2,0);
INSERT INTO `battle_pay_entry` VALUES (40,40,2,0,'|cffa335eeReins of the Ancient Frostsaber|r','Terrestrial mount',132267,0,2,0);
INSERT INTO `battle_pay_entry` VALUES (41,41,2,0,'|cffa335eeReins of the Nightsaber|r','Terrestrial mount',132267,0,2,0);
INSERT INTO `battle_pay_entry` VALUES (42,42,2,0,'|cffa335eeWhistle of the Ivory Raptor|r','Terrestrial mount',132253,0,2,0);
INSERT INTO `battle_pay_entry` VALUES (43,43,2,0,'|cffa335eeWhistle of the Mottled Red Raptor|r','Terrestrial mount',132253,0,2,0);
INSERT INTO `battle_pay_entry` VALUES (44,44,2,0,'|cffa335eeReins of the Rusted Proto-Drake|r','Flying mount',294032,0,2,0);
INSERT INTO `battle_pay_entry` VALUES (45,45,2,0,'|cffa335eeReins of the Ironbound Proto-Drake|r','Flying mount',294032,0,2,0);
INSERT INTO `battle_pay_entry` VALUES (46,46,2,0,'|cffa335eeReins of the Bloodbathed Frostbrood Vanq|r','Flying mount',303868,0,2,0);
INSERT INTO `battle_pay_entry` VALUES (47,47,2,0,'|cffa335eeReins of the Blue Drake|r','Flying mount',236231,0,2,0);
INSERT INTO `battle_pay_entry` VALUES (48,48,2,0,'|cffa335eeReins of the Icebound Frostbrood Vanquis|r','Flying mount',303868,0,2,0);
INSERT INTO `battle_pay_entry` VALUES (49,49,2,0,'|cffa335eeReins of the Volcanic Stone Drake|r','Flying mount',461142,0,2,0);
INSERT INTO `battle_pay_entry` VALUES (50,50,2,0,'|cffa335eeReins of the Drake of the East Wind|r','Flying mount',461146,0,2,0);
INSERT INTO `battle_pay_entry` VALUES (51,51,2,0,'|cffa335eeReins of the Drake of the North Wind|r','Flying mount',461144,0,2,0);
INSERT INTO `battle_pay_entry` VALUES (52,52,2,0,'|cffa335eeReins of the Phosphorescent Stone Drake|r','Flying mount',461141,0,2,0);
INSERT INTO `battle_pay_entry` VALUES (53,53,2,0,'|cffa335eeReins of the Vitreous Stone Drake|r','Flying mount',461139,0,2,0);
INSERT INTO `battle_pay_entry` VALUES (54,54,2,0,'|cffa335eeReins of the Twilight Harbinger|r','Flying mount',236234,0,2,0);
INSERT INTO `battle_pay_entry` VALUES (55,55,2,0,'|cffa335eeSwift White Hawkstrider|r','Terrestrial mount',132237,0,2,0);
INSERT INTO `battle_pay_entry` VALUES (56,56,2,0,'|cffa335eeReins of the Raven Lord|r','Terrestrial mount',132372,0,2,0);
INSERT INTO `battle_pay_entry` VALUES (57,57,2,0,'|cffa335eeReins of the Plagued Proto-Drake|r','Flying mount',236233,0,2,0);
INSERT INTO `battle_pay_entry` VALUES (58,58,2,0,'|cffa335eeReins of the Blue Proto-Drake|r','Flying mount',236233,0,2,0);
INSERT INTO `battle_pay_entry` VALUES (59,59,2,0,'|cffa335eeReins of the Black Proto-Drake|r','Flying mount',236233,0,2,0);
INSERT INTO `battle_pay_entry` VALUES (60,60,2,0,'|cffa335eeReins of the Red Proto-Drake|r','Flying mount',236233,0,2,0);
INSERT INTO `battle_pay_entry` VALUES (61,61,2,0,'|cffa335eeCorrupted Egg of Millagazor|r','Flying mount',134336,0,2,0);
INSERT INTO `battle_pay_entry` VALUES (62,62,2,0,'|cffa335eeSwift Zulian Panther|r','Terrestrial mount',132225,0,2,0);
INSERT INTO `battle_pay_entry` VALUES (63,63,2,0,'|cffa335eeFossilized Raptor|r','Terrestrial mount',456563,0,2,0);
INSERT INTO `battle_pay_entry` VALUES (64,64,2,0,'|cffa335eeArmored Razzashi Raptor|r','Terrestrial mount',132253,0,2,0);
INSERT INTO `battle_pay_entry` VALUES (65,65,2,0,'|cffa335eeReins of the Azure Netherwing Drake|r','Flying mount',132250,0,2,0);
INSERT INTO `battle_pay_entry` VALUES (66,66,2,0,'|cffa335eeReins of the Cobalt Netherwing Drake|r','Flying mount',132250,0,2,0);
INSERT INTO `battle_pay_entry` VALUES (67,67,2,0,'|cffa335eeReins of the Purple Netherwing Drake|r','Flying mount',132250,0,2,0);
INSERT INTO `battle_pay_entry` VALUES (68,68,2,0,'|cffa335eeReins of the Onyx Netherwing Drake|r','Flying mount',132250,0,2,0);
INSERT INTO `battle_pay_entry` VALUES (69,69,2,0,'|cffa335eeReins of the Veridian Netherwing Drake|r','Flying mount',132250,0,2,0);
INSERT INTO `battle_pay_entry` VALUES (70,70,2,0,'|cffa335eeReins of the Violet Netherwing Drake|r','Flying mount',132250,0,2,0);
INSERT INTO `battle_pay_entry` VALUES (71,71,2,0,'|cffa335eeDeathcharger\'s Reins|r','Terrestrial mount',132264,0,2,0);
INSERT INTO `battle_pay_entry` VALUES (72,72,2,0,'|cffa335eeReins of the Dark War Talbuk|r','Terrestrial mount',134060,0,2,0);
INSERT INTO `battle_pay_entry` VALUES (73,73,2,0,'|cffa335eeReins of the Dark Riding Talbuk|r','Terrestrial mount',134060,0,2,0);
INSERT INTO `battle_pay_entry` VALUES (74,74,2,0,'|cffa335eeAmani Battle Bear|r','Terrestrial mount',132117,0,2,0);
INSERT INTO `battle_pay_entry` VALUES (75,75,2,0,'|cffa335eeReins of the Bronze Drake|r','Flying mount',236232,0,2,0);
INSERT INTO `battle_pay_entry` VALUES (76,76,2,0,'|cffa335eeReins of the Time-Lost Proto-Drake|r','Flying mount',236233,0,2,0);
INSERT INTO `battle_pay_entry` VALUES (77,77,2,0,'|cffa335eeReins of the Green Proto-Drake|r','Flying mount',236233,0,2,0);
INSERT INTO `battle_pay_entry` VALUES (78,78,2,0,'|cffa335eeVial of the Sands|r','Flying mount',236886,0,2,0);
INSERT INTO `battle_pay_entry` VALUES (79,79,2,0,'|cffa335eeMekgineer\'s Chopper|r','Terrestrial mount',134248,0,2,0);
INSERT INTO `battle_pay_entry` VALUES (80,80,2,0,'|cffa335eeMechano-Hog|r','Terrestrial mount',134240,0,2,0);
INSERT INTO `battle_pay_entry` VALUES (81,81,2,0,'|cffa335eeReins of the White Polar Bear|r','Terrestrial mount',236245,0,2,0);
INSERT INTO `battle_pay_entry` VALUES (82,82,2,0,'|cffa335eeWhistle of the Venomhide Ravasaur|r','Terrestrial mount',132253,0,2,0);
INSERT INTO `battle_pay_entry` VALUES (84,84,2,0,'|cffa335eePalomino Bridle|r','Terrestrial mount',132261,0,2,0);
INSERT INTO `battle_pay_entry` VALUES (85,85,2,0,'|cffa335eeEnchanted Fey Dragon|r','Flying mount',841541,0,2,0);
INSERT INTO `battle_pay_entry` VALUES (86,86,2,0,'|cffa335eeImperial Quilen|r','Flying mount',644374,0,2,0);
INSERT INTO `battle_pay_entry` VALUES (87,87,2,0,'|cffa335eeSwift Windsteed|r','Flying mount',773250,0,2,0);
INSERT INTO `battle_pay_entry` VALUES (88,88,2,0,'|cffa335eeSwift Razzashi Raptor|r','Terrestrial mount',132253,0,2,0);
INSERT INTO `battle_pay_entry` VALUES (89,89,2,0,'|cffa335eeWooly White Rhino|r','Terrestrial mount',236194,0,2,0);
INSERT INTO `battle_pay_entry` VALUES (90,90,2,0,'|cffa335eeX-53 Touring Rocket|r','Flying mount',370664,0,2,0);
INSERT INTO `battle_pay_entry` VALUES (91,91,11,0,'|cffa335eeProfession Boost|r','Gives you the ability to level up any of your professions to 600.',464483,0,2,0);
INSERT INTO `battle_pay_entry` VALUES (92,92,11,0,'|cff0070ddMinor Profession Boost|r','Gives you the opportunity to level up any of your professions to the maximum available (75, 150, 225, 300, 375, 450, 525 or 600 points).',464483,0,2,0);
INSERT INTO `battle_pay_entry` VALUES (93,93,11,0,'|cffffd700Level up to 90|r','All heroes have difficult times in their lives. Sometimes things get so stagnant that a new impetus is needed. This is good for a one-time increase in the level of one of your characters to the 90th. Your hero will instantly take new heights and will be able to immediately join the battle on the front line.',614740,0,2,0);
INSERT INTO `battle_pay_entry` VALUES (94,94,11,0,'|cffffd700Rename|r','You don\'t have to wear the same name all your life. Maybe you got tired of being chased for autographs (or to punch you in the neck), or maybe you just came up with something better. In any case, a new name - a new life!',136235,0,2,0);
INSERT INTO `battle_pay_entry` VALUES (95,95,11,0,'|cffffd700Change faction|r','«Traitor!..» Yes, it\'s easy to throw loud phrases. Your faction allies are unlikely to be pleased that you decided to leave. But in fact, what do you actually owe them? Maybe it\'s time to see how others are doing? Maybe you already have friends there! Who knows, suddenly, as they say, «epics» are really more purple where we are not... The faction change includes a change of race, so that it would be easier to join the ranks of new allies.',939373,0,2,0);
INSERT INTO `battle_pay_entry` VALUES (96,96,11,0,'|cffffd700Change race|r','Genetics is a cruel thing. Try to live green all the time. Or blue. Or purple. And also sharp-witted. Sometimes a cosmetic change of image is not enough and drastic measures are required: change the race completely!',939374,0,2,0);
INSERT INTO `battle_pay_entry` VALUES (97,97,11,0,'|cffffd700Customize|r','Everything flows, everything changes. People, haircuts, interest rates... If you\'re tired of the way your character looks and you don\'t want to walk around in a helmet with the visor down, then this service will come in handy. Still like this in real life...! You can completely change the appearance and even, if you want, the gender of your character.',136235,0,2,0);
INSERT INTO `battle_pay_entry` VALUES (98,98,10,0,'|cffa335ee1000 Honor Points|r','Grants you 1000 Honor points',0,0,2,0);
INSERT INTO `battle_pay_entry` VALUES (99,99,10,0,'|cffa335ee1000 Justice Points|r','Grants you 1000 Justice points',0,0,2,0);
INSERT INTO `battle_pay_entry` VALUES (100,100,10,0,'|cffa335ee1000 Valor Points|r','Grants you 1000 Valor points',0,0,2,0);
INSERT INTO `battle_pay_entry` VALUES (101,101,10,0,'|cffa335ee1000 Conquest Points|r','Grants you 1000 Conquest points',0,0,2,0);
INSERT INTO `battle_pay_entry` VALUES (102,102,7,0,'|cff0070ddElixir of Ancient Knowledge|r','A faint whispering can be heard from the bottle.',236884,0,2,0);
INSERT INTO `battle_pay_entry` VALUES (103,103,4,0,'|cff0070ddDread Hatchling|r','Promo Pet',952507,0,2,0);
INSERT INTO `battle_pay_entry` VALUES (104,104,4,0,'|cff0070ddTreasure Goblin\'s Pack|r','Promo Pet',370211,0,2,0);
INSERT INTO `battle_pay_entry` VALUES (105,105,4,0,'|cff0070ddBanana Charm|r','Promo Pet',133980,0,2,0);
INSERT INTO `battle_pay_entry` VALUES (106,106,4,0,'|cff0070ddWhite Murloc Egg|r','Promo Pet',132834,0,2,0);
INSERT INTO `battle_pay_entry` VALUES (107,107,4,0,'|cff0070ddFortune Coin|r','Promo Pet',133858,0,2,0);
INSERT INTO `battle_pay_entry` VALUES (108,108,4,0,'|cff0070ddDragon Kite|r','Promo Pet',133838,0,2,0);
INSERT INTO `battle_pay_entry` VALUES (109,109,4,0,'|cff0070ddOrange Murloc Egg|r','Promo Pet',132834,0,2,0);
INSERT INTO `battle_pay_entry` VALUES (110,110,4,0,'|cff0070ddBaneling|r','Promo Pet',656595,0,2,0);
INSERT INTO `battle_pay_entry` VALUES (111,111,4,0,'|cff1eff00Pink Murloc Egg|r','Promo Pet',294479,0,2,0);
INSERT INTO `battle_pay_entry` VALUES (112,112,4,0,'|cff0070ddWind Rider Cub|r','Promo Pet',328270,0,2,0);
INSERT INTO `battle_pay_entry` VALUES (113,113,4,0,'|cffa335eeHippogryph Hatchling|r','Promo Pet',656241,0,2,0);
INSERT INTO `battle_pay_entry` VALUES (114,114,4,0,'|cff0070ddCenarion Hatchling|r','Promo Pet',656241,0,2,0);
INSERT INTO `battle_pay_entry` VALUES (115,115,4,0,'|cff0070ddGuardian Cub|r','Promo Pet',519402,0,2,0);
INSERT INTO `battle_pay_entry` VALUES (116,116,4,0,'|cff0070ddNightsaber Cub|r','Promo Pet',132242,0,2,0);
INSERT INTO `battle_pay_entry` VALUES (117,117,4,0,'|cff0070ddPanda Collar|r','Promo Pet',132494,0,2,0);
INSERT INTO `battle_pay_entry` VALUES (118,118,4,0,'|cffffffffOnyxian Whelpling|r','Promo Pet',134154,0,2,0);
INSERT INTO `battle_pay_entry` VALUES (119,119,4,0,'|cff0070ddGold Medallion|r','Promo Pet',133278,0,2,0);
INSERT INTO `battle_pay_entry` VALUES (120,120,4,0,'|cff0070ddCompetitor\'s Souvenir|r','Promo Pet',133443,0,2,0);
INSERT INTO `battle_pay_entry` VALUES (121,121,4,0,'|cff0070ddSoul of the Aspects|r','Promo Pet',574806,0,2,0);
INSERT INTO `battle_pay_entry` VALUES (122,122,4,0,'|cff0070ddZergling Leash|r','Promo Pet',136217,0,2,0);
INSERT INTO `battle_pay_entry` VALUES (123,123,4,0,'|cff0070ddGolden Pig Coin|r','Promo Pet',133784,0,2,0);
INSERT INTO `battle_pay_entry` VALUES (124,124,4,0,'|cff0070ddMini Thor|r','Promo Pet',387415,0,2,0);
INSERT INTO `battle_pay_entry` VALUES (125,125,4,0,'|cffa335eeTuskarr Kite|r','Promo Pet',318523,0,2,0);
INSERT INTO `battle_pay_entry` VALUES (126,126,4,0,'|cff0070ddLil\' Phylactery|r','Promo Pet',134514,0,2,0);
INSERT INTO `battle_pay_entry` VALUES (127,127,4,0,'|cff0070ddLucky Quilen Cub|r','Promo Pet',656128,0,2,0);
INSERT INTO `battle_pay_entry` VALUES (128,128,4,0,'|cff0070ddDiablo Stone|r','Promo Pet',132787,0,2,0);
INSERT INTO `battle_pay_entry` VALUES (129,129,4,0,'|cff0070ddTyrael\'s Hilt|r','Promo Pet',135277,0,2,0);
INSERT INTO `battle_pay_entry` VALUES (130,130,4,0,'|cff0070ddUnhatched Mr. Chilly|r','Promo Pet',327502,0,2,0);
INSERT INTO `battle_pay_entry` VALUES (131,131,4,0,'|cff0070ddFrosty\'s Collar|r','Promo Pet',237441,0,2,0);
INSERT INTO `battle_pay_entry` VALUES (132,132,4,0,'|cff0070ddMurky\'s Little Soulstone|r','Promo Pet',237200,0,2,0);
INSERT INTO `battle_pay_entry` VALUES (133,133,4,0,'|cff0070ddMurkalot\'s Flail|r','Promo Pet',615479,0,2,0);
INSERT INTO `battle_pay_entry` VALUES (134,134,4,0,'|cff0070ddPandaren Monk|r','Promo Pet',328269,0,2,0);
INSERT INTO `battle_pay_entry` VALUES (135,135,4,0,'|cff0070ddGusting Grimoire|r','Promo Pet',355498,0,2,0);
INSERT INTO `battle_pay_entry` VALUES (136,136,4,0,'|cff0070ddHeavy Murloc Egg|r','Promo Pet',132834,0,2,0);
INSERT INTO `battle_pay_entry` VALUES (137,137,4,0,'|cff0070ddSpectral Tiger Cub|r','Promo Pet',298591,0,2,0);
INSERT INTO `battle_pay_entry` VALUES (138,138,4,0,'|cff0070ddLil\' Ragnaros|r','Promo Pet',254652,0,2,0);
INSERT INTO `battle_pay_entry` VALUES (139,139,4,0,'|cff0070ddLil\' XT|r','Promo Pet',254104,0,2,0);
INSERT INTO `battle_pay_entry` VALUES (140,140,4,0,'|cff0070ddSmoldering Murloc Egg|r','Promo Pet',134430,0,2,0);
INSERT INTO `battle_pay_entry` VALUES (141,141,4,0,'|cff0070ddLil\' Deathwing|r','Promo Pet',441880,0,2,0);
INSERT INTO `battle_pay_entry` VALUES (142,142,4,0,'|cff0070ddFetish Shaman\'s Spear|r','Promo Pet',135128,0,2,0);
INSERT INTO `battle_pay_entry` VALUES (143,143,4,0,'|cff0070ddBlossoming Ancient|r','Promo Pet',874857,0,2,0);
INSERT INTO `battle_pay_entry` VALUES (144,144,4,0,'|cff0070ddAlterac Brandy|r','Promo Pet',132620,0,2,0);
INSERT INTO `battle_pay_entry` VALUES (145,145,4,0,'|cff0070ddCore Hound Pup|r','Promo Pet',236191,0,2,0);
INSERT INTO `battle_pay_entry` VALUES (146,146,4,0,'|cff0070ddSoul-Trader Beacon|r','Promo Pet',136039,0,2,0);
INSERT INTO `battle_pay_entry` VALUES (147,147,4,0,'|cffffffffPolar Bear Collar|r','Promo Pet',132498,0,2,0);
INSERT INTO `battle_pay_entry` VALUES (148,148,4,0,'|cff0070ddRocket Chicken|r','Promo Pet',133883,0,2,0);
INSERT INTO `battle_pay_entry` VALUES (149,149,4,0,'|cff0070ddSilver Pig Coin|r','Promo Pet',133786,0,2,0);
INSERT INTO `battle_pay_entry` VALUES (150,150,4,0,'|cff0070ddPurple Puffer|r','Promo Pet',133920,0,2,0);
INSERT INTO `battle_pay_entry` VALUES (151,151,2,0,'|cffa335eeEmerald Hippogryph|r','Flying mount',929300,0,2,0);
INSERT INTO `battle_pay_entry` VALUES (152,152,2,0,'|cffa335eeHeart of the Nightwing|r','Flying mount',399041,0,2,0);
INSERT INTO `battle_pay_entry` VALUES (153,153,2,0,'|cffa335eeHearthsteed|r','Flying mount',853211,0,2,0);
INSERT INTO `battle_pay_entry` VALUES (154,154,2,0,'|cffa335eeReins of the Dread Raven|r','Flying mount',952015,0,2,0);
INSERT INTO `battle_pay_entry` VALUES (155,155,2,0,'|cffa335eeTyrael\'s Charger|r','Flying mount',577318,0,2,0);
INSERT INTO `battle_pay_entry` VALUES (156,156,2,0,'|cffa335eeArmored Bloodwing|r','Flying mount',804461,0,2,0);
INSERT INTO `battle_pay_entry` VALUES (157,157,2,0,'|cffa335eeHeart of the Aspects|r','Flying mount',576138,0,2,0);
INSERT INTO `battle_pay_entry` VALUES (158,158,2,0,'|cffa335eeIron Skyreaver|r','Flying mount',943739,0,2,0);
INSERT INTO `battle_pay_entry` VALUES (159,159,2,0,'|cffa335eeWinged Guardian|r','Flying mount',526356,0,2,0);
INSERT INTO `battle_pay_entry` VALUES (160,160,2,0,'|cffa335eeReins of the Swift Spectral Tiger|r','Terrestrial mount',298591,0,2,0);
INSERT INTO `battle_pay_entry` VALUES (161,161,2,0,'|cffa335eeWarforged Nightmare|r','Flying mount',986419,0,2,0);
INSERT INTO `battle_pay_entry` VALUES (162,162,2,0,'|cffa335eeMagic Rooster Egg|r','Terrestrial mount',132834,0,2,0);
INSERT INTO `battle_pay_entry` VALUES (163,163,2,0,'|cffa335eeSwift Zhevra|r','Terrestrial mount',132226,0,2,0);
INSERT INTO `battle_pay_entry` VALUES (164,164,2,0,'|cffa335eeReins of the Dark Phoenix|r','Flying mount',464141,0,2,0);
INSERT INTO `battle_pay_entry` VALUES (165,165,2,0,'|cffa335eeGrinning Reaver|r','Flying mount',986420,0,2,0);
INSERT INTO `battle_pay_entry` VALUES (166,166,2,0,'|cffa335eeStormcrow|r','Flying mount',897087,0,2,0);
INSERT INTO `battle_pay_entry` VALUES (167,167,2,0,'|cffa335eeCelestial Steed|r','Flying mount',369225,0,2,0);
INSERT INTO `battle_pay_entry` VALUES (168,168,12,0,'|cffffe4b5Ancient Bloodmoon Cloak|r','Back',133757,0,2,0);
INSERT INTO `battle_pay_entry` VALUES (169,169,12,0,'|cffffe4b5Inherited Cape of the Black Baron|r','Back',133772,0,2,0);
INSERT INTO `battle_pay_entry` VALUES (170,170,12,0,'|cffffe4b5Ripped Sandstorm Cloak|r','Back',133758,0,2,0);
INSERT INTO `battle_pay_entry` VALUES (171,171,12,0,'|cffffe4b5Worn Stoneskin Gargoyle Cape|r','Back',133771,0,2,0);
/*!40000 ALTER TABLE `battle_pay_entry` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `battle_pay_entry_locale`
--

DROP TABLE IF EXISTS `battle_pay_entry_locale`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `battle_pay_entry_locale` (
  `ID` int unsigned NOT NULL,
  `Locale` varchar(4) NOT NULL,
  `Title` varchar(255) NOT NULL,
  `Description` text NOT NULL,
  PRIMARY KEY (`ID`,`Locale`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci COMMENT='Battle Pay entry locale strings';
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `battle_pay_entry_locale`
--

LOCK TABLES `battle_pay_entry_locale` WRITE;
/*!40000 ALTER TABLE `battle_pay_entry_locale` DISABLE KEYS */;
INSERT INTO `battle_pay_entry_locale` VALUES (1,'zhCN','|cffff8000推广特惠|r','在当前账号上「推广」你的角色，或新建一个角色并附带丰厚奖励。\n\n作为奖励你将获得：\n- 物品等级 408 的装备\n- 物品等级 408 的武器\n- 物品等级 408 的饰品与披风\n- 1000 金币\n- 立即升至 90 级\n- 坐骑：红色驭风者（部落）或雪白狮鹫（联盟）');
INSERT INTO `battle_pay_entry_locale` VALUES (2,'zhCN','|cffff8000推广特惠|r','在当前账号上「推广」你的角色，或新建一个角色并附带丰厚奖励。\n\n作为奖励你将获得：\n- 物品等级 408 的装备\n- 物品等级 408 的武器\n- 物品等级 408 的饰品与披风\n- 1000 金币\n- 立即升至 90 级\n- 坐骑：红色驭风者（部落）或雪白狮鹫（联盟）');
INSERT INTO `battle_pay_entry_locale` VALUES (3,'zhCN','|cff1eff00熊猫人之谜代币（面值：01）|r','为熊猫人之谜 5.4.8 商城增加 1 点虚拟点数');
INSERT INTO `battle_pay_entry_locale` VALUES (4,'zhCN','|cff0070dd熊猫人之谜代币（面值：02）|r','为熊猫人之谜 5.4.8 商城增加 2 点虚拟点数');
INSERT INTO `battle_pay_entry_locale` VALUES (5,'zhCN','|cffa335ee熊猫人之谜代币（面值：05）|r','为熊猫人之谜 5.4.8 商城增加 5 点虚拟点数');
INSERT INTO `battle_pay_entry_locale` VALUES (6,'zhCN','|cffff8000熊猫人之谜代币（面值：10）|r','为熊猫人之谜 5.4.8 商城增加 10 点虚拟点数');
INSERT INTO `battle_pay_entry_locale` VALUES (7,'zhCN','|cff1eff001,000 金币|r','获得 1,000 金币。');
INSERT INTO `battle_pay_entry_locale` VALUES (8,'zhCN','|cff1eff005,000 金币|r','获得 5,000 金币。');
INSERT INTO `battle_pay_entry_locale` VALUES (9,'zhCN','|cff0070dd10,000 金币|r','获得 10,000 金币。');
INSERT INTO `battle_pay_entry_locale` VALUES (10,'zhCN','|cff0070dd30,000 金币|r','获得 30,000 金币。');
INSERT INTO `battle_pay_entry_locale` VALUES (11,'zhCN','|cffa335ee80,000 金币|r','获得 80,000 金币。');
INSERT INTO `battle_pay_entry_locale` VALUES (12,'zhCN','|cffff8000150,000 金币|r','获得 150,000 金币。');
INSERT INTO `battle_pay_entry_locale` VALUES (13,'zhCN','|cffff8000弗洛尔的无限抗性装备储藏箱|r','36 格背包\n箱底正在漏水，漏出的竟是眼泪……');
INSERT INTO `battle_pay_entry_locale` VALUES (14,'zhCN','|cffa335ee皇家背包|r','28 格背包');
INSERT INTO `battle_pay_entry_locale` VALUES (15,'zhCN','|cff0070dd钓鱼大师的渔具箱|r','36 格渔具箱');
INSERT INTO `battle_pay_entry_locale` VALUES (16,'zhCN','|cff0070dd异界背包|r','36 格附魔背包');
INSERT INTO `battle_pay_entry_locale` VALUES (17,'zhCN','|cff0070dd华贵丝绸宝石袋|r','36 格宝石背包');
INSERT INTO `battle_pay_entry_locale` VALUES (18,'zhCN','|cff1eff00海加尔远征背包|r','36 格草药背包');
INSERT INTO `battle_pay_entry_locale` VALUES (19,'zhCN','|cff0070dd源质工具箱|r','36 格工程学背包\n可能是有史以来最精良的工具箱，镶嵌着黄金纹饰。');
INSERT INTO `battle_pay_entry_locale` VALUES (20,'zhCN','|cff0070dd皇家抄写员挎包|r','36 格铭文背包');
INSERT INTO `battle_pay_entry_locale` VALUES (21,'zhCN','|cff0070dd三重加固采矿背包|r','36 格采矿背包');
INSERT INTO `battle_pay_entry_locale` VALUES (22,'zhCN','|cff0070dd华丽毛皮背包|r','36 格制皮背包');
INSERT INTO `battle_pay_entry_locale` VALUES (23,'zhCN','|cff0070dd幻象背包|r','26 格背包');
INSERT INTO `battle_pay_entry_locale` VALUES (24,'zhCN','|cff0070dd褴褛的妖术布背包|r','24 格背包\n由来自祖阿曼深处的碎布片缝制而成。');
INSERT INTO `battle_pay_entry_locale` VALUES (25,'zhCN','|cff0070dd冰川背包|r','22 格背包');
INSERT INTO `battle_pay_entry_locale` VALUES (26,'zhCN','|cff0070dd日光之触挎包|r','20 格背包');
INSERT INTO `battle_pay_entry_locale` VALUES (27,'zhCN','|cff0070dd无底背包|r','18 格背包');
INSERT INTO `battle_pay_entry_locale` VALUES (28,'zhCN','|cff1eff00旅行者的背包|r','16 格背包');
INSERT INTO `battle_pay_entry_locale` VALUES (29,'zhCN','熟练工的背包','14 格背包');
INSERT INTO `battle_pay_entry_locale` VALUES (30,'zhCN','大号背包','12 格背包');
INSERT INTO `battle_pay_entry_locale` VALUES (31,'zhCN','|cffa335ee白色骏马缰绳|r','地面坐骑');
INSERT INTO `battle_pay_entry_locale` VALUES (32,'zhCN','|cffa335ee霜毛山羊|r','地面坐骑');
INSERT INTO `battle_pay_entry_locale` VALUES (33,'zhCN','|cffa335ee黑色山羊|r','地面坐骑');
INSERT INTO `battle_pay_entry_locale` VALUES (34,'zhCN','|cffa335ee极地狼号角|r','地面坐骑');
INSERT INTO `battle_pay_entry_locale` VALUES (35,'zhCN','|cffa335ee红狼号角|r','地面坐骑');
INSERT INTO `battle_pay_entry_locale` VALUES (36,'zhCN','|cffa335ee青色科多兽|r','地面坐骑');
INSERT INTO `battle_pay_entry_locale` VALUES (37,'zhCN','|cffa335ee绿色科多兽|r','地面坐骑');
INSERT INTO `battle_pay_entry_locale` VALUES (38,'zhCN','|cffa335ee冰蓝色机械陆行鸟 A 型|r','地面坐骑');
INSERT INTO `battle_pay_entry_locale` VALUES (39,'zhCN','|cffa335ee白色机械陆行鸟 B 型|r','地面坐骑');
INSERT INTO `battle_pay_entry_locale` VALUES (40,'zhCN','|cffa335ee远古霜刃豹的缰绳|r','地面坐骑');
INSERT INTO `battle_pay_entry_locale` VALUES (41,'zhCN','|cffa335ee夜刃豹的缰绳|r','地面坐骑');
INSERT INTO `battle_pay_entry_locale` VALUES (42,'zhCN','|cffa335ee象牙迅猛龙哨子|r','地面坐骑');
INSERT INTO `battle_pay_entry_locale` VALUES (43,'zhCN','|cffa335ee斑纹红迅猛龙哨子|r','地面坐骑');
INSERT INTO `battle_pay_entry_locale` VALUES (44,'zhCN','|cffa335ee锈蚀始祖幼龙的缰绳|r','飞行坐骑');
INSERT INTO `battle_pay_entry_locale` VALUES (45,'zhCN','|cffa335ee铁缚始祖幼龙的缰绳|r','飞行坐骑');
INSERT INTO `battle_pay_entry_locale` VALUES (46,'zhCN','|cffa335ee浴血冰霜巨龙征服者的缰绳|r','飞行坐骑');
INSERT INTO `battle_pay_entry_locale` VALUES (47,'zhCN','|cffa335ee蓝色幼龙的缰绳|r','飞行坐骑');
INSERT INTO `battle_pay_entry_locale` VALUES (48,'zhCN','|cffa335ee冰封冰霜巨龙征服者的缰绳|r','飞行坐骑');
INSERT INTO `battle_pay_entry_locale` VALUES (49,'zhCN','|cffa335ee火山石龙的缰绳|r','飞行坐骑');
INSERT INTO `battle_pay_entry_locale` VALUES (50,'zhCN','|cffa335ee东风之龙的缰绳|r','飞行坐骑');
INSERT INTO `battle_pay_entry_locale` VALUES (51,'zhCN','|cffa335ee北风之龙的缰绳|r','飞行坐骑');
INSERT INTO `battle_pay_entry_locale` VALUES (52,'zhCN','|cffa335ee磷光石龙的缰绳|r','飞行坐骑');
INSERT INTO `battle_pay_entry_locale` VALUES (53,'zhCN','|cffa335ee玻璃石龙的缰绳|r','飞行坐骑');
INSERT INTO `battle_pay_entry_locale` VALUES (54,'zhCN','|cffa335ee暮光先驱者的缰绳|r','飞行坐骑');
INSERT INTO `battle_pay_entry_locale` VALUES (55,'zhCN','|cffa335ee迅捷白色陆行鸟|r','地面坐骑');
INSERT INTO `battle_pay_entry_locale` VALUES (56,'zhCN','|cffa335ee乌鸦领主的缰绳|r','地面坐骑');
INSERT INTO `battle_pay_entry_locale` VALUES (57,'zhCN','|cffa335ee瘟疫始祖幼龙的缰绳|r','飞行坐骑');
INSERT INTO `battle_pay_entry_locale` VALUES (58,'zhCN','|cffa335ee蓝色始祖幼龙的缰绳|r','飞行坐骑');
INSERT INTO `battle_pay_entry_locale` VALUES (59,'zhCN','|cffa335ee黑色始祖幼龙的缰绳|r','飞行坐骑');
INSERT INTO `battle_pay_entry_locale` VALUES (60,'zhCN','|cffa335ee红色始祖幼龙的缰绳|r','飞行坐骑');
INSERT INTO `battle_pay_entry_locale` VALUES (61,'zhCN','|cffa335ee腐化的米拉盖佐之卵|r','飞行坐骑');
INSERT INTO `battle_pay_entry_locale` VALUES (62,'zhCN','|cffa335ee迅捷祖利安黑豹|r','地面坐骑');
INSERT INTO `battle_pay_entry_locale` VALUES (63,'zhCN','|cffa335ee化石迅猛龙|r','地面坐骑');
INSERT INTO `battle_pay_entry_locale` VALUES (64,'zhCN','|cffa335ee装甲拉扎什迅猛龙|r','地面坐骑');
INSERT INTO `battle_pay_entry_locale` VALUES (65,'zhCN','|cffa335ee碧蓝灵翼幼龙的缰绳|r','飞行坐骑');
INSERT INTO `battle_pay_entry_locale` VALUES (66,'zhCN','|cffa335ee钴蓝灵翼幼龙的缰绳|r','飞行坐骑');
INSERT INTO `battle_pay_entry_locale` VALUES (67,'zhCN','|cffa335ee紫色灵翼幼龙的缰绳|r','飞行坐骑');
INSERT INTO `battle_pay_entry_locale` VALUES (68,'zhCN','|cffa335ee玛瑙灵翼幼龙的缰绳|r','飞行坐骑');
INSERT INTO `battle_pay_entry_locale` VALUES (69,'zhCN','|cffa335ee翠绿灵翼幼龙的缰绳|r','飞行坐骑');
INSERT INTO `battle_pay_entry_locale` VALUES (70,'zhCN','|cffa335ee紫罗兰灵翼幼龙的缰绳|r','飞行坐骑');
INSERT INTO `battle_pay_entry_locale` VALUES (71,'zhCN','|cffa335ee死亡军马的缰绳|r','地面坐骑');
INSERT INTO `battle_pay_entry_locale` VALUES (72,'zhCN','|cffa335ee暗色战塔布羊的缰绳|r','地面坐骑');
INSERT INTO `battle_pay_entry_locale` VALUES (73,'zhCN','|cffa335ee暗色骑乘塔布羊的缰绳|r','地面坐骑');
INSERT INTO `battle_pay_entry_locale` VALUES (74,'zhCN','|cffa335ee阿曼尼战熊|r','地面坐骑');
INSERT INTO `battle_pay_entry_locale` VALUES (75,'zhCN','|cffa335ee青铜幼龙的缰绳|r','飞行坐骑');
INSERT INTO `battle_pay_entry_locale` VALUES (76,'zhCN','|cffa335ee迷失始祖幼龙的缰绳|r','飞行坐骑');
INSERT INTO `battle_pay_entry_locale` VALUES (77,'zhCN','|cffa335ee绿色始祖幼龙的缰绳|r','飞行坐骑');
INSERT INTO `battle_pay_entry_locale` VALUES (78,'zhCN','|cffa335ee时沙之瓶|r','飞行坐骑');
INSERT INTO `battle_pay_entry_locale` VALUES (79,'zhCN','|cffa335ee机械师的摩托车|r','地面坐骑');
INSERT INTO `battle_pay_entry_locale` VALUES (80,'zhCN','|cffa335ee机械路霸|r','地面坐骑');
INSERT INTO `battle_pay_entry_locale` VALUES (81,'zhCN','|cffa335ee白色北极熊的缰绳|r','地面坐骑');
INSERT INTO `battle_pay_entry_locale` VALUES (82,'zhCN','|cffa335ee毒皮暴掠龙哨子|r','地面坐骑');
INSERT INTO `battle_pay_entry_locale` VALUES (84,'zhCN','|cffa335ee帕罗米诺马缰绳|r','地面坐骑');
INSERT INTO `battle_pay_entry_locale` VALUES (85,'zhCN','|cffa335ee魔法灵龙|r','飞行坐骑');
INSERT INTO `battle_pay_entry_locale` VALUES (86,'zhCN','|cffa335ee帝王魁麟|r','飞行坐骑');
INSERT INTO `battle_pay_entry_locale` VALUES (87,'zhCN','|cffa335ee迅捷风驹|r','飞行坐骑');
INSERT INTO `battle_pay_entry_locale` VALUES (88,'zhCN','|cffa335ee迅捷拉扎什迅猛龙|r','地面坐骑');
INSERT INTO `battle_pay_entry_locale` VALUES (89,'zhCN','|cffa335ee白色毛绒犀牛|r','地面坐骑');
INSERT INTO `battle_pay_entry_locale` VALUES (90,'zhCN','|cffa335eeX-53型观光火箭|r','飞行坐骑');
INSERT INTO `battle_pay_entry_locale` VALUES (91,'zhCN','|cffa335ee专业技能提升|r','可将任意一门专业技能直接提升至 600 点。');
INSERT INTO `battle_pay_entry_locale` VALUES (92,'zhCN','|cff0070dd专业小提升|r','可将任意一门专业技能提升至当前可达到的最高等级（75、150、225、300、375、450、525 或 600 点）。');
INSERT INTO `battle_pay_entry_locale` VALUES (93,'zhCN','|cffffd700直升 90 级|r','每位英雄的一生中都会经历艰难时刻，有时一切都陷入停滞，急需新的动力。这项服务可将你的一名角色一次性提升至 90 级。你的英雄将立刻登上新的高度，并马上投身前线战斗。');
INSERT INTO `battle_pay_entry_locale` VALUES (94,'zhCN','|cffffd700角色改名|r','你不必一辈子都顶着同一个名字。也许是厌倦了被人追着要签名（或者追着打你），也许是你想到了一个更好的名字。无论如何，新名字，新人生！');
INSERT INTO `battle_pay_entry_locale` VALUES (95,'zhCN','|cffffd700阵营转换|r','「叛徒！……」是啊，喊出这种话很容易。你原阵营的盟友大概不会高兴看到你离开。但说真的，你到底欠他们什么？也许是时候看看别人过得怎么样了？也许你在那边本来就有朋友！谁知道呢，说不定正如大家所说，「史诗装备」在别处真的更紫……阵营转换包含一次种族更换，让你更容易融入新盟友的行列。');
INSERT INTO `battle_pay_entry_locale` VALUES (96,'zhCN','|cffffd700种族转换|r','基因是残酷的。试试一辈子都是绿色，或者蓝色，或者紫色，还要机智敏锐。有时仅仅改变外表是不够的，需要采取更彻底的措施：完全更换种族！');
INSERT INTO `battle_pay_entry_locale` VALUES (97,'zhCN','|cffffd700外观定制|r','万物皆流转，万物皆变幻。人、发型、利率……如果你厌倦了角色的模样，又不想总是戴着压低头盔面罩四处走动，那么这项服务正合你意。现实生活中不也一样嘛……！你可以彻底改变角色的外观，甚至还可以更改性别。');
INSERT INTO `battle_pay_entry_locale` VALUES (98,'zhCN','|cffa335ee1000 荣誉点数|r','获得 1000 点荣誉点数');
INSERT INTO `battle_pay_entry_locale` VALUES (99,'zhCN','|cffa335ee1000 正义点数|r','获得 1000 点正义点数');
INSERT INTO `battle_pay_entry_locale` VALUES (100,'zhCN','|cffa335ee1000 勇气点数|r','获得 1000 点勇气点数');
INSERT INTO `battle_pay_entry_locale` VALUES (101,'zhCN','|cffa335ee1000 征服点数|r','获得 1000 点征服点数');
INSERT INTO `battle_pay_entry_locale` VALUES (102,'zhCN','|cff0070dd远古知识药剂|r','从瓶子里隐约可以听到低语声。');
INSERT INTO `battle_pay_entry_locale` VALUES (103,'zhCN','|cff0070dd恐惧雏龙|r','促销宠物');
INSERT INTO `battle_pay_entry_locale` VALUES (104,'zhCN','|cff0070dd宝藏地精的背包|r','促销宠物');
INSERT INTO `battle_pay_entry_locale` VALUES (105,'zhCN','|cff0070dd香蕉护符|r','促销宠物');
INSERT INTO `battle_pay_entry_locale` VALUES (106,'zhCN','|cff0070dd白色鱼人卵|r','促销宠物');
INSERT INTO `battle_pay_entry_locale` VALUES (107,'zhCN','|cff0070dd幸运钱币|r','促销宠物');
INSERT INTO `battle_pay_entry_locale` VALUES (108,'zhCN','|cff0070dd龙风筝|r','促销宠物');
INSERT INTO `battle_pay_entry_locale` VALUES (109,'zhCN','|cff0070dd橙色鱼人卵|r','促销宠物');
INSERT INTO `battle_pay_entry_locale` VALUES (110,'zhCN','|cff0070dd毒爆虫|r','促销宠物');
INSERT INTO `battle_pay_entry_locale` VALUES (111,'zhCN','|cff1eff00粉色鱼人卵|r','促销宠物');
INSERT INTO `battle_pay_entry_locale` VALUES (112,'zhCN','|cff0070dd双足飞龙幼崽|r','促销宠物');
INSERT INTO `battle_pay_entry_locale` VALUES (113,'zhCN','|cffa335ee角鹰兽幼崽|r','促销宠物');
INSERT INTO `battle_pay_entry_locale` VALUES (114,'zhCN','|cff0070dd塞纳里奥幼雏|r','促销宠物');
INSERT INTO `battle_pay_entry_locale` VALUES (115,'zhCN','|cff0070dd守护者幼崽|r','促销宠物');
INSERT INTO `battle_pay_entry_locale` VALUES (116,'zhCN','|cff0070dd夜刃豹幼崽|r','促销宠物');
INSERT INTO `battle_pay_entry_locale` VALUES (117,'zhCN','|cff0070dd熊猫项圈|r','促销宠物');
INSERT INTO `battle_pay_entry_locale` VALUES (118,'zhCN','|cffffffff奥妮克希亚的雏龙|r','促销宠物');
INSERT INTO `battle_pay_entry_locale` VALUES (119,'zhCN','|cff0070dd黄金奖章|r','促销宠物');
INSERT INTO `battle_pay_entry_locale` VALUES (120,'zhCN','|cff0070dd参赛者纪念品|r','促销宠物');
INSERT INTO `battle_pay_entry_locale` VALUES (121,'zhCN','|cff0070dd守护巨龙之魂|r','促销宠物');
INSERT INTO `battle_pay_entry_locale` VALUES (122,'zhCN','|cff0070dd跳虫牵绳|r','促销宠物');
INSERT INTO `battle_pay_entry_locale` VALUES (123,'zhCN','|cff0070dd金猪硬币|r','促销宠物');
INSERT INTO `battle_pay_entry_locale` VALUES (124,'zhCN','|cff0070dd迷你托尔|r','促销宠物');
INSERT INTO `battle_pay_entry_locale` VALUES (125,'zhCN','|cffa335ee海象人风筝|r','促销宠物');
INSERT INTO `battle_pay_entry_locale` VALUES (126,'zhCN','|cff0070dd迷你护命匣|r','促销宠物');
INSERT INTO `battle_pay_entry_locale` VALUES (127,'zhCN','|cff0070dd幸运魁麟幼崽|r','促销宠物');
INSERT INTO `battle_pay_entry_locale` VALUES (128,'zhCN','|cff0070dd迪亚波罗之石|r','促销宠物');
INSERT INTO `battle_pay_entry_locale` VALUES (129,'zhCN','|cff0070dd泰瑞尔的剑柄|r','促销宠物');
INSERT INTO `battle_pay_entry_locale` VALUES (130,'zhCN','|cff0070dd未孵化的冰寒先生|r','促销宠物');
INSERT INTO `battle_pay_entry_locale` VALUES (131,'zhCN','|cff0070dd霜霜的项圈|r','促销宠物');
INSERT INTO `battle_pay_entry_locale` VALUES (132,'zhCN','|cff0070dd莫奇的小灵魂石|r','促销宠物');
INSERT INTO `battle_pay_entry_locale` VALUES (133,'zhCN','|cff0070dd穆卡洛特的连枷|r','促销宠物');
INSERT INTO `battle_pay_entry_locale` VALUES (134,'zhCN','|cff0070dd熊猫人武僧|r','促销宠物');
INSERT INTO `battle_pay_entry_locale` VALUES (135,'zhCN','|cff0070dd阵风魔典|r','促销宠物');
INSERT INTO `battle_pay_entry_locale` VALUES (136,'zhCN','|cff0070dd沉重的鱼人卵|r','促销宠物');
INSERT INTO `battle_pay_entry_locale` VALUES (137,'zhCN','|cff0070dd幽灵虎幼崽|r','促销宠物');
INSERT INTO `battle_pay_entry_locale` VALUES (138,'zhCN','|cff0070dd迷你拉格纳罗斯|r','促销宠物');
INSERT INTO `battle_pay_entry_locale` VALUES (139,'zhCN','|cff0070dd迷你 XT|r','促销宠物');
INSERT INTO `battle_pay_entry_locale` VALUES (140,'zhCN','|cff0070dd阴燃的鱼人卵|r','促销宠物');
INSERT INTO `battle_pay_entry_locale` VALUES (141,'zhCN','|cff0070dd迷你死亡之翼|r','促销宠物');
INSERT INTO `battle_pay_entry_locale` VALUES (142,'zhCN','|cff0070dd巫毒萨满之矛|r','促销宠物');
INSERT INTO `battle_pay_entry_locale` VALUES (143,'zhCN','|cff0070dd绽放古树|r','促销宠物');
INSERT INTO `battle_pay_entry_locale` VALUES (144,'zhCN','|cff0070dd奥特兰克白兰地|r','促销宠物');
INSERT INTO `battle_pay_entry_locale` VALUES (145,'zhCN','|cff0070dd熔火犬幼崽|r','促销宠物');
INSERT INTO `battle_pay_entry_locale` VALUES (146,'zhCN','|cff0070dd灵魂商人的信标|r','促销宠物');
INSERT INTO `battle_pay_entry_locale` VALUES (147,'zhCN','|cffffffff北极熊项圈|r','促销宠物');
INSERT INTO `battle_pay_entry_locale` VALUES (148,'zhCN','|cff0070dd火箭鸡|r','促销宠物');
INSERT INTO `battle_pay_entry_locale` VALUES (149,'zhCN','|cff0070dd银猪硬币|r','促销宠物');
INSERT INTO `battle_pay_entry_locale` VALUES (150,'zhCN','|cff0070dd紫色河豚|r','促销宠物');
INSERT INTO `battle_pay_entry_locale` VALUES (151,'zhCN','|cffa335ee翡翠角鹰兽|r','飞行坐骑');
INSERT INTO `battle_pay_entry_locale` VALUES (152,'zhCN','|cffa335ee夜翼之心|r','飞行坐骑');
INSERT INTO `battle_pay_entry_locale` VALUES (153,'zhCN','|cffa335ee炉石战马|r','飞行坐骑');
INSERT INTO `battle_pay_entry_locale` VALUES (154,'zhCN','|cffa335ee恐惧渡鸦的缰绳|r','飞行坐骑');
INSERT INTO `battle_pay_entry_locale` VALUES (155,'zhCN','|cffa335ee泰瑞尔的战马|r','飞行坐骑');
INSERT INTO `battle_pay_entry_locale` VALUES (156,'zhCN','|cffa335ee装甲血翼|r','飞行坐骑');
INSERT INTO `battle_pay_entry_locale` VALUES (157,'zhCN','|cffa335ee守护巨龙之心|r','飞行坐骑');
INSERT INTO `battle_pay_entry_locale` VALUES (158,'zhCN','|cffa335ee铁甲掠天者|r','飞行坐骑');
INSERT INTO `battle_pay_entry_locale` VALUES (159,'zhCN','|cffa335ee带翼守护者|r','飞行坐骑');
INSERT INTO `battle_pay_entry_locale` VALUES (160,'zhCN','|cffa335ee迅捷幽灵虎的缰绳|r','地面坐骑');
INSERT INTO `battle_pay_entry_locale` VALUES (161,'zhCN','|cffa335ee战争铸造梦魇|r','飞行坐骑');
INSERT INTO `battle_pay_entry_locale` VALUES (162,'zhCN','|cffa335ee魔法公鸡蛋|r','地面坐骑');
INSERT INTO `battle_pay_entry_locale` VALUES (163,'zhCN','|cffa335ee迅捷斑马|r','地面坐骑');
INSERT INTO `battle_pay_entry_locale` VALUES (164,'zhCN','|cffa335ee黑暗凤凰的缰绳|r','飞行坐骑');
INSERT INTO `battle_pay_entry_locale` VALUES (165,'zhCN','|cffa335ee狞笑掠夺者|r','飞行坐骑');
INSERT INTO `battle_pay_entry_locale` VALUES (166,'zhCN','|cffa335ee风暴乌鸦|r','飞行坐骑');
INSERT INTO `battle_pay_entry_locale` VALUES (167,'zhCN','|cffa335ee星界战马|r','飞行坐骑');
INSERT INTO `battle_pay_entry_locale` VALUES (168,'zhCN','|cffffe4b5远古血月披风|r','背部');
INSERT INTO `battle_pay_entry_locale` VALUES (169,'zhCN','|cffffe4b5黑色男爵的传承披风|r','背部');
INSERT INTO `battle_pay_entry_locale` VALUES (170,'zhCN','|cffffe4b5撕裂的沙尘暴披风|r','背部');
INSERT INTO `battle_pay_entry_locale` VALUES (171,'zhCN','|cffffe4b5破旧的石肤石像鬼披风|r','背部');
/*!40000 ALTER TABLE `battle_pay_entry_locale` ENABLE KEYS */;
UNLOCK TABLES;
/*!40103 SET TIME_ZONE=@OLD_TIME_ZONE */;

/*!40101 SET SQL_MODE=@OLD_SQL_MODE */;
/*!40014 SET FOREIGN_KEY_CHECKS=@OLD_FOREIGN_KEY_CHECKS */;
/*!40014 SET UNIQUE_CHECKS=@OLD_UNIQUE_CHECKS */;
/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
/*!40111 SET SQL_NOTES=@OLD_SQL_NOTES */;

-- Dump completed on 2026-12-29 18:09:15
