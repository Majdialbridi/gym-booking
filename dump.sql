/*M!999999\- enable the sandbox mode */ 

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


DROP TABLE IF EXISTS `booking`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE `booking` (
  `member_id` int(11) NOT NULL,
  `session_id` int(11) NOT NULL,
  `booked_at` datetime NOT NULL DEFAULT current_timestamp(),
  `status` enum('booked','cancelled') NOT NULL DEFAULT 'booked',
  PRIMARY KEY (`member_id`,`session_id`),
  KEY `session_id` (`session_id`),
  CONSTRAINT `booking_ibfk_1` FOREIGN KEY (`member_id`) REFERENCES `member` (`member_id`),
  CONSTRAINT `booking_ibfk_2` FOREIGN KEY (`session_id`) REFERENCES `session` (`session_id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;
/*!40101 SET character_set_client = @saved_cs_client */;


LOCK TABLES `booking` WRITE;
/*!40000 ALTER TABLE `booking` DISABLE KEYS */;
INSERT INTO `booking` VALUES
(1,35,'2026-12-04 17:00:00','booked'),
(1,56,'2026-12-17 21:00:00','booked'),
(2,3,'2026-11-02 17:00:00','booked'),
(2,6,'2026-11-05 17:00:00','booked'),
(2,14,'2026-11-13 17:00:00','booked'),
(2,15,'2026-11-14 17:00:00','booked'),
(2,35,'2026-12-04 17:00:00','booked'),
(2,44,'2026-12-13 17:00:00','booked'),
(2,45,'2026-12-14 17:00:00','booked'),
(2,57,'2026-12-17 21:00:00','booked'),
(3,12,'2026-11-11 17:00:00','booked'),
(3,18,'2026-11-17 17:00:00','booked'),
(3,23,'2026-11-22 17:00:00','booked'),
(3,27,'2026-11-26 17:00:00','booked'),
(3,35,'2026-12-04 17:00:00','booked'),
(3,41,'2026-12-10 17:00:00','booked'),
(4,7,'2026-11-06 17:00:00','booked'),
(4,8,'2026-11-07 17:00:00','booked'),
(4,54,'2026-12-17 21:00:00','booked'),
(5,9,'2026-11-08 17:00:00','booked'),
(5,18,'2026-11-17 17:00:00','booked'),
(5,23,'2026-11-22 17:00:00','booked'),
(5,24,'2026-11-23 17:00:00','booked'),
(5,36,'2026-12-05 17:00:00','booked'),
(5,45,'2026-12-14 17:00:00','booked'),
(5,55,'2026-12-17 21:00:00','booked'),
(6,25,'2026-11-24 17:00:00','booked'),
(6,39,'2026-12-08 17:00:00','booked'),
(6,44,'2026-12-13 17:00:00','booked'),
(6,60,'2026-12-17 21:00:00','booked'),
(7,2,'2026-11-01 17:00:00','booked'),
(7,12,'2026-11-11 17:00:00','booked'),
(7,13,'2026-11-12 17:00:00','booked'),
(7,16,'2026-11-15 17:00:00','booked'),
(7,34,'2026-12-03 17:00:00','booked'),
(7,43,'2026-12-12 17:00:00','booked'),
(7,47,'2026-12-16 17:00:00','booked'),
(7,50,'2026-12-17 21:00:00','booked'),
(8,20,'2026-11-19 17:00:00','booked'),
(8,24,'2026-11-23 17:00:00','booked'),
(8,26,'2026-11-25 17:00:00','booked'),
(8,29,'2026-11-28 17:00:00','booked'),
(8,31,'2026-11-30 17:00:00','booked'),
(8,37,'2026-12-06 17:00:00','booked'),
(9,8,'2026-11-07 17:00:00','booked'),
(9,15,'2026-11-14 17:00:00','booked'),
(9,24,'2026-11-23 17:00:00','booked'),
(9,51,'2026-12-17 21:00:00','booked'),
(9,59,'2026-12-17 21:00:00','booked'),
(10,47,'2026-12-16 17:00:00','booked'),
(10,49,'2026-12-17 21:00:00','booked'),
(10,51,'2026-12-17 21:00:00','booked'),
(11,4,'2026-11-03 17:00:00','booked'),
(11,9,'2026-11-08 17:00:00','booked'),
(11,11,'2026-11-10 17:00:00','booked'),
(11,15,'2026-11-14 17:00:00','booked'),
(11,19,'2026-11-18 17:00:00','booked'),
(11,31,'2026-11-30 17:00:00','booked'),
(11,32,'2026-12-01 17:00:00','booked'),
(11,57,'2026-12-17 21:00:00','booked'),
(12,53,'2026-12-17 21:00:00','booked'),
(12,60,'2026-12-17 21:00:00','booked'),
(13,12,'2026-11-11 17:00:00','booked'),
(13,13,'2026-11-12 17:00:00','booked'),
(13,15,'2026-11-14 17:00:00','booked'),
(13,39,'2026-12-08 17:00:00','booked'),
(14,8,'2026-11-07 17:00:00','booked'),
(14,11,'2026-11-10 17:00:00','booked'),
(14,16,'2026-11-15 17:00:00','booked'),
(14,19,'2026-11-18 17:00:00','booked'),
(14,39,'2026-12-08 17:00:00','booked'),
(14,51,'2026-12-17 21:00:00','booked'),
(14,53,'2026-12-17 21:00:00','booked'),
(15,3,'2026-11-02 17:00:00','booked'),
(15,5,'2026-11-04 17:00:00','booked'),
(15,6,'2026-11-05 17:00:00','booked'),
(15,41,'2026-12-10 17:00:00','booked'),
(15,44,'2026-12-13 17:00:00','booked'),
(16,30,'2026-11-29 17:00:00','booked'),
(16,39,'2026-12-08 17:00:00','booked'),
(16,43,'2026-12-12 17:00:00','booked'),
(16,44,'2026-12-13 17:00:00','booked'),
(17,2,'2026-11-01 17:00:00','booked'),
(17,9,'2026-11-08 17:00:00','booked'),
(17,20,'2026-11-19 17:00:00','booked'),
(17,37,'2026-12-06 17:00:00','booked'),
(17,38,'2026-12-07 17:00:00','booked'),
(17,56,'2026-12-17 21:00:00','booked'),
(17,57,'2026-12-17 21:00:00','booked'),
(17,59,'2026-12-17 21:00:00','booked'),
(18,16,'2026-11-15 17:00:00','booked'),
(18,25,'2026-11-24 17:00:00','booked'),
(18,45,'2026-12-14 17:00:00','booked'),
(19,14,'2026-11-13 17:00:00','booked'),
(19,15,'2026-11-14 17:00:00','booked'),
(19,33,'2026-12-02 17:00:00','booked'),
(19,35,'2026-12-04 17:00:00','booked'),
(19,46,'2026-12-15 17:00:00','booked'),
(20,8,'2026-11-07 17:00:00','booked'),
(20,9,'2026-11-08 17:00:00','booked'),
(20,39,'2026-12-08 17:00:00','booked'),
(20,41,'2026-12-10 17:00:00','booked'),
(20,53,'2026-12-17 21:00:00','booked'),
(21,7,'2026-11-06 17:00:00','booked'),
(21,14,'2026-11-13 17:00:00','booked'),
(21,15,'2026-11-14 17:00:00','booked'),
(21,34,'2026-12-03 17:00:00','booked'),
(21,35,'2026-12-04 17:00:00','booked'),
(21,36,'2026-12-05 17:00:00','booked'),
(21,42,'2026-12-11 17:00:00','booked'),
(21,52,'2026-12-17 21:00:00','booked'),
(22,1,'2026-10-31 17:00:00','booked'),
(22,20,'2026-11-19 17:00:00','booked'),
(22,24,'2026-11-23 17:00:00','booked'),
(22,41,'2026-12-10 17:00:00','booked'),
(22,43,'2026-12-12 17:00:00','booked'),
(22,57,'2026-12-17 21:00:00','booked'),
(23,12,'2026-11-11 17:00:00','booked'),
(23,17,'2026-11-16 17:00:00','booked'),
(23,38,'2026-12-07 17:00:00','booked'),
(23,58,'2026-12-17 21:00:00','booked'),
(24,20,'2026-11-19 17:00:00','booked'),
(24,39,'2026-12-08 17:00:00','booked'),
(25,1,'2026-10-31 17:00:00','booked'),
(25,12,'2026-11-11 17:00:00','booked'),
(25,23,'2026-11-22 17:00:00','booked'),
(25,24,'2026-11-23 17:00:00','booked'),
(25,33,'2026-12-02 17:00:00','booked'),
(25,41,'2026-12-10 17:00:00','booked'),
(26,3,'2026-11-02 17:00:00','booked'),
(26,6,'2026-11-05 17:00:00','booked'),
(26,15,'2026-11-14 17:00:00','booked'),
(26,36,'2026-12-05 17:00:00','booked'),
(26,60,'2026-12-17 21:00:00','booked'),
(27,1,'2026-10-31 17:00:00','booked'),
(27,9,'2026-11-08 17:00:00','booked'),
(27,23,'2026-11-22 17:00:00','booked'),
(27,29,'2026-11-28 17:00:00','booked'),
(27,57,'2026-12-17 21:00:00','booked'),
(28,3,'2026-11-02 17:00:00','booked'),
(28,5,'2026-11-04 17:00:00','booked'),
(28,7,'2026-11-06 17:00:00','booked'),
(28,13,'2026-11-12 17:00:00','booked'),
(28,53,'2026-12-17 21:00:00','booked'),
(29,31,'2026-11-30 17:00:00','booked'),
(29,36,'2026-12-05 17:00:00','booked'),
(29,40,'2026-12-09 17:00:00','booked'),
(29,55,'2026-12-17 21:00:00','booked'),
(29,56,'2026-12-17 21:00:00','booked'),
(30,11,'2026-11-10 17:00:00','booked'),
(30,26,'2026-11-25 17:00:00','booked'),
(30,37,'2026-12-06 17:00:00','booked'),
(30,56,'2026-12-17 21:00:00','booked'),
(31,34,'2026-12-03 17:00:00','booked'),
(31,38,'2026-12-07 17:00:00','booked'),
(31,47,'2026-12-16 17:00:00','booked'),
(32,13,'2026-11-12 17:00:00','booked'),
(32,14,'2026-11-13 17:00:00','booked'),
(32,17,'2026-11-16 17:00:00','booked'),
(32,57,'2026-12-17 21:00:00','booked'),
(33,2,'2026-11-01 17:00:00','booked'),
(33,5,'2026-11-04 17:00:00','booked'),
(33,12,'2026-11-11 17:00:00','booked'),
(33,14,'2026-11-13 17:00:00','booked'),
(33,20,'2026-11-19 17:00:00','booked'),
(33,47,'2026-12-16 17:00:00','booked'),
(33,48,'2026-12-17 17:00:00','booked'),
(33,50,'2026-12-17 21:00:00','booked'),
(34,6,'2026-11-05 17:00:00','booked'),
(35,5,'2026-11-04 17:00:00','booked'),
(35,17,'2026-11-16 17:00:00','booked'),
(35,19,'2026-11-18 17:00:00','booked'),
(35,26,'2026-11-25 17:00:00','booked'),
(35,33,'2026-12-02 17:00:00','booked'),
(35,38,'2026-12-07 17:00:00','booked'),
(35,43,'2026-12-12 17:00:00','booked'),
(35,51,'2026-12-17 21:00:00','booked'),
(35,56,'2026-12-17 21:00:00','booked'),
(36,10,'2026-11-09 17:00:00','booked'),
(36,22,'2026-11-21 17:00:00','booked'),
(36,45,'2026-12-14 17:00:00','booked'),
(36,53,'2026-12-17 21:00:00','booked'),
(37,9,'2026-11-08 17:00:00','booked'),
(37,11,'2026-11-10 17:00:00','booked'),
(37,15,'2026-11-14 17:00:00','booked'),
(37,24,'2026-11-23 17:00:00','booked'),
(37,25,'2026-11-24 17:00:00','booked'),
(37,26,'2026-11-25 17:00:00','booked'),
(37,41,'2026-12-10 17:00:00','booked'),
(37,57,'2026-12-17 21:00:00','booked'),
(37,60,'2026-12-17 21:00:00','booked'),
(38,13,'2026-11-12 17:00:00','booked'),
(38,22,'2026-11-21 17:00:00','booked'),
(38,24,'2026-11-23 17:00:00','booked'),
(38,30,'2026-11-29 17:00:00','booked'),
(38,59,'2026-12-17 21:00:00','booked'),
(39,20,'2026-11-19 17:00:00','booked'),
(39,21,'2026-11-20 17:00:00','booked'),
(39,37,'2026-12-06 17:00:00','booked'),
(39,44,'2026-12-13 17:00:00','booked'),
(40,24,'2026-11-23 17:00:00','booked'),
(40,28,'2026-11-27 17:00:00','booked'),
(40,38,'2026-12-07 17:00:00','booked'),
(40,60,'2026-12-17 21:00:00','booked'),
(41,5,'2026-11-04 17:00:00','booked'),
(41,7,'2026-11-06 17:00:00','booked'),
(42,6,'2026-11-05 17:00:00','booked'),
(42,41,'2026-12-10 17:00:00','booked'),
(42,57,'2026-12-17 21:00:00','booked'),
(43,7,'2026-11-06 17:00:00','booked'),
(43,28,'2026-11-27 17:00:00','booked'),
(43,38,'2026-12-07 17:00:00','booked'),
(43,48,'2026-12-17 17:00:00','booked'),
(43,54,'2026-12-17 21:00:00','booked'),
(44,5,'2026-11-04 17:00:00','booked'),
(44,13,'2026-11-12 17:00:00','booked'),
(44,16,'2026-11-15 17:00:00','booked'),
(44,17,'2026-11-16 17:00:00','booked'),
(44,53,'2026-12-17 21:00:00','booked'),
(44,55,'2026-12-17 21:00:00','booked'),
(45,5,'2026-11-04 17:00:00','booked'),
(45,38,'2026-12-07 17:00:00','booked'),
(45,53,'2026-12-17 21:00:00','booked'),
(45,58,'2026-12-17 21:00:00','booked'),
(46,21,'2026-11-20 17:00:00','booked'),
(46,34,'2026-12-03 17:00:00','booked'),
(46,50,'2026-12-17 21:00:00','booked'),
(46,54,'2026-12-17 21:00:00','booked'),
(47,2,'2026-11-01 17:00:00','booked'),
(47,4,'2026-11-03 17:00:00','booked'),
(47,18,'2026-11-17 17:00:00','booked'),
(47,35,'2026-12-04 17:00:00','booked'),
(47,45,'2026-12-14 17:00:00','booked'),
(48,9,'2026-11-08 17:00:00','booked'),
(48,32,'2026-12-01 17:00:00','booked'),
(48,53,'2026-12-17 21:00:00','booked'),
(49,40,'2026-12-09 17:00:00','booked'),
(49,46,'2026-12-15 17:00:00','booked'),
(50,11,'2026-11-10 17:00:00','booked'),
(50,17,'2026-11-16 17:00:00','booked'),
(50,20,'2026-11-19 17:00:00','booked'),
(50,21,'2026-11-20 17:00:00','booked'),
(50,22,'2026-11-21 17:00:00','booked'),
(50,38,'2026-12-07 17:00:00','booked'),
(50,49,'2026-12-17 21:00:00','booked'),
(50,52,'2026-12-17 21:00:00','booked'),
(50,55,'2026-12-17 21:00:00','booked'),
(51,1,'2026-10-31 17:00:00','booked'),
(51,27,'2026-11-26 17:00:00','booked'),
(51,30,'2026-11-29 17:00:00','booked'),
(51,35,'2026-12-04 17:00:00','booked'),
(51,42,'2026-12-11 17:00:00','booked'),
(52,7,'2026-11-06 17:00:00','booked'),
(52,33,'2026-12-02 17:00:00','booked'),
(52,44,'2026-12-13 17:00:00','booked'),
(53,3,'2026-11-02 17:00:00','booked'),
(53,11,'2026-11-10 17:00:00','booked'),
(53,33,'2026-12-02 17:00:00','booked'),
(53,49,'2026-12-17 21:00:00','booked'),
(54,3,'2026-11-02 17:00:00','booked'),
(54,9,'2026-11-08 17:00:00','booked'),
(54,16,'2026-11-15 17:00:00','booked'),
(54,17,'2026-11-16 17:00:00','booked'),
(54,50,'2026-12-17 21:00:00','booked'),
(54,56,'2026-12-17 21:00:00','booked'),
(55,10,'2026-11-09 17:00:00','booked'),
(55,20,'2026-11-19 17:00:00','booked'),
(55,32,'2026-12-01 17:00:00','booked'),
(55,42,'2026-12-11 17:00:00','booked'),
(55,47,'2026-12-16 17:00:00','booked');
/*!40000 ALTER TABLE `booking` ENABLE KEYS */;
UNLOCK TABLES;
/*!50003 SET @saved_cs_client      = @@character_set_client */ ;
/*!50003 SET @saved_cs_results     = @@character_set_results */ ;
/*!50003 SET @saved_col_connection = @@collation_connection */ ;
/*!50003 SET character_set_client  = utf8mb4 */ ;
/*!50003 SET character_set_results = utf8mb4 */ ;
/*!50003 SET collation_connection  = utf8mb4_general_ci */ ;
/*!50003 SET @saved_sql_mode       = @@sql_mode */ ;
/*!50003 SET sql_mode              = 'STRICT_TRANS_TABLES,ERROR_FOR_DIVISION_BY_ZERO,NO_AUTO_CREATE_USER,NO_ENGINE_SUBSTITUTION' */ ;
DELIMITER ;;
/*!50003 CREATE*/ /*!50017 DEFINER=`gym`@`localhost`*/ /*!50003 TRIGGER booking_bi BEFORE INSERT ON booking FOR EACH ROW
BEGIN IF NEW.status='booked' THEN CALL check_bookable(NEW.session_id); END IF; END */;;
DELIMITER ;
/*!50003 SET sql_mode              = @saved_sql_mode */ ;
/*!50003 SET character_set_client  = @saved_cs_client */ ;
/*!50003 SET character_set_results = @saved_cs_results */ ;
/*!50003 SET collation_connection  = @saved_col_connection */ ;
/*!50003 SET @saved_cs_client      = @@character_set_client */ ;
/*!50003 SET @saved_cs_results     = @@character_set_results */ ;
/*!50003 SET @saved_col_connection = @@collation_connection */ ;
/*!50003 SET character_set_client  = utf8mb4 */ ;
/*!50003 SET character_set_results = utf8mb4 */ ;
/*!50003 SET collation_connection  = utf8mb4_general_ci */ ;
/*!50003 SET @saved_sql_mode       = @@sql_mode */ ;
/*!50003 SET sql_mode              = 'STRICT_TRANS_TABLES,ERROR_FOR_DIVISION_BY_ZERO,NO_AUTO_CREATE_USER,NO_ENGINE_SUBSTITUTION' */ ;
DELIMITER ;;
/*!50003 CREATE*/ /*!50017 DEFINER=`gym`@`localhost`*/ /*!50003 TRIGGER booking_bu BEFORE UPDATE ON booking FOR EACH ROW
BEGIN IF NEW.status='booked' AND OLD.status<>'booked' THEN CALL check_bookable(NEW.session_id); END IF; END */;;
DELIMITER ;
/*!50003 SET sql_mode              = @saved_sql_mode */ ;
/*!50003 SET character_set_client  = @saved_cs_client */ ;
/*!50003 SET character_set_results = @saved_cs_results */ ;
/*!50003 SET collation_connection  = @saved_col_connection */ ;


DROP TABLE IF EXISTS `class_type`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE `class_type` (
  `type_id` int(11) NOT NULL AUTO_INCREMENT,
  `name` varchar(40) NOT NULL,
  `duration_min` int(11) NOT NULL CHECK (`duration_min` > 0),
  PRIMARY KEY (`type_id`),
  UNIQUE KEY `name` (`name`)
) ENGINE=InnoDB AUTO_INCREMENT=5 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;
/*!40101 SET character_set_client = @saved_cs_client */;


LOCK TABLES `class_type` WRITE;
/*!40000 ALTER TABLE `class_type` DISABLE KEYS */;
INSERT INTO `class_type` VALUES
(1,'Yoga',60),
(2,'Strength',45),
(3,'Spinning',45),
(4,'Pilates',50);
/*!40000 ALTER TABLE `class_type` ENABLE KEYS */;
UNLOCK TABLES;


DROP TABLE IF EXISTS `member`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE `member` (
  `member_id` int(11) NOT NULL AUTO_INCREMENT,
  `name` varchar(80) NOT NULL,
  `email` varchar(120) NOT NULL,
  `joined` date NOT NULL,
  PRIMARY KEY (`member_id`),
  UNIQUE KEY `email` (`email`)
) ENGINE=InnoDB AUTO_INCREMENT=61 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;
/*!40101 SET character_set_client = @saved_cs_client */;


LOCK TABLES `member` WRITE;
/*!40000 ALTER TABLE `member` DISABLE KEYS */;
INSERT INTO `member` VALUES
(1,'Sara Aziz','member1@example.com','2026-09-14'),
(2,'Lina Berg','member2@example.com','2025-06-28'),
(3,'Ali Holm','member3@example.com','2025-01-19'),
(4,'Maja Lind','member4@example.com','2026-08-13'),
(5,'Ali Berg','member5@example.com','2025-10-14'),
(6,'Maja Aziz','member6@example.com','2026-11-15'),
(7,'Ali Ek','member7@example.com','2026-03-28'),
(8,'Noah Berg','member8@example.com','2025-12-27'),
(9,'Anna Berg','member9@example.com','2026-10-22'),
(10,'Ella Berg','member10@example.com','2025-10-23'),
(11,'Omar Holm','member11@example.com','2026-10-19'),
(12,'Ella Lind','member12@example.com','2025-08-26'),
(13,'Ali Aziz','member13@example.com','2026-03-24'),
(14,'Johan Lind','member14@example.com','2026-04-07'),
(15,'Ali Ek','member15@example.com','2026-10-26'),
(16,'Maja Aziz','member16@example.com','2025-01-29'),
(17,'Erik Lind','member17@example.com','2025-02-11'),
(18,'Lina Berg','member18@example.com','2025-12-12'),
(19,'Ella Holm','member19@example.com','2025-06-16'),
(20,'Omar Ek','member20@example.com','2026-01-31'),
(21,'Noah Holm','member21@example.com','2025-06-18'),
(22,'Maja Aziz','member22@example.com','2026-10-13'),
(23,'Ali Lind','member23@example.com','2025-09-30'),
(24,'Maja Nilsson','member24@example.com','2026-05-24'),
(25,'Johan Aziz','member25@example.com','2025-10-30'),
(26,'Erik Holm','member26@example.com','2025-06-15'),
(27,'Erik Lind','member27@example.com','2025-06-02'),
(28,'Maja Ek','member28@example.com','2025-07-04'),
(29,'Anna Holm','member29@example.com','2026-10-04'),
(30,'Lina Nilsson','member30@example.com','2025-02-26'),
(31,'Noah Aziz','member31@example.com','2025-10-10'),
(32,'Sara Lind','member32@example.com','2025-06-21'),
(33,'Omar Berg','member33@example.com','2026-04-27'),
(34,'Ella Aziz','member34@example.com','2026-03-25'),
(35,'Maja Aziz','member35@example.com','2025-11-30'),
(36,'Noah Ek','member36@example.com','2025-08-04'),
(37,'Lina Nilsson','member37@example.com','2025-05-05'),
(38,'Noah Nilsson','member38@example.com','2026-11-12'),
(39,'Maja Nilsson','member39@example.com','2025-06-11'),
(40,'Sara Aziz','member40@example.com','2025-04-22'),
(41,'Omar Holm','member41@example.com','2026-09-21'),
(42,'Ali Ek','member42@example.com','2025-04-13'),
(43,'Ella Lind','member43@example.com','2025-06-19'),
(44,'Maja Holm','member44@example.com','2025-11-17'),
(45,'Maja Ek','member45@example.com','2026-11-16'),
(46,'Ella Aziz','member46@example.com','2025-02-17'),
(47,'Noah Ek','member47@example.com','2025-08-05'),
(48,'Noah Berg','member48@example.com','2026-03-27'),
(49,'Sara Aziz','member49@example.com','2025-03-29'),
(50,'Sara Berg','member50@example.com','2025-05-02'),
(51,'Lina Berg','member51@example.com','2026-09-06'),
(52,'Erik Berg','member52@example.com','2025-08-11'),
(53,'Anna Ek','member53@example.com','2026-03-07'),
(54,'Lina Berg','member54@example.com','2025-02-16'),
(55,'Sara Ek','member55@example.com','2026-01-24'),
(56,'Erik Lind','member56@example.com','2026-06-07'),
(57,'Lina Aziz','member57@example.com','2026-05-29'),
(58,'Lina Nilsson','member58@example.com','2026-01-20'),
(59,'Ali Nilsson','member59@example.com','2025-12-23'),
(60,'Ali Holm','member60@example.com','2026-07-24');
/*!40000 ALTER TABLE `member` ENABLE KEYS */;
UNLOCK TABLES;


DROP TABLE IF EXISTS `session`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE `session` (
  `session_id` int(11) NOT NULL AUTO_INCREMENT,
  `type_id` int(11) NOT NULL,
  `trainer_id` int(11) NOT NULL,
  `start_time` datetime NOT NULL,
  `capacity` int(11) NOT NULL CHECK (`capacity` > 0),
  PRIMARY KEY (`session_id`),
  UNIQUE KEY `trainer_id` (`trainer_id`,`start_time`),
  KEY `type_id` (`type_id`),
  CONSTRAINT `session_ibfk_1` FOREIGN KEY (`type_id`) REFERENCES `class_type` (`type_id`),
  CONSTRAINT `session_ibfk_2` FOREIGN KEY (`trainer_id`) REFERENCES `trainer` (`trainer_id`)
) ENGINE=InnoDB AUTO_INCREMENT=61 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;
/*!40101 SET character_set_client = @saved_cs_client */;


LOCK TABLES `session` WRITE;
/*!40000 ALTER TABLE `session` DISABLE KEYS */;
INSERT INTO `session` VALUES
(1,1,1,'2026-11-02 17:00:00',8),
(2,2,2,'2026-11-03 17:00:00',8),
(3,3,3,'2026-11-04 17:00:00',8),
(4,4,4,'2026-11-05 17:00:00',8),
(5,1,1,'2026-11-06 17:00:00',10),
(6,2,2,'2026-11-07 17:00:00',12),
(7,3,3,'2026-11-08 17:00:00',12),
(8,4,4,'2026-11-09 17:00:00',12),
(9,1,1,'2026-11-10 17:00:00',8),
(10,2,2,'2026-11-11 17:00:00',8),
(11,3,3,'2026-11-12 17:00:00',8),
(12,4,4,'2026-11-13 17:00:00',12),
(13,1,1,'2026-11-14 17:00:00',8),
(14,2,2,'2026-11-15 17:00:00',12),
(15,3,3,'2026-11-16 17:00:00',12),
(16,4,4,'2026-11-17 17:00:00',10),
(17,1,1,'2026-11-18 17:00:00',10),
(18,2,2,'2026-11-19 17:00:00',12),
(19,3,3,'2026-11-20 17:00:00',8),
(20,4,4,'2026-11-21 17:00:00',10),
(21,1,1,'2026-11-22 17:00:00',10),
(22,2,2,'2026-11-23 17:00:00',10),
(23,3,3,'2026-11-24 17:00:00',8),
(24,4,4,'2026-11-25 17:00:00',8),
(25,1,1,'2026-11-26 17:00:00',12),
(26,2,2,'2026-11-27 17:00:00',10),
(27,3,3,'2026-11-28 17:00:00',10),
(28,4,4,'2026-11-29 17:00:00',10),
(29,1,1,'2026-11-30 17:00:00',8),
(30,2,2,'2026-12-01 17:00:00',8),
(31,3,3,'2026-12-02 17:00:00',10),
(32,4,4,'2026-12-03 17:00:00',12),
(33,1,1,'2026-12-04 17:00:00',8),
(34,2,2,'2026-12-05 17:00:00',12),
(35,3,3,'2026-12-06 17:00:00',8),
(36,4,4,'2026-12-07 17:00:00',12),
(37,1,1,'2026-12-08 17:00:00',8),
(38,2,2,'2026-12-09 17:00:00',8),
(39,3,3,'2026-12-10 17:00:00',8),
(40,4,4,'2026-12-11 17:00:00',10),
(41,1,1,'2026-12-12 17:00:00',8),
(42,2,2,'2026-12-13 17:00:00',10),
(43,3,3,'2026-12-14 17:00:00',12),
(44,4,4,'2026-12-15 17:00:00',12),
(45,1,1,'2026-12-16 17:00:00',8),
(46,2,2,'2026-12-17 17:00:00',12),
(47,3,3,'2026-12-18 17:00:00',10),
(48,4,4,'2026-12-19 17:00:00',10),
(49,1,1,'2026-12-20 17:00:00',8),
(50,2,2,'2026-12-21 17:00:00',10),
(51,3,3,'2026-12-22 17:00:00',12),
(52,4,4,'2026-12-23 17:00:00',12),
(53,1,1,'2026-12-24 17:00:00',12),
(54,2,2,'2026-12-25 17:00:00',12),
(55,3,3,'2026-12-26 17:00:00',8),
(56,4,4,'2026-12-27 17:00:00',10),
(57,1,1,'2026-12-28 17:00:00',10),
(58,2,2,'2026-12-29 17:00:00',8),
(59,3,3,'2026-12-30 17:00:00',12),
(60,4,4,'2026-12-31 17:00:00',10);
/*!40000 ALTER TABLE `session` ENABLE KEYS */;
UNLOCK TABLES;


DROP TABLE IF EXISTS `trainer`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE `trainer` (
  `trainer_id` int(11) NOT NULL AUTO_INCREMENT,
  `name` varchar(80) NOT NULL,
  `speciality` varchar(40) NOT NULL,
  PRIMARY KEY (`trainer_id`)
) ENGINE=InnoDB AUTO_INCREMENT=5 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;
/*!40101 SET character_set_client = @saved_cs_client */;


LOCK TABLES `trainer` WRITE;
/*!40000 ALTER TABLE `trainer` DISABLE KEYS */;
INSERT INTO `trainer` VALUES
(1,'Kim Strand','Yoga'),
(2,'Leo Dahl','Strength'),
(3,'Nora Vik','Cardio'),
(4,'Sam Ahl','Pilates');
/*!40000 ALTER TABLE `trainer` ENABLE KEYS */;
UNLOCK TABLES;

/*!50003 SET @saved_sql_mode       = @@sql_mode */ ;
/*!50003 SET sql_mode              = 'STRICT_TRANS_TABLES,ERROR_FOR_DIVISION_BY_ZERO,NO_AUTO_CREATE_USER,NO_ENGINE_SUBSTITUTION' */ ;
/*!50003 DROP FUNCTION IF EXISTS `seats_left` */;
/*!50003 SET @saved_cs_client      = @@character_set_client */ ;
/*!50003 SET @saved_cs_results     = @@character_set_results */ ;
/*!50003 SET @saved_col_connection = @@collation_connection */ ;
/*!50003 SET character_set_client  = utf8mb4 */ ;
/*!50003 SET character_set_results = utf8mb4 */ ;
/*!50003 SET collation_connection  = utf8mb4_general_ci */ ;
DELIMITER ;;
CREATE DEFINER=`gym`@`localhost` FUNCTION `seats_left`(p_session INT) RETURNS int(11)
    READS SQL DATA
RETURN (SELECT capacity FROM session WHERE session_id=p_session)
     - (SELECT COUNT(*) FROM booking WHERE session_id=p_session AND status='booked') ;;
DELIMITER ;
/*!50003 SET sql_mode              = @saved_sql_mode */ ;
/*!50003 SET character_set_client  = @saved_cs_client */ ;
/*!50003 SET character_set_results = @saved_cs_results */ ;
/*!50003 SET collation_connection  = @saved_col_connection */ ;
/*!50003 SET @saved_sql_mode       = @@sql_mode */ ;
/*!50003 SET sql_mode              = 'STRICT_TRANS_TABLES,ERROR_FOR_DIVISION_BY_ZERO,NO_AUTO_CREATE_USER,NO_ENGINE_SUBSTITUTION' */ ;
/*!50003 DROP PROCEDURE IF EXISTS `book_class` */;
/*!50003 SET @saved_cs_client      = @@character_set_client */ ;
/*!50003 SET @saved_cs_results     = @@character_set_results */ ;
/*!50003 SET @saved_col_connection = @@collation_connection */ ;
/*!50003 SET character_set_client  = utf8mb4 */ ;
/*!50003 SET character_set_results = utf8mb4 */ ;
/*!50003 SET collation_connection  = utf8mb4_general_ci */ ;
DELIMITER ;;
CREATE DEFINER=`gym`@`localhost` PROCEDURE `book_class`(IN p_member INT, IN p_session INT)
INSERT INTO booking(member_id,session_id) VALUES(p_member,p_session)
ON DUPLICATE KEY UPDATE status='booked', booked_at=NOW() ;;
DELIMITER ;
/*!50003 SET sql_mode              = @saved_sql_mode */ ;
/*!50003 SET character_set_client  = @saved_cs_client */ ;
/*!50003 SET character_set_results = @saved_cs_results */ ;
/*!50003 SET collation_connection  = @saved_col_connection */ ;
/*!50003 SET @saved_sql_mode       = @@sql_mode */ ;
/*!50003 SET sql_mode              = 'STRICT_TRANS_TABLES,ERROR_FOR_DIVISION_BY_ZERO,NO_AUTO_CREATE_USER,NO_ENGINE_SUBSTITUTION' */ ;
/*!50003 DROP PROCEDURE IF EXISTS `check_bookable` */;
/*!50003 SET @saved_cs_client      = @@character_set_client */ ;
/*!50003 SET @saved_cs_results     = @@character_set_results */ ;
/*!50003 SET @saved_col_connection = @@collation_connection */ ;
/*!50003 SET character_set_client  = utf8mb4 */ ;
/*!50003 SET character_set_results = utf8mb4 */ ;
/*!50003 SET collation_connection  = utf8mb4_general_ci */ ;
DELIMITER ;;
CREATE DEFINER=`gym`@`localhost` PROCEDURE `check_bookable`(IN p_session INT)
BEGIN
  DECLARE v_cap, v_taken INT; DECLARE v_start DATETIME;
  SELECT capacity,start_time INTO v_cap,v_start FROM session WHERE session_id=p_session FOR UPDATE;
  SELECT COUNT(*) INTO v_taken FROM booking WHERE session_id=p_session AND status='booked';
  IF v_start<=NOW() THEN SIGNAL SQLSTATE '45000' SET MESSAGE_TEXT='Session has already started'; END IF;
  IF v_taken>=v_cap THEN SIGNAL SQLSTATE '45000' SET MESSAGE_TEXT='Session is full'; END IF;
END ;;
DELIMITER ;
/*!50003 SET sql_mode              = @saved_sql_mode */ ;
/*!50003 SET character_set_client  = @saved_cs_client */ ;
/*!50003 SET character_set_results = @saved_cs_results */ ;
/*!50003 SET collation_connection  = @saved_col_connection */ ;
/*!40103 SET TIME_ZONE=@OLD_TIME_ZONE */;

/*!40101 SET SQL_MODE=@OLD_SQL_MODE */;
/*!40014 SET FOREIGN_KEY_CHECKS=@OLD_FOREIGN_KEY_CHECKS */;
/*!40014 SET UNIQUE_CHECKS=@OLD_UNIQUE_CHECKS */;
/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
/*!40111 SET SQL_NOTES=@OLD_SQL_NOTES */;

