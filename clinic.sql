CREATE DATABASE  IF NOT EXISTS `clinic` /*!40100 DEFAULT CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci */ /*!80016 DEFAULT ENCRYPTION='N' */;
USE `clinic`;
-- MySQL dump 10.13  Distrib 8.0.46, for Win64 (x86_64)
--
-- Host: localhost    Database: clinic
-- ------------------------------------------------------
-- Server version	8.0.46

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
-- Table structure for table `appointments`
--

DROP TABLE IF EXISTS `appointments`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `appointments` (
  `ID` varchar(20) NOT NULL,
  `P_ID` varchar(20) DEFAULT NULL,
  `D_ID` varchar(10) DEFAULT NULL,
  `Date` date DEFAULT NULL,
  `Time` time DEFAULT NULL,
  PRIMARY KEY (`ID`),
  KEY `fk_appointments_patient` (`P_ID`),
  KEY `fk_appointments_doctor` (`D_ID`),
  CONSTRAINT `fk_appointments_doctor` FOREIGN KEY (`D_ID`) REFERENCES `doctor` (`D_ID`),
  CONSTRAINT `fk_appointments_patient` FOREIGN KEY (`P_ID`) REFERENCES `patient` (`P_ID`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `appointments`
--

LOCK TABLES `appointments` WRITE;
/*!40000 ALTER TABLE `appointments` DISABLE KEYS */;
INSERT INTO `appointments` VALUES ('APT001','2002401','00110','2026-11-05','09:00:00'),('APT002','202501','01231','2025-05-11','11:05:00'),('APT225','260071','09124','2026-12-02','08:45:50');
/*!40000 ALTER TABLE `appointments` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `building`
--

DROP TABLE IF EXISTS `building`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `building` (
  `BUILDING_ID` varchar(20) NOT NULL,
  `NAME` varchar(30) DEFAULT NULL,
  PRIMARY KEY (`BUILDING_ID`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `building`
--

LOCK TABLES `building` WRITE;
/*!40000 ALTER TABLE `building` DISABLE KEYS */;
INSERT INTO `building` VALUES ('CW005','Children\'s wing'),('MB01','Main block'),('OB100','Outpatient block'),('SW101','Surgery wing');
/*!40000 ALTER TABLE `building` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `department`
--

DROP TABLE IF EXISTS `department`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `department` (
  `DEPT_NAME` varchar(30) NOT NULL,
  `BUILDING_ID` varchar(20) DEFAULT NULL,
  `DEPT_ID` varchar(20) NOT NULL,
  PRIMARY KEY (`DEPT_ID`),
  UNIQUE KEY `DEPT_NAME` (`DEPT_NAME`),
  KEY `BUILDING_ID` (`BUILDING_ID`),
  CONSTRAINT `department_ibfk_1` FOREIGN KEY (`BUILDING_ID`) REFERENCES `building` (`BUILDING_ID`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `department`
--

LOCK TABLES `department` WRITE;
/*!40000 ALTER TABLE `department` DISABLE KEYS */;
INSERT INTO `department` VALUES ('Dermatology','OB100','DG55'),('General Medicine','OB100','GM0101'),('Laboratory','MB01','LB33'),('Paediatrics','CW005','PD2121'),('Pharmacy','MB01','PH44'),('Surgery','SW101','SG66');
/*!40000 ALTER TABLE `department` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `doctor`
--

DROP TABLE IF EXISTS `doctor`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `doctor` (
  `D_ID` varchar(10) NOT NULL,
  `NAME` varchar(20) DEFAULT NULL,
  `SALARY` decimal(8,2) DEFAULT NULL,
  `CONTACT` varchar(20) DEFAULT NULL,
  `DEPT_NAME` varchar(20) DEFAULT NULL,
  `email` varchar(50) DEFAULT NULL,
  PRIMARY KEY (`D_ID`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `doctor`
--

LOCK TABLES `doctor` WRITE;
/*!40000 ALTER TABLE `doctor` DISABLE KEYS */;
INSERT INTO `doctor` VALUES ('00110','Sarah',50000.00,'+905391053110','Surgery','sarah1@gmail.com'),('01231','John',30000.00,'+905395341521','Pediatrics','john2@gmail.com'),('09124','Ruth',50000.00,'+905392341210','General Medicine','ruth18@gmail.com'),('131059','Emily',40000.00,'+905391150419','Dermatology','emily19@gmail.com');
/*!40000 ALTER TABLE `doctor` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `on_duty`
--

DROP TABLE IF EXISTS `on_duty`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `on_duty` (
  `ID` int NOT NULL AUTO_INCREMENT,
  `D_ID` varchar(10) DEFAULT NULL,
  `Date` date DEFAULT NULL,
  `Start_Time` time DEFAULT NULL,
  `End_Time` time DEFAULT NULL,
  PRIMARY KEY (`ID`),
  KEY `D_ID` (`D_ID`),
  CONSTRAINT `on_duty_ibfk_1` FOREIGN KEY (`D_ID`) REFERENCES `doctor` (`D_ID`)
) ENGINE=InnoDB AUTO_INCREMENT=5 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `on_duty`
--

LOCK TABLES `on_duty` WRITE;
/*!40000 ALTER TABLE `on_duty` DISABLE KEYS */;
INSERT INTO `on_duty` VALUES (1,'00110','2026-12-01','08:00:00','16:30:00'),(2,'01231','2025-04-25','09:00:00','16:00:00'),(3,'09124','2026-07-05','08:00:00','16:00:00'),(4,'131059','2025-06-24','10:00:00','18:00:00');
/*!40000 ALTER TABLE `on_duty` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `patient`
--

DROP TABLE IF EXISTS `patient`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `patient` (
  `P_ID` varchar(20) NOT NULL,
  `F_NAME` varchar(20) DEFAULT NULL,
  `L_NAME` varchar(20) DEFAULT NULL,
  `CONTACT` varchar(20) DEFAULT NULL,
  PRIMARY KEY (`P_ID`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `patient`
--

LOCK TABLES `patient` WRITE;
/*!40000 ALTER TABLE `patient` DISABLE KEYS */;
INSERT INTO `patient` VALUES ('2002401','Denis','Don','+905411523390'),('202501','Sandra','Batlers','+905412345700'),('211417','Jasen','Smith','+905367892312'),('23045','DAVID','FRED','+905432230587'),('260071','Darred','Williams','+905389217362');
/*!40000 ALTER TABLE `patient` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `payment`
--

DROP TABLE IF EXISTS `payment`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `payment` (
  `ID` varchar(20) NOT NULL,
  `P_ID` varchar(20) NOT NULL,
  `PAYMENT_METHOD` enum('ONLINE PAYMENT','CASH','CARD','INSURANCE') NOT NULL,
  `AMOUNT` decimal(10,2) NOT NULL,
  `DATE` date DEFAULT NULL,
  PRIMARY KEY (`ID`),
  KEY `P_ID` (`P_ID`),
  CONSTRAINT `payment_ibfk_1` FOREIGN KEY (`P_ID`) REFERENCES `patient` (`P_ID`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `payment`
--

LOCK TABLES `payment` WRITE;
/*!40000 ALTER TABLE `payment` DISABLE KEYS */;
/*!40000 ALTER TABLE `payment` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `record`
--

DROP TABLE IF EXISTS `record`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `record` (
  `ID` varchar(20) NOT NULL,
  `P_ID` varchar(20) DEFAULT NULL,
  `D_ID` varchar(20) DEFAULT NULL,
  `PRESCRIPTION` varchar(30) DEFAULT NULL,
  `DIAGNOSIS` varchar(20) DEFAULT NULL,
  `R_DATE` date DEFAULT NULL,
  PRIMARY KEY (`ID`),
  KEY `P_ID` (`P_ID`),
  KEY `D_ID` (`D_ID`),
  CONSTRAINT `record_ibfk_1` FOREIGN KEY (`P_ID`) REFERENCES `patient` (`P_ID`),
  CONSTRAINT `record_ibfk_2` FOREIGN KEY (`D_ID`) REFERENCES `doctor` (`D_ID`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `record`
--

LOCK TABLES `record` WRITE;
/*!40000 ALTER TABLE `record` DISABLE KEYS */;
INSERT INTO `record` VALUES ('Rd100','211417','01231','Pain killers','broken arm','2025-05-25'),('Rd200','2002401','131059','cream','acne','2026-11-05'),('Rd300','202501','09124','Antibiotic','ear infection','2026-12-01'),('Rd700','260071','00110','Ibuprofen','Headache','2026-12-02');
/*!40000 ALTER TABLE `record` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `room`
--

DROP TABLE IF EXISTS `room`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `room` (
  `NUMBER` int NOT NULL,
  `BUILDING_ID` varchar(20) DEFAULT NULL,
  PRIMARY KEY (`NUMBER`),
  KEY `BUILDING_ID` (`BUILDING_ID`),
  CONSTRAINT `room_ibfk_1` FOREIGN KEY (`BUILDING_ID`) REFERENCES `building` (`BUILDING_ID`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `room`
--

LOCK TABLES `room` WRITE;
/*!40000 ALTER TABLE `room` DISABLE KEYS */;
INSERT INTO `room` VALUES (303,'CW005'),(1,'MB01'),(401,'MB01'),(200,'OB100'),(2,'SW101');
/*!40000 ALTER TABLE `room` ENABLE KEYS */;
UNLOCK TABLES;
/*!40103 SET TIME_ZONE=@OLD_TIME_ZONE */;

/*!40101 SET SQL_MODE=@OLD_SQL_MODE */;
/*!40014 SET FOREIGN_KEY_CHECKS=@OLD_FOREIGN_KEY_CHECKS */;
/*!40014 SET UNIQUE_CHECKS=@OLD_UNIQUE_CHECKS */;
/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
/*!40111 SET SQL_NOTES=@OLD_SQL_NOTES */;

-- Dump completed on 2026-12-11 17:46:27
