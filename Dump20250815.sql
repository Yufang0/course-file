CREATE DATABASE  IF NOT EXISTS `yf_crouse` /*!40100 DEFAULT CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci */ /*!80016 DEFAULT ENCRYPTION='N' */;
USE `yf_crouse`;
-- MySQL dump 10.13  Distrib 8.0.43, for Win64 (x86_64)
--
-- Host: localhost    Database: yf_crouse
-- ------------------------------------------------------
-- Server version	9.4.0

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
-- Table structure for table `tb_bas_department`
--

DROP TABLE IF EXISTS `tb_bas_department`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `tb_bas_department` (
  `dept_id` int NOT NULL AUTO_INCREMENT COMMENT '部門ID（PK）',
  `parent_dept_id` int DEFAULT NULL COMMENT '上層部門代碼（FK）',
  `dept_code` varchar(20) DEFAULT NULL COMMENT '部門代碼（UK）',
  `dept_name` varchar(100) NOT NULL COMMENT '部門名稱',
  `dept_level` varchar(10) DEFAULT NULL COMMENT '部門層級（BI、BU、LOB）',
  `manager_emp_id` int DEFAULT NULL COMMENT '部門主管（FK）',
  `is_active` tinyint(1) NOT NULL COMMENT '是否啟用',
  `create_time` datetime NOT NULL COMMENT '建檔時間',
  `create_user` varchar(20) DEFAULT NULL,
  `update_time` datetime DEFAULT NULL COMMENT '最後更新時間',
  `update_user` varchar(20) DEFAULT NULL COMMENT '最後更新人員',
  PRIMARY KEY (`dept_id`),
  UNIQUE KEY `dept_code` (`dept_code`),
  KEY `fk_manager_emp` (`manager_emp_id`),
  KEY `idx_parent_dept_id` (`parent_dept_id`),
  KEY `idx_dept_code` (`dept_code`),
  KEY `idx_dept_name` (`dept_name`),
  KEY `idx_dept_level` (`dept_level`),
  CONSTRAINT `fk_manager_emp` FOREIGN KEY (`manager_emp_id`) REFERENCES `tb_bas_employee` (`emp_id`),
  CONSTRAINT `fk_parent_dept` FOREIGN KEY (`parent_dept_id`) REFERENCES `tb_bas_department` (`dept_id`)
) ENGINE=InnoDB AUTO_INCREMENT=2 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci COMMENT='部門基本資料';
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `tb_bas_department`
--

LOCK TABLES `tb_bas_department` WRITE;
/*!40000 ALTER TABLE `tb_bas_department` DISABLE KEYS */;
INSERT INTO `tb_bas_department` VALUES (1,NULL,'B170','資訊部','BU',NULL,1,'2025-08-04 14:51:35','admin',NULL,NULL);
/*!40000 ALTER TABLE `tb_bas_department` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `tb_bas_employee`
--

DROP TABLE IF EXISTS `tb_bas_employee`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `tb_bas_employee` (
  `emp_id` int NOT NULL AUTO_INCREMENT COMMENT '員工代碼（PK）',
  `emp_code` varchar(20) NOT NULL COMMENT '員工工號（UK）',
  `emp_name` varchar(50) NOT NULL COMMENT '員工姓名',
  `emp_email` varchar(100) DEFAULT NULL,
  `emp_phone` varchar(20) DEFAULT NULL COMMENT '聯絡電話',
  `dept_id` int NOT NULL COMMENT '所屬部門代碼（FK）',
  `job_title` varchar(100) DEFAULT NULL COMMENT '職稱',
  `hire_date` date DEFAULT NULL COMMENT '到職日',
  `resign_date` date DEFAULT NULL COMMENT '離職日',
  `is_active` tinyint(1) NOT NULL COMMENT '是否在職',
  `create_time` datetime NOT NULL COMMENT '建檔時間',
  `create_user` varchar(20) NOT NULL COMMENT '建檔人員',
  `update_time` datetime DEFAULT NULL COMMENT '最後更新時間',
  `update_user` varchar(20) DEFAULT NULL COMMENT '最後更新人員',
  PRIMARY KEY (`emp_id`),
  UNIQUE KEY `emp_code` (`emp_code`),
  KEY `idx_emp_code` (`emp_code`),
  KEY `idx_dept_id` (`dept_id`),
  KEY `idx_is_active` (`is_active`),
  KEY `idx_create_time` (`create_time`),
  CONSTRAINT `fk_emp_dept` FOREIGN KEY (`dept_id`) REFERENCES `tb_bas_department` (`dept_id`)
) ENGINE=InnoDB AUTO_INCREMENT=12 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci COMMENT='員工基本資料';
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `tb_bas_employee`
--

LOCK TABLES `tb_bas_employee` WRITE;
/*!40000 ALTER TABLE `tb_bas_employee` DISABLE KEYS */;
INSERT INTO `tb_bas_employee` VALUES (2,'2500596','瓜瓜','ming@example.com','0912345678',1,'工程師','2024-08-01',NULL,1,'2025-08-04 14:51:54','admin',NULL,NULL),(4,'2500588','ㄚㄚ','01113@systex.com.tw',NULL,1,'分析師','2025-07-07',NULL,1,'2025-08-05 11:55:07','Jinhua','2025-08-06 13:40:29',NULL),(6,'4114222','OwO','OhOhOh@systex.com',NULL,1,'專案經理',NULL,'2025-08-06',0,'2025-08-06 14:50:44','SYS','2025-08-06 14:51:31','yy'),(7,'1133259','王一一','wangyiyi@systex.com','0912345678',1,'人力資源專員',NULL,NULL,1,'2025-08-12 09:43:02','SYSTEM','2025-08-12 09:51:01','yy'),(8,'2400789','鴉鴉鴉','yyy@systex.com',NULL,1,'全端工程師','2024-07-07',NULL,1,'2025-08-12 09:44:36','SYSTEM','2025-08-12 09:44:36',NULL),(9,'2345678','許哈哈','shuhaha@systex.com',NULL,1,'企劃專員','2023-12-12',NULL,1,'2025-08-12 09:47:56','SIS','2025-08-12 09:47:56',NULL),(10,'2500554','哈哈','eve222@systex.com',NULL,1,'專案經理',NULL,NULL,1,'2025-08-12 09:50:23','SYSTEM','2025-08-12 09:50:23',NULL),(11,'2500559','哈哈','eve222@systex.com','0123467',1,'專案經理',NULL,NULL,1,'2025-08-12 10:05:34','SYSTEM','2025-08-12 10:05:34',NULL);
/*!40000 ALTER TABLE `tb_bas_employee` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Dumping routines for database 'yf_crouse'
--
/*!40103 SET TIME_ZONE=@OLD_TIME_ZONE */;

/*!40101 SET SQL_MODE=@OLD_SQL_MODE */;
/*!40014 SET FOREIGN_KEY_CHECKS=@OLD_FOREIGN_KEY_CHECKS */;
/*!40014 SET UNIQUE_CHECKS=@OLD_UNIQUE_CHECKS */;
/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
/*!40111 SET SQL_NOTES=@OLD_SQL_NOTES */;

-- Dump completed on 2025-08-15 11:47:43
