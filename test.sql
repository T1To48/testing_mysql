-- MySQL dump 10.13  Distrib 8.4.3, for macos14 (arm64)
--
-- Host: localhost    Database: library
-- ------------------------------------------------------
-- Server version	8.4.3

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
-- Table structure for table `Books`
--

DROP TABLE IF EXISTS `Books`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `Books` (
  `BookID` int NOT NULL AUTO_INCREMENT,
  `Title` varchar(255) NOT NULL,
  `Author` varchar(255) NOT NULL,
  `Category` varchar(255) NOT NULL,
  `Price` decimal(6,2) NOT NULL,
  PRIMARY KEY (`BookID`)
) ENGINE=InnoDB AUTO_INCREMENT=11 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `Books`
--

LOCK TABLES `Books` WRITE;
/*!40000 ALTER TABLE `Books` DISABLE KEYS */;
INSERT INTO `Books` VALUES (1,'Database Systems','R. Ramakrishnan','Computer Science',120.00),(2,'Introduction to Algorithms','Cormen et al.','Computer Science',150.00),(3,'Discrete Mathematics','Rosen','Mathematics',95.00),(4,'Modern Physics','Tipler','Physics',130.00),(5,'Linear Algebra','Strang','Mathematics',110.00),(6,'Operating Systems','Tanenbaum','Computer Science',140.00),(7,'Artificial Intelligence','Russell & Norvig','Computer Science',200.00),(8,'English Literature Anthology','Various','Literature',60.00),(9,'Research Methods','Kumar','Research',85.00),(10,'Data Science Handbook','Fielding','Computer Science',170.00);
/*!40000 ALTER TABLE `Books` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `Branches`
--

DROP TABLE IF EXISTS `Branches`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `Branches` (
  `BranchID` int NOT NULL AUTO_INCREMENT,
  `BranchName` varchar(255) NOT NULL,
  `City` varchar(255) NOT NULL,
  `Address` varchar(255) NOT NULL,
  PRIMARY KEY (`BranchID`)
) ENGINE=InnoDB AUTO_INCREMENT=4 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `Branches`
--

LOCK TABLES `Branches` WRITE;
/*!40000 ALTER TABLE `Branches` DISABLE KEYS */;
INSERT INTO `Branches` VALUES (1,'Central Library','Tel Aviv','99 Dizengoff St'),(2,'North Library','Haifa','45 Hahagana Blvd'),(3,'South Library','Beersheba','21 Yitzhak Rager Blvd');
/*!40000 ALTER TABLE `Branches` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `Employees`
--

DROP TABLE IF EXISTS `Employees`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `Employees` (
  `EmployeeID` int NOT NULL AUTO_INCREMENT,
  `FirstName` varchar(255) NOT NULL,
  `LastName` varchar(255) NOT NULL,
  `Position` varchar(255) NOT NULL,
  `HireDate` date NOT NULL,
  `BranchID` int NOT NULL,
  PRIMARY KEY (`EmployeeID`),
  KEY `BranchID` (`BranchID`),
  CONSTRAINT `employees_ibfk_1` FOREIGN KEY (`BranchID`) REFERENCES `Branches` (`BranchID`)
) ENGINE=InnoDB AUTO_INCREMENT=6 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `Employees`
--

LOCK TABLES `Employees` WRITE;
/*!40000 ALTER TABLE `Employees` DISABLE KEYS */;
INSERT INTO `Employees` VALUES (1,'Yael','Shemesh','Librarian','2022-05-01',1),(2,'Avi','Barak','Warehouse Manager','2021-09-15',1),(3,'Lior','Mizrahi','Branch Manager','2020-03-01',2),(4,'Shani','Katz','Online Services','2023-02-14',2),(5,'Roy','Malka','Cataloging Supervisor','2022-11-11',3);
/*!40000 ALTER TABLE `Employees` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `LoanItems`
--

DROP TABLE IF EXISTS `LoanItems`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `LoanItems` (
  `LoanID` int NOT NULL,
  `BookID` int NOT NULL,
  `Quantity` int NOT NULL,
  PRIMARY KEY (`LoanID`,`BookID`),
  KEY `BookID` (`BookID`),
  CONSTRAINT `loanitems_ibfk_1` FOREIGN KEY (`LoanID`) REFERENCES `Loans` (`LoanID`),
  CONSTRAINT `loanitems_ibfk_2` FOREIGN KEY (`BookID`) REFERENCES `Books` (`BookID`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `LoanItems`
--

LOCK TABLES `LoanItems` WRITE;
/*!40000 ALTER TABLE `LoanItems` DISABLE KEYS */;
INSERT INTO `LoanItems` VALUES (1,6,1),(2,2,1),(3,1,1),(3,3,1),(4,8,1),(5,7,1),(6,4,1),(7,5,2),(8,1,1),(8,10,1),(9,9,1),(10,2,1);
/*!40000 ALTER TABLE `LoanItems` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `Loans`
--

DROP TABLE IF EXISTS `Loans`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `Loans` (
  `LoanID` int NOT NULL AUTO_INCREMENT,
  `MemberID` int NOT NULL,
  `EmployeeID` int NOT NULL,
  `LoanDate` date NOT NULL,
  `DueDate` date NOT NULL,
  `ReturnDate` date DEFAULT NULL,
  PRIMARY KEY (`LoanID`),
  KEY `MemberID` (`MemberID`),
  KEY `EmployeeID` (`EmployeeID`),
  CONSTRAINT `loans_ibfk_1` FOREIGN KEY (`MemberID`) REFERENCES `Members` (`MemberID`),
  CONSTRAINT `loans_ibfk_2` FOREIGN KEY (`EmployeeID`) REFERENCES `Employees` (`EmployeeID`)
) ENGINE=InnoDB AUTO_INCREMENT=11 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `Loans`
--

LOCK TABLES `Loans` WRITE;
/*!40000 ALTER TABLE `Loans` DISABLE KEYS */;
INSERT INTO `Loans` VALUES (1,1,1,'2025-05-10','2025-05-24',NULL),(2,2,1,'2025-05-12','2025-05-26','2025-05-25'),(3,3,2,'2025-05-15','2025-05-29',NULL),(4,4,3,'2025-05-20','2025-06-03','2025-06-01'),(5,5,2,'2025-05-22','2025-06-05',NULL),(6,6,4,'2025-05-25','2025-06-08',NULL),(7,7,5,'2025-05-28','2025-06-11',NULL),(8,1,1,'2025-06-01','2025-06-15',NULL),(9,3,3,'2025-06-02','2025-06-16',NULL),(10,2,2,'2025-06-03','2025-06-17','2025-06-10');
/*!40000 ALTER TABLE `Loans` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `Members`
--

DROP TABLE IF EXISTS `Members`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `Members` (
  `MemberID` int NOT NULL AUTO_INCREMENT,
  `FirstName` varchar(255) NOT NULL,
  `LastName` varchar(255) NOT NULL,
  `Email` varchar(255) NOT NULL,
  `Phone` varchar(255) NOT NULL,
  `MemberType` enum('Student','Faculty','External') NOT NULL,
  PRIMARY KEY (`MemberID`)
) ENGINE=InnoDB AUTO_INCREMENT=8 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `Members`
--

LOCK TABLES `Members` WRITE;
/*!40000 ALTER TABLE `Members` DISABLE KEYS */;
INSERT INTO `Members` VALUES (1,'Danny','Cohen','dani@gmail.com','0501234567','Student'),(2,'Ronit','Levi','ronit@gmail.com','052764321','Faculty'),(3,'Moshe','Zohar','moshe.z@gmail.com','0541112233','Student'),(4,'Efrat','Dagan','efrat.d@gmail.com','0534455667','External'),(5,'Noy','Ben David','noybd@gmail.com','0527788990','Student'),(6,'Shlomo','Azaria','shlomo.az@gmail.com','0509988776','Faculty'),(7,'Daniella','Shachar','daniella.s@gmail.com','0523344556','Student');
/*!40000 ALTER TABLE `Members` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `Payments`
--

DROP TABLE IF EXISTS `Payments`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `Payments` (
  `PaymentID` int NOT NULL AUTO_INCREMENT,
  `LoanID` int NOT NULL,
  `PaymentMethod` enum('Cash','Card','Online') NOT NULL,
  `PaymentDate` date NOT NULL,
  `Amount` decimal(6,2) NOT NULL,
  PRIMARY KEY (`PaymentID`),
  KEY `LoanID` (`LoanID`),
  CONSTRAINT `payments_ibfk_1` FOREIGN KEY (`LoanID`) REFERENCES `Loans` (`LoanID`)
) ENGINE=InnoDB AUTO_INCREMENT=6 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `Payments`
--

LOCK TABLES `Payments` WRITE;
/*!40000 ALTER TABLE `Payments` DISABLE KEYS */;
INSERT INTO `Payments` VALUES (1,2,'Card','2025-05-25',15.00),(2,4,'Cash','2025-06-01',5.00),(3,10,'Card','2025-06-10',12.00),(4,5,'Online','2025-06-05',32.50),(5,6,'Cash','2025-06-07',5.00);
/*!40000 ALTER TABLE `Payments` ENABLE KEYS */;
UNLOCK TABLES;
/*!40103 SET TIME_ZONE=@OLD_TIME_ZONE */;

/*!40101 SET SQL_MODE=@OLD_SQL_MODE */;
/*!40014 SET FOREIGN_KEY_CHECKS=@OLD_FOREIGN_KEY_CHECKS */;
/*!40014 SET UNIQUE_CHECKS=@OLD_UNIQUE_CHECKS */;
/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
/*!40111 SET SQL_NOTES=@OLD_SQL_NOTES */;

-- Dump completed on 2026-07-01 15:25:19
