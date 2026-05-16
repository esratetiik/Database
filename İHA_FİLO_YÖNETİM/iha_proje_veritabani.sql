CREATE DATABASE  IF NOT EXISTS `iha_filo_yonetimi` /*!40100 DEFAULT CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci */ /*!80016 DEFAULT ENCRYPTION='N' */;
USE `iha_filo_yonetimi`;
-- MySQL dump 10.13  Distrib 8.0.45, for Win64 (x86_64)
--
-- Host: localhost    Database: iha_filo_yonetimi
-- ------------------------------------------------------
-- Server version	8.0.45

/*!40101 SET @OLD_CHARACTER_SET_CLIENT=@@CHARACTER_SET_CLIENT */;
/*!40101 SET @OLD_CHARACTER_SET_RESULTS=@@CHARACTER_SET_RESULTS */;
/*!40101 SET @OLD_COLLATION_CONNECTION=@@COLLATION_CONNECTION */;
/*!50503 SET NAMES utf8 */;
/*!40103 SET @OLD_TIME_ZONE=@@TIME_ZONE */;
/*!40103 SET TIME_ZONE='+00:00' */;
/*!40014 SET @OLD_UNIQUE_CHECKS=@@UNIQUE_CHECKS, UNIQUE_CHECKS=0 */;
/*!40014 SET @OLD_FOREIGN_KEY_CHECKS=@@FOREIGN_KEY_CHECKS, FOREIGN_KEY_CHECKS=0 */;
/*!40101 SET @OLD_SQL_MODE=@@SQL_MODE, SQL_MODE='NO_AUTO_VALUE_ON_ZERO' */;
/*!40111 SET @OLD_SQL_NOTES=@@SQL_NOTES, SQL_NOTES=0 */;

--
-- Table structure for table `bakim_kayitlari`
--

DROP TABLE IF EXISTS `bakim_kayitlari`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `bakim_kayitlari` (
  `bakim_id` int NOT NULL AUTO_INCREMENT,
  `iha_id` int NOT NULL,
  `muhendis_id` int NOT NULL,
  `bakim_tarihi` date NOT NULL,
  `yapilan_islem` text NOT NULL,
  `degisen_parca_kodu` varchar(100) DEFAULT NULL,
  PRIMARY KEY (`bakim_id`),
  KEY `iha_id` (`iha_id`),
  KEY `muhendis_id` (`muhendis_id`),
  CONSTRAINT `bakim_kayitlari_ibfk_1` FOREIGN KEY (`iha_id`) REFERENCES `iha` (`iha_id`) ON DELETE CASCADE,
  CONSTRAINT `bakim_kayitlari_ibfk_2` FOREIGN KEY (`muhendis_id`) REFERENCES `personel` (`personel_id`) ON DELETE RESTRICT
) ENGINE=InnoDB AUTO_INCREMENT=3 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `bakim_kayitlari`
--

LOCK TABLES `bakim_kayitlari` WRITE;
/*!40000 ALTER TABLE `bakim_kayitlari` DISABLE KEYS */;
INSERT INTO `bakim_kayitlari` VALUES (1,3,3,'2026-04-20','Motor periyodik bakimi yapildi, yag filtresi degisti.','FLT-099X'),(2,1,3,'2026-04-25','Pervane hasar kontrolu ve degisimi','PRV-001');
/*!40000 ALTER TABLE `bakim_kayitlari` ENABLE KEYS */;
UNLOCK TABLES;
/*!50003 SET @saved_cs_client      = @@character_set_client */ ;
/*!50003 SET @saved_cs_results     = @@character_set_results */ ;
/*!50003 SET @saved_col_connection = @@collation_connection */ ;
/*!50003 SET character_set_client  = utf8mb4 */ ;
/*!50003 SET character_set_results = utf8mb4 */ ;
/*!50003 SET collation_connection  = utf8mb4_0900_ai_ci */ ;
/*!50003 SET @saved_sql_mode       = @@sql_mode */ ;
/*!50003 SET sql_mode              = 'ONLY_FULL_GROUP_BY,STRICT_TRANS_TABLES,NO_ZERO_IN_DATE,NO_ZERO_DATE,ERROR_FOR_DIVISION_BY_ZERO,NO_ENGINE_SUBSTITUTION' */ ;
DELIMITER ;;
/*!50003 CREATE*/ /*!50017 DEFINER=`root`@`localhost`*/ /*!50003 TRIGGER `iha_bakim_durumu_guncelle` AFTER INSERT ON `bakim_kayitlari` FOR EACH ROW BEGIN
        -- NEW.iha_id ifadesi, Bakim_Kayitlari tablosuna az önce eklenen taptaze satırdaki iha_id'yi yakalar.
        UPDATE IHA 
        SET durum = 'Bakimda' 
        WHERE iha_id = NEW.iha_id;
    END */;;
DELIMITER ;
/*!50003 SET sql_mode              = @saved_sql_mode */ ;
/*!50003 SET character_set_client  = @saved_cs_client */ ;
/*!50003 SET character_set_results = @saved_cs_results */ ;
/*!50003 SET collation_connection  = @saved_col_connection */ ;

--
-- Temporary view structure for view `filo_bakim_tarihcesi`
--

DROP TABLE IF EXISTS `filo_bakim_tarihcesi`;
/*!50001 DROP VIEW IF EXISTS `filo_bakim_tarihcesi`*/;
SET @saved_cs_client     = @@character_set_client;
/*!50503 SET character_set_client = utf8mb4 */;
/*!50001 CREATE VIEW `filo_bakim_tarihcesi` AS SELECT 
 1 AS `kuyruk_no`,
 1 AS `model`,
 1 AS `bakim_yapan_muhendis`,
 1 AS `bakim_tarihi`,
 1 AS `yapilan_islem`,
 1 AS `degisen_parca_kodu`*/;
SET character_set_client = @saved_cs_client;

--
-- Table structure for table `gorev`
--

DROP TABLE IF EXISTS `gorev`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `gorev` (
  `gorev_id` int NOT NULL AUTO_INCREMENT,
  `iha_id` int NOT NULL,
  `sorumlu_pilot_id` int NOT NULL,
  `gorev_tipi` enum('Kesif','Gozlem','Taarruz','Test') NOT NULL,
  `kalkis_zamani` datetime DEFAULT NULL,
  `inis_zamani` datetime DEFAULT NULL,
  PRIMARY KEY (`gorev_id`),
  KEY `iha_id` (`iha_id`),
  KEY `sorumlu_pilot_id` (`sorumlu_pilot_id`),
  CONSTRAINT `gorev_ibfk_1` FOREIGN KEY (`iha_id`) REFERENCES `iha` (`iha_id`) ON DELETE RESTRICT,
  CONSTRAINT `gorev_ibfk_2` FOREIGN KEY (`sorumlu_pilot_id`) REFERENCES `personel` (`personel_id`) ON DELETE RESTRICT
) ENGINE=InnoDB AUTO_INCREMENT=5 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `gorev`
--

LOCK TABLES `gorev` WRITE;
/*!40000 ALTER TABLE `gorev` DISABLE KEYS */;
INSERT INTO `gorev` VALUES (1,1,1,'Kesif','2026-04-22 08:00:00','2026-04-22 14:30:00'),(2,5,17,'Kesif','2026-04-20 08:00:00','2026-04-20 14:30:00'),(3,6,20,'Taarruz','2026-04-22 22:00:00','2026-04-23 04:15:00'),(4,8,17,'Test','2026-04-25 10:00:00',NULL);
/*!40000 ALTER TABLE `gorev` ENABLE KEYS */;
UNLOCK TABLES;
/*!50003 SET @saved_cs_client      = @@character_set_client */ ;
/*!50003 SET @saved_cs_results     = @@character_set_results */ ;
/*!50003 SET @saved_col_connection = @@collation_connection */ ;
/*!50003 SET character_set_client  = utf8mb4 */ ;
/*!50003 SET character_set_results = utf8mb4 */ ;
/*!50003 SET collation_connection  = utf8mb4_0900_ai_ci */ ;
/*!50003 SET @saved_sql_mode       = @@sql_mode */ ;
/*!50003 SET sql_mode              = 'ONLY_FULL_GROUP_BY,STRICT_TRANS_TABLES,NO_ZERO_IN_DATE,NO_ZERO_DATE,ERROR_FOR_DIVISION_BY_ZERO,NO_ENGINE_SUBSTITUTION' */ ;
DELIMITER ;;
/*!50003 CREATE*/ /*!50017 DEFINER=`root`@`localhost`*/ /*!50003 TRIGGER `gorev_atama_guvenlik_kontrolu` BEFORE INSERT ON `gorev` FOR EACH ROW BEGIN
    DECLARE mevcut_durum VARCHAR(20);
    
    
    SELECT durum INTO mevcut_durum FROM IHA WHERE iha_id = NEW.iha_id;
    

    IF mevcut_durum = 'Bakimda' THEN
        SIGNAL SQLSTATE '45000' 
        SET MESSAGE_TEXT = 'KRITIK HATA: Bakimda olan bir IHA operasyonel goreve atanamaz!';
    END IF;
END */;;
DELIMITER ;
/*!50003 SET sql_mode              = @saved_sql_mode */ ;
/*!50003 SET character_set_client  = @saved_cs_client */ ;
/*!50003 SET character_set_results = @saved_cs_results */ ;
/*!50003 SET collation_connection  = @saved_col_connection */ ;

--
-- Table structure for table `iha`
--

DROP TABLE IF EXISTS `iha`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `iha` (
  `iha_id` int NOT NULL AUTO_INCREMENT,
  `kuyruk_no` varchar(50) NOT NULL,
  `model` varchar(100) NOT NULL,
  `durum` enum('Aktif','Gorevde','Bakimda','Hangarda') DEFAULT 'Hangarda',
  `toplam_ucus_saati` float DEFAULT '0',
  PRIMARY KEY (`iha_id`),
  UNIQUE KEY `kuyruk_no` (`kuyruk_no`)
) ENGINE=InnoDB AUTO_INCREMENT=9 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `iha`
--

LOCK TABLES `iha` WRITE;
/*!40000 ALTER TABLE `iha` DISABLE KEYS */;
INSERT INTO `iha` VALUES (1,'TB2-145','Bayraktar TB2','Bakimda',1250.5),(2,'ANK-012','Anka','Hangarda',840),(3,'AKN-001','Akinci','Bakimda',320.5),(5,'ANKA-001','TUSAŞ Anka','Aktif',450),(6,'AKN-023','Bayraktar Akıncı','Gorevde',1200),(7,'TB2-146','Bayraktar TB2','Hangarda',85),(8,'AKS-005','TUSAŞ Aksungur','Aktif',320);
/*!40000 ALTER TABLE `iha` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Temporary view structure for view `komuta_merkezi_ekrani`
--

DROP TABLE IF EXISTS `komuta_merkezi_ekrani`;
/*!50001 DROP VIEW IF EXISTS `komuta_merkezi_ekrani`*/;
SET @saved_cs_client     = @@character_set_client;
/*!50503 SET character_set_client = utf8mb4 */;
/*!50001 CREATE VIEW `komuta_merkezi_ekrani` AS SELECT 
 1 AS `gorev_id`,
 1 AS `kuyruk_no`,
 1 AS `model`,
 1 AS `sorumlu_pilot`,
 1 AS `gorev_tipi`,
 1 AS `kalkis_zamani`*/;
SET character_set_client = @saved_cs_client;

--
-- Table structure for table `personel`
--

DROP TABLE IF EXISTS `personel`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `personel` (
  `personel_id` int NOT NULL AUTO_INCREMENT,
  `ad_soyad` varchar(150) NOT NULL,
  `rol` varchar(50) DEFAULT NULL,
  `sertifika_no` varchar(100) NOT NULL,
  PRIMARY KEY (`personel_id`),
  UNIQUE KEY `sertifika_no` (`sertifika_no`)
) ENGINE=InnoDB AUTO_INCREMENT=22 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `personel`
--

LOCK TABLES `personel` WRITE;
/*!40000 ALTER TABLE `personel` DISABLE KEYS */;
INSERT INTO `personel` VALUES (1,'Ahmet Yilmaz','Pilot','PLT-99812'),(2,'Ayse Kaya','Yük Operatörü','FYO-44512'),(3,'Mehmet Demir','Bakim Muhendisi','MHD-11234'),(17,'Mehmet Demir','Pilot','PLT-10023'),(18,'Zeynep Çelik','Yük Operatörü','FYO-20045'),(19,'Burak Tunç','Bakım Mühendisi','BKM-30012'),(20,'Elif Şahin','Pilot','PLT-10088'),(21,'Esra Tetik','Mühendis','EST-3530');
/*!40000 ALTER TABLE `personel` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `tespit_edilen_hedefler`
--

DROP TABLE IF EXISTS `tespit_edilen_hedefler`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `tespit_edilen_hedefler` (
  `tespit_id` bigint NOT NULL AUTO_INCREMENT,
  `telemetri_id` bigint NOT NULL,
  `hedef_sinifi` varchar(100) NOT NULL,
  `guven_skoru` float DEFAULT NULL,
  `bounding_box` varchar(255) NOT NULL,
  PRIMARY KEY (`tespit_id`),
  KEY `telemetri_id` (`telemetri_id`),
  CONSTRAINT `tespit_edilen_hedefler_ibfk_1` FOREIGN KEY (`telemetri_id`) REFERENCES `ucus_telemetri` (`telemetri_id`) ON DELETE CASCADE,
  CONSTRAINT `tespit_edilen_hedefler_chk_1` CHECK ((`guven_skoru` between 0 and 1))
) ENGINE=InnoDB AUTO_INCREMENT=3 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `tespit_edilen_hedefler`
--

LOCK TABLES `tespit_edilen_hedefler` WRITE;
/*!40000 ALTER TABLE `tespit_edilen_hedefler` DISABLE KEYS */;
INSERT INTO `tespit_edilen_hedefler` VALUES (1,2,'Zirhli Arac',0.92,'[150, 80, 250, 190]'),(2,2,'Personel',0.78,'[300, 120, 320, 180]');
/*!40000 ALTER TABLE `tespit_edilen_hedefler` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `ucus_telemetri`
--

DROP TABLE IF EXISTS `ucus_telemetri`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `ucus_telemetri` (
  `telemetri_id` bigint NOT NULL AUTO_INCREMENT,
  `gorev_id` int NOT NULL,
  `zaman_damgasi` timestamp NULL DEFAULT CURRENT_TIMESTAMP,
  `enlem` decimal(10,8) NOT NULL,
  `boylam` decimal(11,8) NOT NULL,
  `irtifa_metre` float NOT NULL,
  `hiz_knot` float NOT NULL,
  `batarya_yuzdesi` tinyint DEFAULT NULL,
  PRIMARY KEY (`telemetri_id`),
  KEY `idx_gorev_zaman` (`gorev_id`,`zaman_damgasi`),
  CONSTRAINT `ucus_telemetri_ibfk_1` FOREIGN KEY (`gorev_id`) REFERENCES `gorev` (`gorev_id`) ON DELETE CASCADE,
  CONSTRAINT `ucus_telemetri_chk_1` CHECK ((`batarya_yuzdesi` between 0 and 100))
) ENGINE=InnoDB AUTO_INCREMENT=8 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `ucus_telemetri`
--

LOCK TABLES `ucus_telemetri` WRITE;
/*!40000 ALTER TABLE `ucus_telemetri` DISABLE KEYS */;
INSERT INTO `ucus_telemetri` VALUES (1,1,'2026-04-22 06:15:00',39.92077000,32.85411000,4500.5,110.2,85),(2,1,'2026-04-22 06:15:01',39.92080000,32.85420000,4501,110.5,85),(3,1,'2026-04-22 06:15:02',39.92085000,32.85435000,4500.8,111,84),(4,1,'2026-04-20 06:15:00',37.12340000,42.56780000,15000,110,85),(5,1,'2026-04-20 07:30:00',37.15000000,42.60000000,15500,115,70),(6,3,'2026-04-22 20:45:00',36.80000000,38.20000000,25000,180,60),(7,4,'2026-04-25 08:00:00',39.92000000,32.85000000,10000,90,95);
/*!40000 ALTER TABLE `ucus_telemetri` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Dumping routines for database 'iha_filo_yonetimi'
--

--
-- Final view structure for view `filo_bakim_tarihcesi`
--

/*!50001 DROP VIEW IF EXISTS `filo_bakim_tarihcesi`*/;
/*!50001 SET @saved_cs_client          = @@character_set_client */;
/*!50001 SET @saved_cs_results         = @@character_set_results */;
/*!50001 SET @saved_col_connection     = @@collation_connection */;
/*!50001 SET character_set_client      = utf8mb4 */;
/*!50001 SET character_set_results     = utf8mb4 */;
/*!50001 SET collation_connection      = utf8mb4_0900_ai_ci */;
/*!50001 CREATE ALGORITHM=UNDEFINED */
/*!50013 DEFINER=`root`@`localhost` SQL SECURITY DEFINER */
/*!50001 VIEW `filo_bakim_tarihcesi` AS select `i`.`kuyruk_no` AS `kuyruk_no`,`i`.`model` AS `model`,`p`.`ad_soyad` AS `bakim_yapan_muhendis`,`b`.`bakim_tarihi` AS `bakim_tarihi`,`b`.`yapilan_islem` AS `yapilan_islem`,`b`.`degisen_parca_kodu` AS `degisen_parca_kodu` from ((`bakim_kayitlari` `b` join `iha` `i` on((`b`.`iha_id` = `i`.`iha_id`))) join `personel` `p` on((`b`.`muhendis_id` = `p`.`personel_id`))) order by `b`.`bakim_tarihi` desc */;
/*!50001 SET character_set_client      = @saved_cs_client */;
/*!50001 SET character_set_results     = @saved_cs_results */;
/*!50001 SET collation_connection      = @saved_col_connection */;

--
-- Final view structure for view `komuta_merkezi_ekrani`
--

/*!50001 DROP VIEW IF EXISTS `komuta_merkezi_ekrani`*/;
/*!50001 SET @saved_cs_client          = @@character_set_client */;
/*!50001 SET @saved_cs_results         = @@character_set_results */;
/*!50001 SET @saved_col_connection     = @@collation_connection */;
/*!50001 SET character_set_client      = utf8mb4 */;
/*!50001 SET character_set_results     = utf8mb4 */;
/*!50001 SET collation_connection      = utf8mb4_0900_ai_ci */;
/*!50001 CREATE ALGORITHM=UNDEFINED */
/*!50013 DEFINER=`root`@`localhost` SQL SECURITY DEFINER */
/*!50001 VIEW `komuta_merkezi_ekrani` AS select `g`.`gorev_id` AS `gorev_id`,`i`.`kuyruk_no` AS `kuyruk_no`,`i`.`model` AS `model`,`p`.`ad_soyad` AS `sorumlu_pilot`,`g`.`gorev_tipi` AS `gorev_tipi`,`g`.`kalkis_zamani` AS `kalkis_zamani` from ((`gorev` `g` join `iha` `i` on((`g`.`iha_id` = `i`.`iha_id`))) join `personel` `p` on((`g`.`sorumlu_pilot_id` = `p`.`personel_id`))) */;
/*!50001 SET character_set_client      = @saved_cs_client */;
/*!50001 SET character_set_results     = @saved_cs_results */;
/*!50001 SET collation_connection      = @saved_col_connection */;
/*!40103 SET TIME_ZONE=@OLD_TIME_ZONE */;

/*!40101 SET SQL_MODE=@OLD_SQL_MODE */;
/*!40014 SET FOREIGN_KEY_CHECKS=@OLD_FOREIGN_KEY_CHECKS */;
/*!40014 SET UNIQUE_CHECKS=@OLD_UNIQUE_CHECKS */;
/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
/*!40111 SET SQL_NOTES=@OLD_SQL_NOTES */;

-- Dump completed on 2026-05-12 21:07:14
