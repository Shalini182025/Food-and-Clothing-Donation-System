
CREATE DATABASE IF NOT EXISTS food_wastage;
USE food_wastage;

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
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `add_deliveryperson` (
  `ID` int unsigned NOT NULL AUTO_INCREMENT,
  `dname` varchar(45) NOT NULL,
  `Gen` varchar(45) NOT NULL,
  `mail` varchar(45) NOT NULL,
  `Pass` varchar(45) NOT NULL,
  `num` varchar(45) NOT NULL,
  `address` varchar(500) NOT NULL,
  `sts` varchar(45) NOT NULL,
  `img` longblob NOT NULL,
  `lat` varchar(45) NOT NULL,
  `lan` varchar(45) NOT NULL,
  PRIMARY KEY (`ID`)
) ENGINE=InnoDB AUTO_INCREMENT=3 DEFAULT CHARSET=latin1;
/*!40101 SET character_set_client = @saved_cs_client */;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `allocate_deliveryclothes` (
  `id` int NOT NULL AUTO_INCREMENT,
  `SID` varchar(50) DEFAULT NULL,
  `f_name` varchar(100) DEFAULT NULL,
  `Mail_id` varchar(150) DEFAULT NULL,
  `number` varchar(20) DEFAULT NULL,
  `loc1` varchar(500) DEFAULT NULL,
  `lat` varchar(50) DEFAULT NULL,
  `lan` varchar(50) DEFAULT NULL,
  `FTYPE` varchar(100) DEFAULT NULL,
  `fitem` varchar(200) DEFAULT NULL,
  `fname` varchar(100) DEFAULT NULL,
  `num` varchar(20) DEFAULT NULL,
  `Mailid` varchar(150) DEFAULT NULL,
  `add` varchar(255) DEFAULT NULL,
  `dname` varchar(100) DEFAULT NULL,
  `mail` varchar(150) DEFAULT NULL,
  `route1` varchar(200) DEFAULT NULL,
  `route2` varchar(200) DEFAULT NULL,
  `status1` varchar(50) DEFAULT '',
  `status2` varchar(50) DEFAULT '',
  `cmp` varchar(10) DEFAULT 'NO',
  `request_id` varchar(45) DEFAULT NULL,
  `orphan_lat` varchar(45) DEFAULT NULL,
  `orphan_lan` varchar(45) DEFAULT NULL,
  `delivery_lat` varchar(45) DEFAULT NULL,
  `delivery_lan` varchar(45) DEFAULT NULL,
  `lat1` varchar(45) DEFAULT NULL,
  `lan1` varchar(45) DEFAULT NULL,
  `lat2` varchar(45) DEFAULT NULL,
  `lan2` varchar(45) DEFAULT NULL,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=2 DEFAULT CHARSET=latin1;
/*!40101 SET character_set_client = @saved_cs_client */;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `allocate_deliveryhotel` (
  `BID` int unsigned NOT NULL AUTO_INCREMENT,
  `UID` varchar(45) NOT NULL,
  `h_name` varchar(45) NOT NULL,
  `Mail_id` varchar(45) NOT NULL,
  `number` varchar(45) NOT NULL,
  `loc1` varchar(200) NOT NULL,
  `lat` varchar(100) NOT NULL,
  `lan` varchar(100) NOT NULL,
  `FTYPE` varchar(45) NOT NULL,
  `fitem` varchar(45) NOT NULL,
  `fname` varchar(45) NOT NULL,
  `num` varchar(45) NOT NULL,
  `Mailid` varchar(45) NOT NULL,
  `add` varchar(435) NOT NULL,
  `dname` varchar(45) NOT NULL,
  `mail` varchar(45) NOT NULL,
  `route1` varchar(454) NOT NULL,
  `route2` varchar(454) NOT NULL,
  `status1` varchar(45) NOT NULL,
  `status2` varchar(45) NOT NULL,
  `cmp` varchar(45) NOT NULL,
  `orphan_lat` varchar(45) NOT NULL,
  `orphan_lan` varchar(45) NOT NULL,
  `delivery_lat` varchar(45) NOT NULL,
  `delivery_lan` varchar(45) NOT NULL,
  `lat1` varchar(45) NOT NULL,
  `lan1` varchar(45) NOT NULL,
  `lat2` varchar(45) NOT NULL,
  `lan2` varchar(45) NOT NULL,
  PRIMARY KEY (`BID`)
) ENGINE=InnoDB AUTO_INCREMENT=2 DEFAULT CHARSET=latin1;
/*!40101 SET character_set_client = @saved_cs_client */;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `allocate_deliveryuser` (
  `ID` int unsigned NOT NULL AUTO_INCREMENT,
  `SID` varchar(45) NOT NULL,
  `f_name` varchar(45) NOT NULL,
  `Mail_id` varchar(45) NOT NULL,
  `number` varchar(45) NOT NULL,
  `loc1` varchar(200) NOT NULL,
  `lat` varchar(100) NOT NULL,
  `lan` varchar(100) NOT NULL,
  `FTYPE` varchar(45) NOT NULL,
  `fitem` varchar(45) NOT NULL,
  `fname` varchar(45) NOT NULL,
  `num` varchar(45) NOT NULL,
  `Mailid` varchar(45) NOT NULL,
  `add` varchar(465) NOT NULL,
  `dname` varchar(45) NOT NULL,
  `mail` varchar(45) NOT NULL,
  `route1` varchar(455) NOT NULL,
  `route2` varchar(455) NOT NULL,
  `status1` varchar(45) NOT NULL,
  `status2` varchar(45) NOT NULL,
  `cmp` varchar(45) NOT NULL,
  `orphan_lat` varchar(45) NOT NULL,
  `orphan_lan` varchar(45) NOT NULL,
  `delivery_lat` varchar(45) NOT NULL,
  `delivery_lan` varchar(45) NOT NULL,
  `lat1` varchar(45) NOT NULL,
  `lan1` varchar(45) NOT NULL,
  `lat2` varchar(45) NOT NULL,
  `lan2` varchar(45) NOT NULL,
  PRIMARY KEY (`ID`)
) ENGINE=InnoDB DEFAULT CHARSET=latin1;
/*!40101 SET character_set_client = @saved_cs_client */;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `clothes_donations` (
  `id` int NOT NULL AUTO_INCREMENT,
  `donor_id` int NOT NULL,
  `donor_name` varchar(100) NOT NULL,
  `clothes_type` varchar(50) NOT NULL,
  `target_group` varchar(20) NOT NULL,
  `size` varchar(10) NOT NULL,
  `condition_clothes` varchar(20) NOT NULL,
  `color` varchar(30) DEFAULT NULL,
  `brand` varchar(50) DEFAULT NULL,
  `description` text,
  `quantity` int NOT NULL,
  `image` longblob,
  `sts` varchar(10) NOT NULL,
  `donor_num` varchar(45) NOT NULL,
  `address` varchar(500) NOT NULL,
  `lat` varchar(45) NOT NULL,
  `lan` varchar(45) NOT NULL,
  `donor_mail` varchar(45) NOT NULL,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=4 DEFAULT CHARSET=latin1;
/*!40101 SET character_set_client = @saved_cs_client */;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `donar_reg` (
  `s_no` int unsigned NOT NULL AUTO_INCREMENT,
  `fname` varchar(45) NOT NULL,
  `Gen` varchar(45) NOT NULL,
  `Mailid` varchar(45) NOT NULL,
  `Pass` varchar(45) NOT NULL,
  `inputDate` varchar(45) NOT NULL,
  `num` varchar(45) NOT NULL,
  `add` varchar(45) NOT NULL,
  `sts` varchar(45) NOT NULL,
  `img` longblob NOT NULL,
  PRIMARY KEY (`s_no`)
) ENGINE=InnoDB DEFAULT CHARSET=latin1;
/*!40101 SET character_set_client = @saved_cs_client */;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `donation_payments` (
  `payment_id` int NOT NULL AUTO_INCREMENT,
  `donor_id` int DEFAULT NULL,
  `donor_name` varchar(100) DEFAULT NULL,
  `donor_email` varchar(100) DEFAULT NULL,
  `orphan_id` int DEFAULT NULL,
  `orphan_name` varchar(100) DEFAULT NULL,
  `request_id` int DEFAULT NULL,
  `amount` decimal(10,2) DEFAULT NULL,
  `payment_date` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP,
  `status` varchar(20) DEFAULT 'SUCCESS',
  PRIMARY KEY (`payment_id`)
) ENGINE=InnoDB DEFAULT CHARSET=latin1;
/*!40101 SET character_set_client = @saved_cs_client */;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `donor_account` (
  `acc_id` int NOT NULL AUTO_INCREMENT,
  `donor_id` int NOT NULL,
  `donor_name` varchar(100) NOT NULL,
  `donor_email` varchar(150) NOT NULL,
  `Card_Type` varchar(20) NOT NULL,
  `Card_Brand` varchar(50) NOT NULL,
  `Cardholder_Name` varchar(100) NOT NULL,
  `Card_Number` varchar(20) NOT NULL,
  `Expire_Date` varchar(7) NOT NULL,
  `Cvv` varchar(5) NOT NULL,
  `Pin` varchar(10) NOT NULL,
  `Amount` varchar(45) NOT NULL,
  `status` varchar(45) NOT NULL,
  PRIMARY KEY (`acc_id`)
) ENGINE=InnoDB DEFAULT CHARSET=latin1;
/*!40101 SET character_set_client = @saved_cs_client */;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `donor_item_donations` (
  `donation_id` int NOT NULL AUTO_INCREMENT,
  `request_id` int NOT NULL,
  `orphan_id` int NOT NULL,
  `orphan_email` varchar(100) NOT NULL,
  `donor_name` varchar(100) NOT NULL,
  `donor_email` varchar(100) NOT NULL,
  `item_sent` varchar(200) NOT NULL,
  `item_description` text NOT NULL,
  `target_audience` varchar(100) DEFAULT NULL,
  `urgency_level` varchar(50) DEFAULT NULL,
  `donated_date` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP,
  PRIMARY KEY (`donation_id`)
) ENGINE=InnoDB DEFAULT CHARSET=latin1;
/*!40101 SET character_set_client = @saved_cs_client */;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `donor_responses` (
  `response_id` int NOT NULL AUTO_INCREMENT,
  `request_id` int NOT NULL,
  `donor_name` varchar(100) NOT NULL,
  `donor_email` varchar(100) NOT NULL,
  `donor_contact` varchar(15) NOT NULL,
  `response_description` text NOT NULL,
  `response_date` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP,
  PRIMARY KEY (`response_id`)
) ENGINE=InnoDB DEFAULT CHARSET=latin1;
/*!40101 SET character_set_client = @saved_cs_client */;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `donor_transactions` (
  `trans_id` int NOT NULL AUTO_INCREMENT,
  `donor_id` int NOT NULL,
  `donor_name` varchar(100) DEFAULT NULL,
  `donor_email` varchar(100) DEFAULT NULL,
  `orphan_id` int NOT NULL,
  `orphan_name` varchar(100) DEFAULT NULL,
  `orphan_email` varchar(100) DEFAULT NULL,
  `request_id` int NOT NULL,
  `amount` double NOT NULL,
  `trans_date` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP,
  PRIMARY KEY (`trans_id`)
) ENGINE=InnoDB DEFAULT CHARSET=latin1;
/*!40101 SET character_set_client = @saved_cs_client */;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `food_upload` (
  `S_no` int unsigned NOT NULL AUTO_INCREMENT,
  `f_name` varchar(45) NOT NULL,
  `Mail_id` varchar(45) NOT NULL,
  `number` varchar(45) NOT NULL,
  `loc1` varchar(975) NOT NULL,
  `lat` varchar(45) NOT NULL,
  `lan` varchar(45) NOT NULL,
  `FTYPE` varchar(45) NOT NULL,
  `Image` longblob NOT NULL,
  `sts` varchar(45) NOT NULL,
  `R_Time` varchar(45) NOT NULL,
  `fitem` varchar(45) NOT NULL,
  `expiry_datetime` datetime NOT NULL,
  `status2` varchar(45) NOT NULL,
  PRIMARY KEY (`S_no`)
) ENGINE=InnoDB AUTO_INCREMENT=6 DEFAULT CHARSET=latin1;
/*!40101 SET character_set_client = @saved_cs_client */;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `hotel_reg` (
  `ID` int unsigned NOT NULL AUTO_INCREMENT,
  `hname` varchar(45) NOT NULL,
  `Mailid` varchar(45) NOT NULL,
  `Pass` varchar(45) NOT NULL,
  `num` varchar(45) NOT NULL,
  `add` varchar(45) NOT NULL,
  `img` longblob NOT NULL,
  `sts` varchar(45) NOT NULL,
  `doc_type` varchar(45) NOT NULL,
  `doc_img` longblob NOT NULL,
  PRIMARY KEY (`ID`)
) ENGINE=InnoDB AUTO_INCREMENT=2 DEFAULT CHARSET=latin1;
/*!40101 SET character_set_client = @saved_cs_client */;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `hotel_reqorphnage` (
  `UID` int unsigned NOT NULL AUTO_INCREMENT,
  `ID` varchar(45) NOT NULL,
  `h_name` varchar(45) NOT NULL,
  `Mail_id` varchar(45) NOT NULL,
  `number` varchar(95) NOT NULL,
  `loc1` varchar(200) NOT NULL,
  `lat` varchar(100) NOT NULL,
  `lan` varchar(100) NOT NULL,
  `FTYPE` varchar(45) NOT NULL,
  `fitem` varchar(45) NOT NULL,
  `fname` varchar(45) NOT NULL,
  `num` varchar(45) NOT NULL,
  `Mailid` varchar(45) NOT NULL,
  `add` varchar(100) NOT NULL,
  `sts` varchar(45) NOT NULL,
  `delivery_status` varchar(45) NOT NULL,
  `orphan_lat` varchar(45) NOT NULL,
  `orphan_lan` varchar(45) NOT NULL,
  PRIMARY KEY (`UID`) USING BTREE
) ENGINE=InnoDB AUTO_INCREMENT=2 DEFAULT CHARSET=latin1;
/*!40101 SET character_set_client = @saved_cs_client */;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `hotel_review` (
  `ID` int unsigned NOT NULL AUTO_INCREMENT,
  `sentence` varchar(255) NOT NULL,
  `date` varchar(45) NOT NULL,
  `totalScore` double NOT NULL,
  `s1` longtext NOT NULL,
  `s2` longtext NOT NULL,
  `ss1` longtext NOT NULL,
  `totalScore1` double NOT NULL,
  `ss2` longtext NOT NULL,
  `s3` longtext NOT NULL,
  `positiveScore` double NOT NULL,
  `negativeScore` double NOT NULL,
  `neutralScore` double NOT NULL,
  `allocated_id` varchar(45) NOT NULL,
  PRIMARY KEY (`ID`)
) ENGINE=InnoDB DEFAULT CHARSET=latin1;
/*!40101 SET character_set_client = @saved_cs_client */;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `hotelfood_upload` (
  `ID` int unsigned NOT NULL AUTO_INCREMENT,
  `h_name` varchar(45) NOT NULL,
  `Mail_id` varchar(45) NOT NULL,
  `number` varchar(45) NOT NULL,
  `loc1` varchar(95) NOT NULL,
  `lat` varchar(45) NOT NULL,
  `lan` varchar(45) NOT NULL,
  `FTYPE` varchar(45) NOT NULL,
  `Image` longblob NOT NULL,
  `sts` varchar(45) NOT NULL,
  `R_Time` varchar(45) NOT NULL,
  `fitem` varchar(45) NOT NULL,
  `expiry_datetime` datetime NOT NULL,
  `status2` varchar(45) NOT NULL,
  PRIMARY KEY (`ID`)
) ENGINE=InnoDB AUTO_INCREMENT=2 DEFAULT CHARSET=latin1;
/*!40101 SET character_set_client = @saved_cs_client */;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `orphan_requests` (
  `request_id` int NOT NULL AUTO_INCREMENT,
  `orphan_id` int NOT NULL,
  `orphan_name` varchar(100) NOT NULL,
  `orphan_email` varchar(100) NOT NULL,
  `category` enum('Education','Sports','Groceries','Others') NOT NULL,
  `item_description` text NOT NULL,
  `target_audience` varchar(100) DEFAULT NULL,
  `urgency_level` enum('Low','Medium','High') DEFAULT 'Medium',
  `address` varchar(255) DEFAULT NULL,
  `latitude` varchar(50) DEFAULT NULL,
  `longitude` varchar(50) DEFAULT NULL,
  `contact_number` varchar(20) DEFAULT NULL,
  `request_date` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP,
  `status` varchar(45) NOT NULL,
  `requested_amount` varchar(45) NOT NULL,
  `payment_note` varchar(45) NOT NULL,
  `payement_status` varchar(45) NOT NULL,
  PRIMARY KEY (`request_id`)
) ENGINE=InnoDB DEFAULT CHARSET=latin1;
/*!40101 SET character_set_client = @saved_cs_client */;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `orphanage_account` (
  `orp_acc_id` int NOT NULL AUTO_INCREMENT,
  `orphan_id` int NOT NULL,
  `orphan_name` varchar(100) NOT NULL,
  `orphan_email` varchar(150) NOT NULL,
  `Card_Type` varchar(20) NOT NULL,
  `Card_Brand` varchar(50) NOT NULL,
  `Cardholder_Name` varchar(100) NOT NULL,
  `Card_Number` varchar(20) NOT NULL,
  `Expire_Date` varchar(7) NOT NULL,
  `Cvv` varchar(5) NOT NULL,
  `Pin` varchar(10) NOT NULL,
  `Amount` varchar(45) NOT NULL,
  `status` varchar(45) NOT NULL,
  PRIMARY KEY (`orp_acc_id`)
) ENGINE=InnoDB DEFAULT CHARSET=latin1;
/*!40101 SET character_set_client = @saved_cs_client */;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `orphanage_reg` (
  `s_no` int unsigned NOT NULL AUTO_INCREMENT,
  `fname` varchar(45) NOT NULL,
  `Mailid` varchar(45) NOT NULL,
  `Pass` varchar(45) NOT NULL,
  `num` varchar(45) NOT NULL,
  `add` varchar(450) NOT NULL,
  `sts` varchar(45) NOT NULL,
  `img` longblob NOT NULL,
  `lat` varchar(45) NOT NULL,
  `lan` varchar(45) NOT NULL,
  `doc_img` longblob NOT NULL,
  `doc_type` varchar(455) NOT NULL,
  `aadhar` varchar(45) NOT NULL,
  PRIMARY KEY (`s_no`)
) ENGINE=InnoDB AUTO_INCREMENT=3 DEFAULT CHARSET=latin1;
/*!40101 SET character_set_client = @saved_cs_client */;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `register` (
  `s_no` int unsigned NOT NULL AUTO_INCREMENT,
  `fname` varchar(45) NOT NULL,
  `Gen` varchar(45) NOT NULL,
  `Mailid` varchar(45) NOT NULL,
  `Pass` varchar(45) NOT NULL,
  `inputDate` varchar(45) NOT NULL,
  `num` varchar(45) NOT NULL,
  `add` varchar(45) NOT NULL,
  `sts` varchar(45) NOT NULL,
  `img` longblob NOT NULL,
  `doc_img` longblob NOT NULL,
  `doc_type` varchar(45) NOT NULL,
  PRIMARY KEY (`s_no`)
) ENGINE=InnoDB AUTO_INCREMENT=2 DEFAULT CHARSET=latin1;
/*!40101 SET character_set_client = @saved_cs_client */;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `rply` (
  `id` int unsigned NOT NULL AUTO_INCREMENT,
  `orphan_name` varchar(45) NOT NULL,
  `orphan_mail` varchar(45) NOT NULL,
  `delivery_id` varchar(45) NOT NULL,
  `query` text NOT NULL,
  `status` varchar(45) NOT NULL,
  `ans` text NOT NULL,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=latin1;
/*!40101 SET character_set_client = @saved_cs_client */;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `user_req_clothes` (
  `URC` int unsigned NOT NULL AUTO_INCREMENT,
  `clothes_id` int unsigned NOT NULL,
  `D_Name` varchar(45) NOT NULL,
  `Clothe_Type` varchar(45) NOT NULL,
  `Gender` varchar(45) NOT NULL,
  `Orph_Name` varchar(45) NOT NULL,
  `Orph_Number` varchar(45) NOT NULL,
  `Orph_Mailid` varchar(45) NOT NULL,
  `Orph_Address` varchar(450) NOT NULL,
  `donor_id` varchar(45) NOT NULL,
  `sts` varchar(45) NOT NULL,
  `number` varchar(45) NOT NULL,
  `address` varchar(255) NOT NULL,
  `lat` varchar(45) NOT NULL,
  `lan` varchar(45) NOT NULL,
  `donor_mail` varchar(289) NOT NULL,
  `delivery_status` varchar(45) NOT NULL,
  `orphan_lat` varchar(45) NOT NULL,
  `orphan_lan` varchar(45) NOT NULL,
  PRIMARY KEY (`URC`)
) ENGINE=InnoDB AUTO_INCREMENT=4 DEFAULT CHARSET=latin1;
/*!40101 SET character_set_client = @saved_cs_client */;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `user_reqorphnage` (
  `SID` int unsigned NOT NULL AUTO_INCREMENT,
  `S_no` varchar(45) NOT NULL,
  `f_name` varchar(45) NOT NULL,
  `Mail_id` varchar(45) NOT NULL,
  `number` varchar(45) NOT NULL,
  `loc1` varchar(200) NOT NULL,
  `lat` varchar(200) NOT NULL,
  `lan` varchar(200) NOT NULL,
  `FTYPE` varchar(45) NOT NULL,
  `fitem` varchar(45) NOT NULL,
  `fname` varchar(45) NOT NULL,
  `num` varchar(45) NOT NULL,
  `Mailid` varchar(45) NOT NULL,
  `add` varchar(200) NOT NULL,
  `sts` varchar(45) NOT NULL,
  `delivery_status` varchar(45) NOT NULL,
  `orphan_lat` varchar(45) NOT NULL,
  `orphan_lan` varchar(45) NOT NULL,
  PRIMARY KEY (`SID`)
) ENGINE=InnoDB AUTO_INCREMENT=2 DEFAULT CHARSET=latin1;
/*!40101 SET character_set_client = @saved_cs_client */;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `user_review` (
  `id` int unsigned NOT NULL AUTO_INCREMENT,
  `sentence` varchar(45) NOT NULL,
  `date` varchar(45) NOT NULL,
  `totalScore` double NOT NULL,
  `s1` varchar(45) NOT NULL,
  `s2` varchar(45) NOT NULL,
  `s3` varchar(45) NOT NULL,
  `positiveWords` varchar(45) NOT NULL,
  `negativeWords` varchar(45) NOT NULL,
  `positiveScore` double NOT NULL,
  `negativeScore` double NOT NULL,
  `neutralScore` double NOT NULL,
  `allocated_id` varchar(45) NOT NULL,
  `Mail_id` varchar(45) NOT NULL,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=latin1;
/*!40101 SET character_set_client = @saved_cs_client */;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `user_review2` (
  `id` int unsigned NOT NULL AUTO_INCREMENT,
  `sentence` varchar(45) NOT NULL,
  `date` varchar(45) NOT NULL,
  `totalScore` double NOT NULL,
  `s1` varchar(45) NOT NULL,
  `s2` varchar(45) NOT NULL,
  `s3` varchar(45) NOT NULL,
  `positiveWords` varchar(45) NOT NULL,
  `negativeWords` varchar(45) NOT NULL,
  `positiveScore` double NOT NULL,
  `negativeScore` double NOT NULL,
  `neutralScore` double NOT NULL,
  `allocated_id` varchar(45) NOT NULL,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=latin1;
/*!40101 SET character_set_client = @saved_cs_client */;
/*!40103 SET TIME_ZONE=@OLD_TIME_ZONE */;

/*!40101 SET SQL_MODE=@OLD_SQL_MODE */;
/*!40014 SET FOREIGN_KEY_CHECKS=@OLD_FOREIGN_KEY_CHECKS */;
/*!40014 SET UNIQUE_CHECKS=@OLD_UNIQUE_CHECKS */;
/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
/*!40111 SET SQL_NOTES=@OLD_SQL_NOTES */;

