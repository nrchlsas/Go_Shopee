-- MySQL dump 10.13  Distrib 9.3.0, for macos13.7 (x86_64)
--
-- Host: localhost    Database: shopee_backend
-- ------------------------------------------------------
-- Server version	9.3.0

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
-- Table structure for table `features`
--

DROP TABLE IF EXISTS `features`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `features` (
  `id` varchar(50) NOT NULL,
  `title` varchar(100) NOT NULL,
  `subtitle` varchar(100) DEFAULT NULL,
  `amount` varchar(50) DEFAULT NULL,
  `icon` varchar(50) NOT NULL,
  `created_at` datetime DEFAULT CURRENT_TIMESTAMP,
  `updated_at` datetime DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `features`
--

LOCK TABLES `features` WRITE;
/*!40000 ALTER TABLE `features` DISABLE KEYS */;
INSERT INTO `features` VALUES ('cashback','Cashback Saldo','Rp200.003','Rp1.548','cash','2026-01-14 14:08:49','2026-01-14 14:08:49'),('checkin','Klaim 25RB!','Cek-in!',NULL,'ticket-percent','2026-01-14 14:08:49','2026-01-14 14:08:49'),('transfer','Kirim Uang','Gratis Admin',NULL,'bank-transfer','2026-01-14 14:08:49','2026-01-14 14:08:49');
/*!40000 ALTER TABLE `features` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `menus`
--

DROP TABLE IF EXISTS `menus`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `menus` (
  `id` int NOT NULL,
  `title` varchar(100) NOT NULL,
  `icon` varchar(50) NOT NULL,
  `icon_color` varchar(20) NOT NULL,
  `bg_color` varchar(20) NOT NULL,
  `route` varchar(100) NOT NULL,
  `created_at` datetime DEFAULT CURRENT_TIMESTAMP,
  `updated_at` datetime DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
  `number` int DEFAULT NULL,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `menus`
--

LOCK TABLES `menus` WRITE;
/*!40000 ALTER TABLE `menus` DISABLE KEYS */;
INSERT INTO `menus` VALUES (1,'Pulsa, Tagihan dan Tiket','cellphone','#10B981','#FFF3EE','/menu/pulsa','2026-01-14 14:29:52','2026-01-15 10:49:35',NULL),(2,'ShopeeFood','food','#F97316','#FFF3EE','/menu/food','2026-01-14 14:29:52','2026-01-15 10:49:35',NULL),(3,'ShopeeVIP','crown','#EE4D2D','#FFF3EE','/menu/vip','2026-01-14 14:29:52','2026-01-15 10:49:35',NULL),(4,'Hadiah Shopee','gift','#3B82F6','#EEF4FF','/menu/gift','2026-01-14 14:29:52','2026-01-15 10:49:35',NULL),(5,'FitCheck Diskon 25%','percent','#EE4D2D','#FFF3EE','/menu/fitcheck','2026-01-14 14:29:52','2026-01-15 10:49:35',NULL),(6,'Belanja Instan','flash','#EE4D2D','#FFF3EE','/menu/instant','2026-01-14 14:29:52','2026-01-15 10:49:35',NULL),(7,'Shopee Mall','shopping','#EE4D2D','#FFF3EE','/menu/mall','2026-01-14 14:29:52','2026-01-15 10:49:35',NULL),(8,'ShopeePay Sekitarmu','map-marker','#3B82F6','#EEF4FF','/menu/spay-nearby','2026-01-14 14:29:52','2026-01-15 10:49:35',NULL),(9,'SPayLater','wallet','#3B82F6','#EEF4FF','/menu/spaylater','2026-01-14 14:29:52','2026-01-15 10:49:35',NULL),(10,'Lihat Semua','grid','#6B7280','#F3F4F6','/menu/all','2026-01-14 14:29:52','2026-01-15 10:44:11',NULL);
/*!40000 ALTER TABLE `menus` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `products`
--

DROP TABLE IF EXISTS `products`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `products` (
  `id` varchar(10) NOT NULL,
  `title` varchar(150) DEFAULT NULL,
  `price` varchar(50) DEFAULT NULL,
  `rating` decimal(2,1) DEFAULT NULL,
  `rating_count` int DEFAULT NULL,
  `sold` int DEFAULT NULL,
  `image` text,
  `is_mall` tinyint(1) DEFAULT NULL,
  `is_ori` tinyint(1) DEFAULT NULL,
  `is_favorite` tinyint(1) DEFAULT NULL,
  `coin` varchar(50) DEFAULT NULL,
  `status` varchar(50) DEFAULT NULL,
  `diskon` char(1) DEFAULT NULL,
  `category` varchar(50) DEFAULT NULL,
  `description` text,
  `shipping` varchar(50) DEFAULT NULL,
  `promo` varchar(100) DEFAULT NULL,
  `created_at` date DEFAULT NULL,
  `shop_id` int DEFAULT NULL,
  PRIMARY KEY (`id`),
  KEY `shop_id` (`shop_id`),
  CONSTRAINT `products_ibfk_1` FOREIGN KEY (`shop_id`) REFERENCES `shops` (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `products`
--

LOCK TABLES `products` WRITE;
/*!40000 ALTER TABLE `products` DISABLE KEYS */;
INSERT INTO `products` VALUES ('p0','iPhone 14 Pro Max 256GB','Rp19.999.000',5.0,1820,1245,'https://images.unsplash.com/photo-1511707171634-5f897ff02aa9?auto=format&fit=crop&w=1200&q=80',0,1,0,'Rp200.000','Tersedia','Y','Elektronik','iPhone 14 Pro Max 256GB dengan kamera Pro 48MP, layar Super Retina XDR 6.7 inci, dan performa chip A16 Bionic.','Gratis Ongkir','Cashback & Cicilan 0%','2025-12-01',1),('p1','MacBook Air M2 13”','Rp17.499.000',4.9,940,620,'https://images.unsplash.com/photo-1517336714731-489689fd1ca8?auto=format&fit=crop&w=1200&q=80',1,1,0,'Rp150.000','Tidak Tersedia','N','Elektronik','MacBook Air M2 ringan dan tipis, layar Liquid Retina, performa tinggi dengan baterai tahan lama.','Gratis Ongkir','Bonus Tas Laptop','2025-11-18',2),('p3','Innisfree Green Tea Set','Rp255.000',5.0,3120,2890,'https://images.unsplash.com/photo-1616394584738-fc6e612e71b9?auto=format&fit=crop&w=1200&q=80',1,1,0,'Rp100.000','Tersedia','Y','Kecantikan','Skincare Innisfree Green Tea untuk melembapkan dan menutrisi kulit dengan ekstrak teh hijau Jeju.','Gratis Ongkir','Diskon 20%','2025-10-30',3),('p4','iPhone 14 Pro Max 256GB','Rp19.999.000',5.0,1820,1245,'https://images.unsplash.com/photo-1511707171634-5f897ff02aa9?auto=format&fit=crop&w=1200&q=80',1,1,0,'Rp200.000','Tersedia','Y','Elektronik','iPhone 14 Pro Max 256GB dengan kamera Pro 48MP, layar Super Retina XDR 6.7 inci, dan performa tinggi berkat chip A16 Bionic.','Gratis Ongkir','Cashback & Cicilan 0%','2025-12-01',5);
/*!40000 ALTER TABLE `products` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `shops`
--

DROP TABLE IF EXISTS `shops`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `shops` (
  `id` int NOT NULL AUTO_INCREMENT,
  `name` varchar(100) NOT NULL,
  `rating` decimal(2,1) DEFAULT NULL,
  `product_count` int DEFAULT NULL,
  `chat_percentage` int DEFAULT NULL,
  `location` varchar(100) DEFAULT NULL,
  `created_at` datetime DEFAULT CURRENT_TIMESTAMP,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=6 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `shops`
--

LOCK TABLES `shops` WRITE;
/*!40000 ALTER TABLE `shops` DISABLE KEYS */;
INSERT INTO `shops` VALUES (1,'Apple Official Store',4.9,125,98,'Jakarta Pusat','2026-01-14 15:00:03'),(2,'Apple Authorized Store',5.0,87,95,'Bandung','2026-01-14 15:00:03'),(3,'Innisfree Official',4.8,210,99,'Surabaya','2026-01-14 15:00:03'),(5,'Apple Official Store',4.9,125,98,'Jakarta Pusat','2026-01-14 15:58:10');
/*!40000 ALTER TABLE `shops` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `users`
--

DROP TABLE IF EXISTS `users`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `users` (
  `id` bigint unsigned NOT NULL AUTO_INCREMENT,
  `name` longtext,
  `email` varchar(191) DEFAULT NULL,
  `password` longtext,
  `created_at` datetime(3) DEFAULT NULL,
  `updated_at` datetime(3) DEFAULT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `uni_users_email` (`email`)
) ENGINE=InnoDB AUTO_INCREMENT=8 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `users`
--

LOCK TABLES `users` WRITE;
/*!40000 ALTER TABLE `users` DISABLE KEYS */;
INSERT INTO `users` VALUES (1,'Cholis','cholis@mail.com','$2a$10$hashdummy','2026-01-14 13:53:12.000','2026-01-14 13:53:12.000'),(2,'Admin Shopee','admin@shopee.com','$2a$10$hashdummy','2026-01-14 13:53:12.000','2026-01-14 13:53:12.000'),(3,'User Test','user@test.com','$2a$10$hashdummy','2026-01-14 13:53:12.000','2026-01-14 13:53:12.000'),(5,'Contoh','contoh@mail.com','1234','2026-01-14 13:57:32.000','2026-01-14 13:57:32.000'),(7,'','ardi@mail.com','$2a$10$eXg1BaTHKr.NG0aFz17nZuWhekyBQbJ8rqXucCBXGPgK4n4V/pfzW','2026-01-14 14:05:03.613','2026-01-14 14:05:03.613');
/*!40000 ALTER TABLE `users` ENABLE KEYS */;
UNLOCK TABLES;
/*!40103 SET TIME_ZONE=@OLD_TIME_ZONE */;

/*!40101 SET SQL_MODE=@OLD_SQL_MODE */;
/*!40014 SET FOREIGN_KEY_CHECKS=@OLD_FOREIGN_KEY_CHECKS */;
/*!40014 SET UNIQUE_CHECKS=@OLD_UNIQUE_CHECKS */;
/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
/*!40111 SET SQL_NOTES=@OLD_SQL_NOTES */;

-- Dump completed on 2026-01-20 10:15:29
