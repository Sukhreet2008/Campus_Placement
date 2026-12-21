-- MySQL dump 10.13  Distrib 8.0.46, for Win64 (x86_64)
--
-- Host: localhost    Database: campus_placement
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
-- Table structure for table `application`
--

DROP TABLE IF EXISTS `application`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `application` (
  `Application_ID` int unsigned NOT NULL AUTO_INCREMENT,
  `Student_ID` int unsigned NOT NULL,
  `Job_ID` int unsigned NOT NULL,
  `Application_Date` datetime NOT NULL,
  `Application_Status` enum('Submitted','Shortlisted','Rejected','Withdrawn','Selected') NOT NULL DEFAULT 'Submitted',
  `Resume_Submitted` varchar(500) DEFAULT NULL,
  `Current_Stage` enum('Application','Assessment','Interview','Final') NOT NULL DEFAULT 'Application',
  PRIMARY KEY (`Application_ID`),
  UNIQUE KEY `Student_ID` (`Student_ID`,`Job_ID`),
  KEY `fk_application_job` (`Job_ID`),
  CONSTRAINT `fk_application_job` FOREIGN KEY (`Job_ID`) REFERENCES `job_posting` (`Job_ID`) ON DELETE RESTRICT ON UPDATE CASCADE,
  CONSTRAINT `fk_application_student` FOREIGN KEY (`Student_ID`) REFERENCES `student` (`Student_ID`) ON DELETE RESTRICT ON UPDATE CASCADE
) ENGINE=InnoDB AUTO_INCREMENT=4 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `application`
--

LOCK TABLES `application` WRITE;
/*!40000 ALTER TABLE `application` DISABLE KEYS */;
INSERT INTO `application` VALUES (1,1,1,'2026-11-18 10:30:00','Shortlisted','aarav_resume.pdf','Interview'),(2,2,1,'2026-11-18 11:00:00','Shortlisted','meera_resume.pdf','Interview');
/*!40000 ALTER TABLE `application` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `company`
--

DROP TABLE IF EXISTS `company`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `company` (
  `Company_ID` int unsigned NOT NULL AUTO_INCREMENT,
  `Company_Name` varchar(150) NOT NULL,
  `Industry` varchar(100) NOT NULL,
  `Company_Email` varchar(254) NOT NULL,
  `Contact_Phone` varchar(25) DEFAULT NULL,
  `Headquarters_City` varchar(100) DEFAULT NULL,
  `Website` varchar(255) DEFAULT NULL,
  `Verification_Status` enum('Pending','Verified','Rejected') NOT NULL DEFAULT 'Pending',
  PRIMARY KEY (`Company_ID`),
  UNIQUE KEY `Company_Name` (`Company_Name`),
  UNIQUE KEY `Company_Email` (`Company_Email`)
) ENGINE=InnoDB AUTO_INCREMENT=2 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `company`
--

LOCK TABLES `company` WRITE;
/*!40000 ALTER TABLE `company` DISABLE KEYS */;
INSERT INTO `company` VALUES (1,'Northstar Technologies','Information Technology','careers@northstar.example','+91-9876500001','Bengaluru','https://northstar.example','Verified');
/*!40000 ALTER TABLE `company` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `department`
--

DROP TABLE IF EXISTS `department`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `department` (
  `Department_ID` int unsigned NOT NULL AUTO_INCREMENT,
  `Department_Name` varchar(100) NOT NULL,
  `Department_Code` varchar(15) NOT NULL,
  `Office_Email` varchar(254) NOT NULL,
  PRIMARY KEY (`Department_ID`),
  UNIQUE KEY `Department_Name` (`Department_Name`),
  UNIQUE KEY `Department_Code` (`Department_Code`),
  UNIQUE KEY `Office_Email` (`Office_Email`)
) ENGINE=InnoDB AUTO_INCREMENT=3 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `department`
--

LOCK TABLES `department` WRITE;
/*!40000 ALTER TABLE `department` DISABLE KEYS */;
INSERT INTO `department` VALUES (1,'Computer Science and Engineering','CSE','cse.office@example.edu'),(2,'Artificial Intelligence and Machine Learning','AIML','aiml.office@example.edu');
/*!40000 ALTER TABLE `department` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `interview_round`
--

DROP TABLE IF EXISTS `interview_round`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `interview_round` (
  `Interview_ID` int unsigned NOT NULL AUTO_INCREMENT,
  `Application_ID` int unsigned NOT NULL,
  `Round_Number` smallint unsigned NOT NULL,
  `Round_Type` varchar(80) NOT NULL,
  `Interview_Date` datetime NOT NULL,
  `Interview_Mode` enum('Online','Offline') NOT NULL,
  `Interview_Status` enum('Scheduled','Completed','Cancelled') NOT NULL DEFAULT 'Scheduled',
  `Result` enum('Pending','Passed','Failed') NOT NULL DEFAULT 'Pending',
  `Remarks` text,
  PRIMARY KEY (`Interview_ID`),
  UNIQUE KEY `Application_ID` (`Application_ID`,`Round_Number`),
  CONSTRAINT `fk_interview_application` FOREIGN KEY (`Application_ID`) REFERENCES `application` (`Application_ID`) ON DELETE CASCADE ON UPDATE CASCADE,
  CONSTRAINT `interview_round_chk_1` CHECK ((`Round_Number` >= 1))
) ENGINE=InnoDB AUTO_INCREMENT=2 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `interview_round`
--

LOCK TABLES `interview_round` WRITE;
/*!40000 ALTER TABLE `interview_round` DISABLE KEYS */;
INSERT INTO `interview_round` VALUES (1,1,1,'Technical','2026-12-11 11:00:00','Online','Scheduled','Pending','First technical round');
/*!40000 ALTER TABLE `interview_round` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `job_eligible_department`
--

DROP TABLE IF EXISTS `job_eligible_department`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `job_eligible_department` (
  `Job_ID` int unsigned NOT NULL,
  `Department_ID` int unsigned NOT NULL,
  PRIMARY KEY (`Job_ID`,`Department_ID`),
  KEY `fk_jed_department` (`Department_ID`),
  CONSTRAINT `fk_jed_department` FOREIGN KEY (`Department_ID`) REFERENCES `department` (`Department_ID`) ON DELETE RESTRICT ON UPDATE CASCADE,
  CONSTRAINT `fk_jed_job` FOREIGN KEY (`Job_ID`) REFERENCES `job_posting` (`Job_ID`) ON DELETE CASCADE ON UPDATE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `job_eligible_department`
--

LOCK TABLES `job_eligible_department` WRITE;
/*!40000 ALTER TABLE `job_eligible_department` DISABLE KEYS */;
INSERT INTO `job_eligible_department` VALUES (1,1),(1,2);
/*!40000 ALTER TABLE `job_eligible_department` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `job_posting`
--

DROP TABLE IF EXISTS `job_posting`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `job_posting` (
  `Job_ID` int unsigned NOT NULL AUTO_INCREMENT,
  `Job_Title` varchar(150) NOT NULL,
  `Job_Type` enum('Full_Time','Part_Time','Internship','Contract','Other') NOT NULL,
  `Description` text,
  `Work_Location` varchar(150) NOT NULL,
  `Salary_Package` decimal(12,2) NOT NULL,
  `Minimum_CGPA` decimal(4,2) NOT NULL,
  `Graduation_Year_Requirement` smallint unsigned DEFAULT NULL,
  `Application_Deadline` date NOT NULL,
  `Job_Status` enum('Draft','Open','Closed','Filled') NOT NULL DEFAULT 'Draft',
  `Drive_ID` int unsigned NOT NULL,
  PRIMARY KEY (`Job_ID`),
  KEY `fk_job_drive` (`Drive_ID`),
  CONSTRAINT `fk_job_drive` FOREIGN KEY (`Drive_ID`) REFERENCES `recruitment_drive` (`Drive_ID`) ON DELETE RESTRICT ON UPDATE CASCADE,
  CONSTRAINT `job_posting_chk_1` CHECK ((`Salary_Package` >= 0)),
  CONSTRAINT `job_posting_chk_2` CHECK ((`Minimum_CGPA` between 0 and 10))
) ENGINE=InnoDB AUTO_INCREMENT=2 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `job_posting`
--

LOCK TABLES `job_posting` WRITE;
/*!40000 ALTER TABLE `job_posting` DISABLE KEYS */;
INSERT INTO `job_posting` VALUES (1,'Graduate Software Engineer','Full_Time','Entry-level software engineering role','Bengaluru',850000.00,7.50,2027,'2026-12-05','Open',1);
/*!40000 ALTER TABLE `job_posting` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `job_required_skill`
--

DROP TABLE IF EXISTS `job_required_skill`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `job_required_skill` (
  `Job_ID` int unsigned NOT NULL,
  `Skill_ID` int unsigned NOT NULL,
  PRIMARY KEY (`Job_ID`,`Skill_ID`),
  KEY `fk_jrs_skill` (`Skill_ID`),
  CONSTRAINT `fk_jrs_job` FOREIGN KEY (`Job_ID`) REFERENCES `job_posting` (`Job_ID`) ON DELETE CASCADE ON UPDATE CASCADE,
  CONSTRAINT `fk_jrs_skill` FOREIGN KEY (`Skill_ID`) REFERENCES `skill` (`Skill_ID`) ON DELETE RESTRICT ON UPDATE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `job_required_skill`
--

LOCK TABLES `job_required_skill` WRITE;
/*!40000 ALTER TABLE `job_required_skill` DISABLE KEYS */;
INSERT INTO `job_required_skill` VALUES (1,1),(1,2);
/*!40000 ALTER TABLE `job_required_skill` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `offer`
--

DROP TABLE IF EXISTS `offer`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `offer` (
  `Offer_ID` int unsigned NOT NULL AUTO_INCREMENT,
  `Application_ID` int unsigned NOT NULL,
  `Offer_Date` date NOT NULL,
  `Joining_Date` date DEFAULT NULL,
  `Offered_CTC` decimal(12,2) NOT NULL,
  `Offer_Status` enum('Issued','Accepted','Declined','Expired') NOT NULL DEFAULT 'Issued',
  `Offer_Reference_No` varchar(60) NOT NULL,
  PRIMARY KEY (`Offer_ID`),
  UNIQUE KEY `Application_ID` (`Application_ID`),
  UNIQUE KEY `Offer_Reference_No` (`Offer_Reference_No`),
  CONSTRAINT `fk_offer_application` FOREIGN KEY (`Application_ID`) REFERENCES `application` (`Application_ID`) ON DELETE RESTRICT ON UPDATE CASCADE,
  CONSTRAINT `offer_chk_1` CHECK ((`Offered_CTC` >= 0)),
  CONSTRAINT `offer_chk_2` CHECK (((`Joining_Date` is null) or (`Joining_Date` >= `Offer_Date`)))
) ENGINE=InnoDB AUTO_INCREMENT=2 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `offer`
--

LOCK TABLES `offer` WRITE;
/*!40000 ALTER TABLE `offer` DISABLE KEYS */;
INSERT INTO `offer` VALUES (1,1,'2026-12-20','2027-07-01',850000.00,'Accepted','NST-2026-0001');
/*!40000 ALTER TABLE `offer` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `placement_officer`
--

DROP TABLE IF EXISTS `placement_officer`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `placement_officer` (
  `Officer_ID` int unsigned NOT NULL AUTO_INCREMENT,
  `Officer_Name` varchar(120) NOT NULL,
  `Email` varchar(254) NOT NULL,
  `Phone` varchar(25) DEFAULT NULL,
  `Designation` varchar(100) NOT NULL,
  PRIMARY KEY (`Officer_ID`),
  UNIQUE KEY `Email` (`Email`)
) ENGINE=InnoDB AUTO_INCREMENT=2 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `placement_officer`
--

LOCK TABLES `placement_officer` WRITE;
/*!40000 ALTER TABLE `placement_officer` DISABLE KEYS */;
INSERT INTO `placement_officer` VALUES (1,'Ritika Malhotra','ritika.officer@example.edu','+91-9876500002','Placement Officer');
/*!40000 ALTER TABLE `placement_officer` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `placement_record`
--

DROP TABLE IF EXISTS `placement_record`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `placement_record` (
  `Placement_ID` int unsigned NOT NULL AUTO_INCREMENT,
  `Student_ID` int unsigned NOT NULL,
  `Offer_ID` int unsigned NOT NULL,
  `Placement_Date` date NOT NULL,
  `Placement_Status` enum('Confirmed','Pending','Cancelled') NOT NULL DEFAULT 'Pending',
  `Joining_Status` enum('Not_Joined','Joined','Deferred') NOT NULL DEFAULT 'Not_Joined',
  PRIMARY KEY (`Placement_ID`),
  UNIQUE KEY `Student_ID` (`Student_ID`),
  UNIQUE KEY `Offer_ID` (`Offer_ID`),
  CONSTRAINT `fk_placement_offer` FOREIGN KEY (`Offer_ID`) REFERENCES `offer` (`Offer_ID`) ON DELETE RESTRICT ON UPDATE CASCADE,
  CONSTRAINT `fk_placement_student` FOREIGN KEY (`Student_ID`) REFERENCES `student` (`Student_ID`) ON DELETE RESTRICT ON UPDATE CASCADE
) ENGINE=InnoDB AUTO_INCREMENT=2 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `placement_record`
--

LOCK TABLES `placement_record` WRITE;
/*!40000 ALTER TABLE `placement_record` DISABLE KEYS */;
INSERT INTO `placement_record` VALUES (1,1,1,'2026-12-21','Confirmed','Not_Joined');
/*!40000 ALTER TABLE `placement_record` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `recruitment_drive`
--

DROP TABLE IF EXISTS `recruitment_drive`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `recruitment_drive` (
  `Drive_ID` int unsigned NOT NULL AUTO_INCREMENT,
  `Drive_Name` varchar(150) NOT NULL,
  `Drive_Date` date NOT NULL,
  `Registration_Deadline` date DEFAULT NULL,
  `Closing_Date` date NOT NULL,
  `Drive_Status` enum('Planned','Open','Ongoing','Completed','Cancelled') NOT NULL DEFAULT 'Planned',
  `Venue` varchar(200) DEFAULT NULL,
  `Company_ID` int unsigned NOT NULL,
  `Officer_ID` int unsigned NOT NULL,
  PRIMARY KEY (`Drive_ID`),
  KEY `fk_drive_company` (`Company_ID`),
  KEY `fk_drive_officer` (`Officer_ID`),
  CONSTRAINT `fk_drive_company` FOREIGN KEY (`Company_ID`) REFERENCES `company` (`Company_ID`) ON DELETE RESTRICT ON UPDATE CASCADE,
  CONSTRAINT `fk_drive_officer` FOREIGN KEY (`Officer_ID`) REFERENCES `placement_officer` (`Officer_ID`) ON DELETE RESTRICT ON UPDATE CASCADE,
  CONSTRAINT `recruitment_drive_chk_1` CHECK (((`Registration_Deadline` is null) or (`Registration_Deadline` <= `Closing_Date`)))
) ENGINE=InnoDB AUTO_INCREMENT=2 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `recruitment_drive`
--

LOCK TABLES `recruitment_drive` WRITE;
/*!40000 ALTER TABLE `recruitment_drive` DISABLE KEYS */;
INSERT INTO `recruitment_drive` VALUES (1,'Northstar Campus Drive 2027','2026-12-10','2026-12-01','2026-12-15','Open','Henry Ford Hall',1,1);
/*!40000 ALTER TABLE `recruitment_drive` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `skill`
--

DROP TABLE IF EXISTS `skill`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `skill` (
  `Skill_ID` int unsigned NOT NULL AUTO_INCREMENT,
  `Skill_Name` varchar(100) NOT NULL,
  `Skill_Category` enum('Technical','Communication','Management','Other') NOT NULL,
  `Description` varchar(500) DEFAULT NULL,
  PRIMARY KEY (`Skill_ID`),
  UNIQUE KEY `Skill_Name` (`Skill_Name`)
) ENGINE=InnoDB AUTO_INCREMENT=4 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `skill`
--

LOCK TABLES `skill` WRITE;
/*!40000 ALTER TABLE `skill` DISABLE KEYS */;
INSERT INTO `skill` VALUES (1,'Java','Technical','Object-oriented programming language'),(2,'SQL','Technical','Relational database query language'),(3,'Communication','Communication','Professional communication');
/*!40000 ALTER TABLE `skill` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `student`
--

DROP TABLE IF EXISTS `student`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `student` (
  `Student_ID` int unsigned NOT NULL AUTO_INCREMENT,
  `Roll_No` varchar(30) NOT NULL,
  `First_Name` varchar(60) NOT NULL,
  `Last_Name` varchar(60) NOT NULL,
  `Email` varchar(254) NOT NULL,
  `Date_of_Birth` date DEFAULT NULL,
  `Graduation_Year` smallint unsigned NOT NULL,
  `CGPA` decimal(4,2) NOT NULL,
  `Resume` varchar(500) DEFAULT NULL,
  `Placement_Status` enum('Not_Placed','Placed','Withdrawn') NOT NULL DEFAULT 'Not_Placed',
  `Department_ID` int unsigned NOT NULL,
  PRIMARY KEY (`Student_ID`),
  UNIQUE KEY `Roll_No` (`Roll_No`),
  UNIQUE KEY `Email` (`Email`),
  KEY `fk_student_department` (`Department_ID`),
  CONSTRAINT `fk_student_department` FOREIGN KEY (`Department_ID`) REFERENCES `department` (`Department_ID`) ON DELETE RESTRICT ON UPDATE CASCADE,
  CONSTRAINT `student_chk_1` CHECK ((`CGPA` between 0 and 10))
) ENGINE=InnoDB AUTO_INCREMENT=5 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `student`
--

LOCK TABLES `student` WRITE;
/*!40000 ALTER TABLE `student` DISABLE KEYS */;
INSERT INTO `student` VALUES (1,'2510992601','Aarav','Sharma','aarav.sharma@example.edu','2005-04-12',2027,8.70,'aarav_resume.pdf','Placed',1),(2,'2510992602','Meera','Kapoor','meera.kapoor@example.edu','2005-09-03',2027,9.10,'meera_resume.pdf','Not_Placed',2);
/*!40000 ALTER TABLE `student` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `student_skill`
--

DROP TABLE IF EXISTS `student_skill`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `student_skill` (
  `Student_Skill_ID` int unsigned NOT NULL AUTO_INCREMENT,
  `Student_ID` int unsigned NOT NULL,
  `Skill_ID` int unsigned NOT NULL,
  `Proficiency_Level` enum('Beginner','Intermediate','Advanced') NOT NULL,
  `Years_of_Experience` decimal(4,1) NOT NULL,
  PRIMARY KEY (`Student_Skill_ID`),
  UNIQUE KEY `Student_ID` (`Student_ID`,`Skill_ID`),
  KEY `fk_ss_skill` (`Skill_ID`),
  CONSTRAINT `fk_ss_skill` FOREIGN KEY (`Skill_ID`) REFERENCES `skill` (`Skill_ID`) ON DELETE RESTRICT ON UPDATE CASCADE,
  CONSTRAINT `fk_ss_student` FOREIGN KEY (`Student_ID`) REFERENCES `student` (`Student_ID`) ON DELETE CASCADE ON UPDATE CASCADE,
  CONSTRAINT `student_skill_chk_1` CHECK ((`Years_of_Experience` >= 0))
) ENGINE=InnoDB AUTO_INCREMENT=4 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `student_skill`
--

LOCK TABLES `student_skill` WRITE;
/*!40000 ALTER TABLE `student_skill` DISABLE KEYS */;
INSERT INTO `student_skill` VALUES (1,1,1,'Intermediate',1.0),(2,1,2,'Intermediate',1.0),(3,2,2,'Advanced',2.0);
/*!40000 ALTER TABLE `student_skill` ENABLE KEYS */;
UNLOCK TABLES;
/*!40103 SET TIME_ZONE=@OLD_TIME_ZONE */;

/*!40101 SET SQL_MODE=@OLD_SQL_MODE */;
/*!40014 SET FOREIGN_KEY_CHECKS=@OLD_FOREIGN_KEY_CHECKS */;
/*!40014 SET UNIQUE_CHECKS=@OLD_UNIQUE_CHECKS */;
/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
/*!40111 SET SQL_NOTES=@OLD_SQL_NOTES */;

-- Dump completed on 2026-12-21 14:11:20
