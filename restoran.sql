-- phpMyAdmin SQL Dump
-- version 5.2.1
-- https://www.phpmyadmin.net/
--
-- Host: 127.0.0.1:3306
-- Generation Time: Dec 10, 2026 at 04:50 PM
-- Server version: 9.1.0
-- PHP Version: 8.3.14

SET SQL_MODE = "NO_AUTO_VALUE_ON_ZERO";
START TRANSACTION;
SET time_zone = "+00:00";


/*!40101 SET @OLD_CHARACTER_SET_CLIENT=@@CHARACTER_SET_CLIENT */;
/*!40101 SET @OLD_CHARACTER_SET_RESULTS=@@CHARACTER_SET_RESULTS */;
/*!40101 SET @OLD_COLLATION_CONNECTION=@@COLLATION_CONNECTION */;
/*!40101 SET NAMES utf8mb4 */;

--
-- Database: `restoran`
--

-- --------------------------------------------------------

--
-- Table structure for table `artikli`
--

DROP TABLE IF EXISTS `artikli`;
CREATE TABLE IF NOT EXISTS `artikli` (
  `id_artikla` int NOT NULL AUTO_INCREMENT,
  `id_kategorija` int NOT NULL,
  `ime_artikla` varchar(100) NOT NULL,
  `cijena_artikla` decimal(10,2) NOT NULL,
  `sastojci` text,
  `opis_pripreme` text,
  `alergeni` varchar(255) DEFAULT NULL,
  `slika_url` varchar(255) DEFAULT NULL,
  `dostupnost` tinyint(1) DEFAULT '1',
  PRIMARY KEY (`id_artikla`),
  KEY `fk_artikli_kategorije` (`id_kategorija`)
) ENGINE=MyISAM DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

-- --------------------------------------------------------

--
-- Table structure for table `galerija`
--

DROP TABLE IF EXISTS `galerija`;
CREATE TABLE IF NOT EXISTS `galerija` (
  `id_slike` int NOT NULL AUTO_INCREMENT,
  `naslov` varchar(100) DEFAULT NULL,
  `slika_url` varchar(255) NOT NULL,
  `tip` enum('interijer','eksterijer','hrana') NOT NULL,
  `id_artikla` int DEFAULT NULL,
  PRIMARY KEY (`id_slike`),
  KEY `fk_galerija_artikli` (`id_artikla`)
) ENGINE=MyISAM DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

-- --------------------------------------------------------

--
-- Table structure for table `kategorije`
--

DROP TABLE IF EXISTS `kategorije`;
CREATE TABLE IF NOT EXISTS `kategorije` (
  `id_kategorija` int NOT NULL AUTO_INCREMENT,
  `naziv` varchar(50) NOT NULL,
  PRIMARY KEY (`id_kategorija`)
) ENGINE=MyISAM DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

-- --------------------------------------------------------

--
-- Table structure for table `postavke_restorana`
--

DROP TABLE IF EXISTS `postavke_restorana`;
CREATE TABLE IF NOT EXISTS `postavke_restorana` (
  `id` int NOT NULL AUTO_INCREMENT,
  `naziv` varchar(100) NOT NULL,
  `slogan` varchar(255) DEFAULT NULL,
  `logo_url` varchar(255) DEFAULT NULL,
  `email` varchar(100) NOT NULL,
  `telefon` varchar(30) NOT NULL,
  `adresa` varchar(255) NOT NULL,
  `mapa_url` text,
  `radno_vrijeme` json DEFAULT NULL,
  PRIMARY KEY (`id`)
) ENGINE=MyISAM DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

-- --------------------------------------------------------

--
-- Table structure for table `rezervacija`
--

DROP TABLE IF EXISTS `rezervacija`;
CREATE TABLE IF NOT EXISTS `rezervacija` (
  `id_rezervacije` int NOT NULL AUTO_INCREMENT,
  `ime_gosta` varchar(100) NOT NULL,
  `email_gosta` varchar(100) NOT NULL,
  `telefon_gosta` varchar(30) NOT NULL,
  `broj_osoba` int NOT NULL,
  `datum_rezervacije` date NOT NULL,
  `vrijeme_rezervacije` time NOT NULL,
  `vrsta_rezervacije` varchar(50) DEFAULT 'Standardna',
  `napomena` text,
  `status` enum('na_cekanju','potvrdjeno','otkazano') DEFAULT 'na_cekanju',
  `vrijeme_kreiranja` timestamp NULL DEFAULT CURRENT_TIMESTAMP,
  PRIMARY KEY (`id_rezervacije`)
) ENGINE=MyISAM DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
COMMIT;

/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
