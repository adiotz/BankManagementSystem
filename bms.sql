CREATE DATABASE  IF NOT EXISTS `bankmanagementsystem` /*!40100 DEFAULT CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci */ /*!80016 DEFAULT ENCRYPTION='N' */;
USE `bankmanagementsystem`;
-- MySQL dump 10.13  Distrib 8.0.40, for Win64 (x86_64)
--
-- Host: localhost    Database: bankmanagementsystem
-- ------------------------------------------------------
-- Server version	8.0.40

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
-- Table structure for table `accounts`
--

DROP TABLE IF EXISTS `accounts`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `accounts` (
  `account_id` int NOT NULL,
  `customer_id` int DEFAULT NULL,
  `branch_id` int DEFAULT NULL,
  `accountType` varchar(50) DEFAULT NULL,
  `balance` decimal(15,2) DEFAULT NULL,
  `dateOpened` date DEFAULT NULL,
  PRIMARY KEY (`account_id`),
  KEY `customer_id` (`customer_id`),
  KEY `branch_id` (`branch_id`),
  CONSTRAINT `accounts_ibfk_1` FOREIGN KEY (`customer_id`) REFERENCES `customers` (`customer_id`),
  CONSTRAINT `accounts_ibfk_2` FOREIGN KEY (`branch_id`) REFERENCES `branches` (`branch_id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `accounts`
--

LOCK TABLES `accounts` WRITE;
/*!40000 ALTER TABLE `accounts` DISABLE KEYS */;
INSERT INTO `accounts` VALUES (101,1,1,'Savings',150000.50,'2020-01-10'),(102,2,2,'Current',50000.00,'2019-05-20'),(103,3,3,'Savings',200000.75,'2021-03-15'),(104,4,4,'Savings',120000.00,'2022-07-18'),(105,5,5,'Current',300000.00,'2018-11-23'),(106,6,6,'Savings',90000.00,'2020-12-01'),(107,7,7,'Savings',110000.00,'2017-08-05'),(108,8,8,'Savings',250000.00,'2019-02-14'),(109,9,9,'Current',60000.00,'2018-04-17'),(110,10,10,'Savings',75000.00,'2021-06-29'),(111,11,11,'Savings',82000.00,'2019-10-05'),(112,12,12,'Savings',91000.00,'2017-12-18'),(113,13,13,'Current',40000.00,'2022-03-22'),(114,14,14,'Savings',87000.00,'2019-05-30'),(115,15,15,'Current',130000.00,'2021-07-15'),(116,16,16,'Savings',67000.00,'2022-01-08'),(117,17,17,'Savings',92000.00,'2018-09-12'),(118,18,18,'Current',51000.00,'2017-03-25'),(119,19,19,'Savings',101000.00,'2019-11-11'),(120,20,20,'Current',55000.00,'2020-08-30');
/*!40000 ALTER TABLE `accounts` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `branches`
--

DROP TABLE IF EXISTS `branches`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `branches` (
  `branch_id` int NOT NULL,
  `branchName` varchar(100) NOT NULL,
  `branchManager` varchar(100) DEFAULT NULL,
  `address` varchar(200) DEFAULT NULL,
  PRIMARY KEY (`branch_id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `branches`
--

LOCK TABLES `branches` WRITE;
/*!40000 ALTER TABLE `branches` DISABLE KEYS */;
INSERT INTO `branches` VALUES (1,'Delhi Main Branch','Rajeev Sinha','Connaught Place, Delhi'),(2,'Mumbai Central','Meena Kapoor','Churchgate, Mumbai'),(3,'Bangalore City','Ashok Menon','MG Road, Bangalore'),(4,'Chennai Downtown','Lakshmi Iyer','T Nagar, Chennai'),(5,'Hyderabad HiTech','Ravi Teja','Madhapur, Hyderabad'),(6,'Ahmedabad Central','Parth Patel','CG Road, Ahmedabad'),(7,'Pune Camp','Shilpa Kulkarni','FC Road, Pune'),(8,'Kolkata South','Arindam Bose','Gariahat, Kolkata'),(9,'Jaipur Main','Anita Rathore','MI Road, Jaipur'),(10,'Lucknow Hazratganj','Alok Tiwari','Hazratganj, Lucknow'),(11,'Indore Vijay Nagar','Sanjay Joshi','Vijay Nagar, Indore'),(12,'Surat Textile Market','Bhavesh Shah','Ring Road, Surat'),(13,'Bhopal New Market','Ruchi Mishra','New Market, Bhopal'),(14,'Chandigarh Sector 17','Preeti Kaur','Sector 17, Chandigarh'),(15,'Coimbatore Gandhipuram','Krishna Rao','Gandhipuram, Coimbatore'),(16,'Kochi MG Road','Joseph Mathew','MG Road, Kochi'),(17,'Patna Bailey Road','Nitin Kumar','Bailey Road, Patna'),(18,'Nagpur Sitabuldi','Usha Raut','Sitabuldi, Nagpur'),(19,'Guwahati Paltan Bazar','Pranjal Das','Paltan Bazar, Guwahati'),(20,'Thiruvananthapuram Central','Deepa Nair','Statue Junction, TVM');
/*!40000 ALTER TABLE `branches` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Temporary view structure for view `customeraccountview`
--

DROP TABLE IF EXISTS `customeraccountview`;
/*!50001 DROP VIEW IF EXISTS `customeraccountview`*/;
SET @saved_cs_client     = @@character_set_client;
/*!50503 SET character_set_client = utf8mb4 */;
/*!50001 CREATE VIEW `customeraccountview` AS SELECT 
 1 AS `customer_ID`,
 1 AS `name`,
 1 AS `accountType`,
 1 AS `balance`*/;
SET character_set_client = @saved_cs_client;

--
-- Table structure for table `customers`
--

DROP TABLE IF EXISTS `customers`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `customers` (
  `customer_id` int NOT NULL,
  `name` varchar(100) NOT NULL,
  `dob` date DEFAULT NULL,
  `address` varchar(200) DEFAULT NULL,
  `phone` varchar(20) DEFAULT NULL,
  PRIMARY KEY (`customer_id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `customers`
--

LOCK TABLES `customers` WRITE;
/*!40000 ALTER TABLE `customers` DISABLE KEYS */;
INSERT INTO `customers` VALUES (1,'Aarav Sharma','1990-05-21','45 MG Road, Delhi','9876543210'),(2,'Priya Verma','1988-11-15','78 Park Street, Kolkata','9123456780'),(3,'Rohan Gupta','1995-03-08','12 Brigade Road, Bangalore','9988776655'),(4,'Sneha Kapoor','1992-07-19','34 Linking Road, Mumbai','9871234567'),(5,'Vikram Singh','1985-01-12','56 Banjara Hills, Hyderabad','9765432109'),(6,'Anjali Nair','1993-09-25','90 Marine Drive, Mumbai','9812345678'),(7,'Manish Patel','1987-12-05','67 Satellite Road, Ahmedabad','9898989898'),(8,'Neha Joshi','1991-06-14','23 Residency Road, Bangalore','9933445566'),(9,'Aditya Mehra','1994-04-11','77 VIP Road, Kolkata','9988998899'),(10,'Sanya Iyer','1996-02-18','89 Anna Salai, Chennai','9877891234'),(11,'Karan Malhotra','1989-10-30','88 Lodhi Road, Delhi','9955443322'),(12,'Pooja Desai','1992-01-21','45 Law Garden, Ahmedabad','9999991111'),(13,'Rahul Khanna','1986-07-09','55 Koregaon Park, Pune','9876509876'),(14,'Meera Sen','1990-12-12','22 Ballygunge, Kolkata','9123409876'),(15,'Arjun Reddy','1993-03-03','12 Jubilee Hills, Hyderabad','9988771122'),(16,'Divya Pillai','1995-08-23','77 MG Road, Kochi','9765567890'),(17,'Sameer Sinha','1991-04-17','89 Park Street, Kolkata','9812323456'),(18,'Isha Agarwal','1988-05-30','56 Brigade Road, Bangalore','9977665544'),(19,'Ravi Chawla','1984-09-11','22 Civil Lines, Delhi','9871112223'),(20,'Tanvi Rao','1997-11-01','11 Mount Road, Chennai','9990001112');
/*!40000 ALTER TABLE `customers` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `employees`
--

DROP TABLE IF EXISTS `employees`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `employees` (
  `employee_id` int NOT NULL,
  `employeeName` varchar(100) NOT NULL,
  `dob` date DEFAULT NULL,
  `role` varchar(50) DEFAULT NULL,
  `branch_id` int DEFAULT NULL,
  PRIMARY KEY (`employee_id`),
  KEY `branch_id` (`branch_id`),
  CONSTRAINT `employees_ibfk_1` FOREIGN KEY (`branch_id`) REFERENCES `branches` (`branch_id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `employees`
--

LOCK TABLES `employees` WRITE;
/*!40000 ALTER TABLE `employees` DISABLE KEYS */;
INSERT INTO `employees` VALUES (301,'Suresh Raina','1980-02-15','Manager',1),(302,'Nikita Singh','1985-06-30','Clerk',2),(303,'Rajesh Khanna','1979-11-10','Cashier',3),(304,'Alka Yadav','1990-07-05','Assistant Manager',4),(305,'Deepak Sharma','1988-09-25','Manager',5),(306,'Seema Roy','1992-03-18','Clerk',6),(307,'Varun Mehta','1987-01-01','Cashier',7),(308,'Kavita Jain','1993-05-15','Assistant Manager',8),(309,'Puneet Agarwal','1991-10-25','Clerk',9),(310,'Smita Patil','1986-08-08','Cashier',10),(311,'Manoj Bajpayee','1978-12-20','Manager',11),(312,'Ananya Chatterjee','1989-04-04','Clerk',12),(313,'Vishal Thakur','1994-11-11','Assistant Manager',13),(314,'Ritika Sharma','1990-06-06','Cashier',14),(315,'Arvind Swami','1985-09-09','Manager',15),(316,'Neelam Bose','1987-03-30','Clerk',16),(317,'Harish Iyer','1995-02-02','Cashier',17),(318,'Chitra Rao','1992-12-12','Assistant Manager',18),(319,'Jayant Desai','1990-05-05','Manager',19),(320,'Mona Sahni','1984-07-07','Clerk',20);
/*!40000 ALTER TABLE `employees` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `loans`
--

DROP TABLE IF EXISTS `loans`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `loans` (
  `loan_id` int NOT NULL,
  `customer_id` int DEFAULT NULL,
  `amount` decimal(15,2) DEFAULT NULL,
  `interestRate` decimal(5,2) DEFAULT NULL,
  `issueDate` date DEFAULT NULL,
  `maturityDate` date DEFAULT NULL,
  PRIMARY KEY (`loan_id`),
  KEY `customer_id` (`customer_id`),
  CONSTRAINT `loans_ibfk_1` FOREIGN KEY (`customer_id`) REFERENCES `customers` (`customer_id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `loans`
--

LOCK TABLES `loans` WRITE;
/*!40000 ALTER TABLE `loans` DISABLE KEYS */;
INSERT INTO `loans` VALUES (201,1,500000.00,8.50,'2021-05-01','2026-05-01'),(202,2,200000.00,9.00,'2020-03-15','2025-03-15'),(203,3,750000.00,8.00,'2022-01-20','2027-01-20'),(204,4,300000.00,8.50,'2021-09-10','2026-09-10'),(205,5,1000000.00,7.50,'2019-06-25','2024-06-25'),(206,6,450000.00,8.50,'2020-08-19','2025-08-19'),(207,7,600000.00,9.50,'2018-02-14','2023-02-14'),(208,8,150000.00,10.00,'2019-04-20','2024-04-20'),(209,9,350000.00,8.00,'2022-07-01','2027-07-01'),(210,10,250000.00,9.00,'2021-10-05','2026-10-05'),(211,11,50000.00,10.50,'2019-01-15','2024-01-15'),(212,12,700000.00,7.50,'2018-09-09','2023-09-09'),(213,13,950000.00,8.00,'2022-11-11','2027-11-11'),(214,14,400000.00,8.50,'2020-12-12','2025-12-12'),(215,15,520000.00,9.00,'2021-06-06','2026-06-06'),(216,16,620000.00,7.00,'2022-04-04','2027-04-04'),(217,17,410000.00,8.50,'2019-08-08','2024-08-08'),(218,18,810000.00,8.00,'2020-02-20','2025-02-20'),(219,19,920000.00,9.00,'2021-03-03','2026-03-03'),(220,20,100000.00,10.00,'2018-11-11','2023-11-11');
/*!40000 ALTER TABLE `loans` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Dumping events for database 'bankmanagementsystem'
--

--
-- Dumping routines for database 'bankmanagementsystem'
--
/*!50003 DROP PROCEDURE IF EXISTS `GetHighBalanceAccounts` */;
/*!50003 SET @saved_cs_client      = @@character_set_client */ ;
/*!50003 SET @saved_cs_results     = @@character_set_results */ ;
/*!50003 SET @saved_col_connection = @@collation_connection */ ;
/*!50003 SET character_set_client  = utf8mb4 */ ;
/*!50003 SET character_set_results = utf8mb4 */ ;
/*!50003 SET collation_connection  = utf8mb4_0900_ai_ci */ ;
/*!50003 SET @saved_sql_mode       = @@sql_mode */ ;
/*!50003 SET sql_mode              = 'ONLY_FULL_GROUP_BY,STRICT_TRANS_TABLES,NO_ZERO_IN_DATE,NO_ZERO_DATE,ERROR_FOR_DIVISION_BY_ZERO,NO_ENGINE_SUBSTITUTION' */ ;
DELIMITER ;;
CREATE DEFINER=`root`@`localhost` PROCEDURE `GetHighBalanceAccounts`(IN min_balance DECIMAL(10,2))
BEGIN
    SELECT * FROM Accounts
    WHERE balance > min_balance;
END ;;
DELIMITER ;
/*!50003 SET sql_mode              = @saved_sql_mode */ ;
/*!50003 SET character_set_client  = @saved_cs_client */ ;
/*!50003 SET character_set_results = @saved_cs_results */ ;
/*!50003 SET collation_connection  = @saved_col_connection */ ;

--
-- Final view structure for view `customeraccountview`
--

/*!50001 DROP VIEW IF EXISTS `customeraccountview`*/;
/*!50001 SET @saved_cs_client          = @@character_set_client */;
/*!50001 SET @saved_cs_results         = @@character_set_results */;
/*!50001 SET @saved_col_connection     = @@collation_connection */;
/*!50001 SET character_set_client      = utf8mb4 */;
/*!50001 SET character_set_results     = utf8mb4 */;
/*!50001 SET collation_connection      = utf8mb4_0900_ai_ci */;
/*!50001 CREATE ALGORITHM=UNDEFINED */
/*!50013 DEFINER=`root`@`localhost` SQL SECURITY DEFINER */
/*!50001 VIEW `customeraccountview` AS select `customers`.`customer_id` AS `customer_ID`,`customers`.`name` AS `name`,`accounts`.`accountType` AS `accountType`,`accounts`.`balance` AS `balance` from (`customers` join `accounts` on((`customers`.`customer_id` = `accounts`.`customer_id`))) */;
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

-- Dump completed on 2025-04-29 10:41:20
