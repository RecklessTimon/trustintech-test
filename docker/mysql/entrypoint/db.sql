/*M!999999\- enable the sandbox mode */ 
-- MariaDB dump 10.19-12.2.2-MariaDB, for debian-linux-gnu (x86_64)
--
-- Host: 127.0.0.1    Database: app
-- ------------------------------------------------------
-- Server version	12.2.2-MariaDB-ubu2404

/*!40101 SET @OLD_CHARACTER_SET_CLIENT=@@CHARACTER_SET_CLIENT */;
/*!40101 SET @OLD_CHARACTER_SET_RESULTS=@@CHARACTER_SET_RESULTS */;
/*!40101 SET @OLD_COLLATION_CONNECTION=@@COLLATION_CONNECTION */;
/*!40101 SET NAMES cp1251 */;
/*!40103 SET @OLD_TIME_ZONE=@@TIME_ZONE */;
/*!40103 SET TIME_ZONE='+00:00' */;
/*!40014 SET @OLD_UNIQUE_CHECKS=@@UNIQUE_CHECKS, UNIQUE_CHECKS=0 */;
/*!40014 SET @OLD_FOREIGN_KEY_CHECKS=@@FOREIGN_KEY_CHECKS, FOREIGN_KEY_CHECKS=0 */;
/*!40101 SET @OLD_SQL_MODE=@@SQL_MODE, SQL_MODE='NO_AUTO_VALUE_ON_ZERO' */;
/*M!100616 SET @OLD_NOTE_VERBOSITY=@@NOTE_VERBOSITY, NOTE_VERBOSITY=0 */;

--
-- Table structure for table `base_contr_kurator`
--

DROP TABLE IF EXISTS `base_contr_kurator`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = cp1251 */;
CREATE TABLE `base_contr_kurator` (
  `id` int(11) unsigned NOT NULL AUTO_INCREMENT,
  `visible_mainlist` tinyint(1) unsigned DEFAULT NULL,
  `fio` varchar(255) DEFAULT NULL,
  `spec` varchar(255) DEFAULT NULL,
  `spec_date` date DEFAULT NULL,
  `name` varchar(255) DEFAULT NULL,
  PRIMARY KEY (`id`),
  KEY `base_contr_kurator_visible_mainlist_index` (`visible_mainlist`)
) ENGINE=InnoDB AUTO_INCREMENT=5 DEFAULT CHARSET=cp1251 COLLATE=cp1251_general_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `base_contr_kurator`
--

SET @OLD_AUTOCOMMIT=@@AUTOCOMMIT, @@AUTOCOMMIT=0;
LOCK TABLES `base_contr_kurator` WRITE;
/*!40000 ALTER TABLE `base_contr_kurator` DISABLE KEYS */;
INSERT INTO `base_contr_kurator` VALUES
(1,1,'Наумова МВ','Наумова МВ','2021-01-01','SCP scince'),
(2,1,'Байдавлетова ГВ','',NULL,'Markes'),
(3,1,'Заплетин МВ','',NULL,'Sartorius'),
(4,1,'Балан ГГ','',NULL,'Miele');
/*!40000 ALTER TABLE `base_contr_kurator` ENABLE KEYS */;
UNLOCK TABLES;
COMMIT;
SET AUTOCOMMIT=@OLD_AUTOCOMMIT;

--
-- Table structure for table `base_contr_kurator_prod`
--

DROP TABLE IF EXISTS `base_contr_kurator_prod`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = cp1251 */;
CREATE TABLE `base_contr_kurator_prod` (
  `id` int(11) unsigned NOT NULL AUTO_INCREMENT,
  `id_firma` int(11) unsigned DEFAULT NULL,
  `visible` tinyint(1) unsigned DEFAULT NULL,
  `name` varchar(255) DEFAULT NULL,
  PRIMARY KEY (`id`),
  KEY `base_contr_kurator_prod_visible_index` (`visible`),
  KEY `base_contr_kurator_prod_base_contr_kurator_id_fk` (`id_firma`),
  CONSTRAINT `base_contr_kurator_prod_base_contr_kurator_id_fk` FOREIGN KEY (`id_firma`) REFERENCES `base_contr_kurator` (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=10 DEFAULT CHARSET=cp1251 COLLATE=cp1251_general_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `base_contr_kurator_prod`
--

SET @OLD_AUTOCOMMIT=@@AUTOCOMMIT, @@AUTOCOMMIT=0;
LOCK TABLES `base_contr_kurator_prod` WRITE;
/*!40000 ALTER TABLE `base_contr_kurator_prod` DISABLE KEYS */;
INSERT INTO `base_contr_kurator_prod` VALUES
(1,1,1,'Test 1'),
(2,2,1,'Test 2'),
(3,2,1,'Test 3'),
(4,2,1,'Test 4'),
(5,3,1,'Test 5'),
(6,3,0,'Test 6'),
(7,3,1,'Test 7'),
(8,3,1,'Test 8'),
(9,2,NULL,'Test 9');
/*!40000 ALTER TABLE `base_contr_kurator_prod` ENABLE KEYS */;
UNLOCK TABLES;
COMMIT;
SET AUTOCOMMIT=@OLD_AUTOCOMMIT;
/*!40103 SET TIME_ZONE=@OLD_TIME_ZONE */;

/*!40101 SET SQL_MODE=@OLD_SQL_MODE */;
/*!40014 SET FOREIGN_KEY_CHECKS=@OLD_FOREIGN_KEY_CHECKS */;
/*!40014 SET UNIQUE_CHECKS=@OLD_UNIQUE_CHECKS */;
/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
/*M!100616 SET NOTE_VERBOSITY=@OLD_NOTE_VERBOSITY */;

-- Dump completed on 2026-03-28  0:14:01
