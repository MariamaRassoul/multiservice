-- MariaDB dump 10.19  Distrib 10.4.24-MariaDB, for Win64 (AMD64)
--
-- Host: localhost    Database: multiservice
-- ------------------------------------------------------
-- Server version	10.4.24-MariaDB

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

--
-- Current Database: `multiservice`
--

CREATE DATABASE /*!32312 IF NOT EXISTS*/ `multiservice` /*!40100 DEFAULT CHARACTER SET utf8mb4 */;

USE `multiservice`;

--
-- Table structure for table `categories`
--

DROP TABLE IF EXISTS `categories`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `categories` (
  `id_categorie` int(11) NOT NULL AUTO_INCREMENT,
  `nom_categorie` varchar(100) NOT NULL,
  `description` text DEFAULT NULL,
  `date_creation` datetime DEFAULT current_timestamp(),
  PRIMARY KEY (`id_categorie`)
) ENGINE=InnoDB AUTO_INCREMENT=7 DEFAULT CHARSET=utf8mb4;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `categories`
--

LOCK TABLES `categories` WRITE;
/*!40000 ALTER TABLE `categories` DISABLE KEYS */;
INSERT INTO `categories` VALUES (1,'Bureautique et informatique','Impression, photocopie, saisie et assistance informatique','2026-12-26 14:42:47'),(2,'Services administratifs','Aide aux démarches et constitution de dossiers','2026-12-26 14:42:47'),(3,'Services étudiants','Mise en page de mémoires, rapports et exposés','2026-12-26 14:42:47'),(4,'Communication et design','Création de logos, affiches et flyers','2026-12-26 14:42:47'),(5,'Services commerciaux','Facturation, devis et gestion de commandes','2026-12-26 14:42:47'),(6,'Livraison','Livraison de documents et petits colis','2026-12-26 14:42:47');
/*!40000 ALTER TABLE `categories` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `services`
--

DROP TABLE IF EXISTS `services`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `services` (
  `id` int(11) NOT NULL AUTO_INCREMENT,
  `nom` varchar(100) DEFAULT NULL,
  `description` text NOT NULL,
  `prix` decimal(10,2) DEFAULT NULL,
  `image` varchar(255) DEFAULT NULL,
  `status` tinyint(4) NOT NULL DEFAULT 1,
  `date_creation` datetime DEFAULT current_timestamp(),
  `id_categorie` int(11) DEFAULT NULL,
  PRIMARY KEY (`id`),
  KEY `id_categorie` (`id_categorie`),
  CONSTRAINT `services_ibfk_1` FOREIGN KEY (`id_categorie`) REFERENCES `categories` (`id_categorie`)
) ENGINE=InnoDB AUTO_INCREMENT=18 DEFAULT CHARSET=utf8mb4;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `services`
--

LOCK TABLES `services` WRITE;
/*!40000 ALTER TABLE `services` DISABLE KEYS */;
INSERT INTO `services` VALUES (1,'Photocopie noir et blanc','Photocopie de documents en noir et blanc',25.00,NULL,1,'2026-12-26 14:48:40',1),(2,'Impression couleur','Impression de documents en couleur',100.00,NULL,1,'2026-12-26 14:48:40',1),(3,'Saisie de documents','Saisie de textes et documents',1000.00,NULL,1,'2026-12-26 14:48:40',1),(4,'Assistance informatique','Aide à l\'utilisation des outils informatiques',2500.00,NULL,1,'2026-12-26 14:48:40',1),(5,'Remplissage de formulaires','Assistance au remplissage de formulaires',1500.00,NULL,1,'2026-12-26 14:48:40',2),(6,'Constitution de dossiers','Aide à la préparation de dossiers administratifs',3000.00,NULL,1,'2026-12-26 14:48:40',2),(7,'Rédaction de lettres administratives','Rédaction de courriers administratifs',2000.00,NULL,1,'2026-12-26 14:48:40',2),(8,'Mise en page de mémoire','Mise en forme de mémoires universitaires',5000.00,NULL,1,'2026-12-26 14:48:40',3),(9,'Mise en page de rapport de stage','Mise en forme de rapports de stage',3000.00,NULL,1,'2026-12-26 14:48:40',3),(10,'Création de présentation PowerPoint','Conception de présentations',2500.00,NULL,1,'2026-12-26 14:48:40',3),(11,'Création de logo','Conception de logos personnalisés',10000.00,NULL,1,'2026-12-26 14:48:40',4),(12,'Création de flyers','Conception de flyers publicitaires',5000.00,NULL,1,'2026-12-26 14:48:40',4),(13,'Création de cartes de visite','Conception de cartes professionnelles',3000.00,NULL,1,'2026-12-26 14:48:40',4),(14,'Création de factures','Conception de factures commerciales',1500.00,NULL,1,'2026-12-26 14:48:40',5),(15,'Création de devis','Conception de devis commerciaux',1000.00,NULL,1,'2026-12-26 14:48:40',5),(16,'Livraison de documents','Livraison de documents à domicile',1500.00,NULL,1,'2026-12-26 14:48:40',6),(17,'Livraison de petits colis','Livraison de petits colis',2500.00,NULL,1,'2026-12-26 14:48:40',6);
/*!40000 ALTER TABLE `services` ENABLE KEYS */;
UNLOCK TABLES;
/*!40103 SET TIME_ZONE=@OLD_TIME_ZONE */;

/*!40101 SET SQL_MODE=@OLD_SQL_MODE */;
/*!40014 SET FOREIGN_KEY_CHECKS=@OLD_FOREIGN_KEY_CHECKS */;
/*!40014 SET UNIQUE_CHECKS=@OLD_UNIQUE_CHECKS */;
/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
/*!40111 SET SQL_NOTES=@OLD_SQL_NOTES */;

-- Dump completed on 2026-12-26 15:58:57
