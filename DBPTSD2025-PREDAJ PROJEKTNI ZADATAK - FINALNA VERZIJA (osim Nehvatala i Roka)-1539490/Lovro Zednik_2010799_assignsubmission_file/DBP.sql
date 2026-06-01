-- phpMyAdmin SQL Dump
-- version 5.2.1
-- https://www.phpmyadmin.net/
--
-- Host: 127.0.0.1
-- Generation Time: May 15, 2026 at 11:57 PM
-- Server version: 10.4.32-MariaDB
-- PHP Version: 8.0.30

SET SQL_MODE = "NO_AUTO_VALUE_ON_ZERO";
START TRANSACTION;
SET time_zone = "+00:00";


/*!40101 SET @OLD_CHARACTER_SET_CLIENT=@@CHARACTER_SET_CLIENT */;
/*!40101 SET @OLD_CHARACTER_SET_RESULTS=@@CHARACTER_SET_RESULTS */;
/*!40101 SET @OLD_COLLATION_CONNECTION=@@COLLATION_CONNECTION */;
/*!40101 SET NAMES utf8mb4 */;

--
-- Database: `spotify2`
--

-- --------------------------------------------------------

--
-- Table structure for table `album`
--

CREATE TABLE `album` (
  `id` int(11) NOT NULL,
  `naziv` varchar(100) NOT NULL,
  `cover_slika_url` varchar(200) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `album`
--

INSERT INTO `album` (`id`, `naziv`, `cover_slika_url`) VALUES
(1, 'Led Zeppelin IV', 'https://covers.example.com/lz_iv.jpg'),
(2, 'Physical Graffiti', 'https://covers.example.com/lz_physical.jpg'),
(3, 'A Night at the Opera', 'https://covers.example.com/queen_opera.jpg'),
(4, 'News of the World', 'https://covers.example.com/queen_news.jpg'),
(5, 'Back in Black', 'https://covers.example.com/acdc_bib.jpg'),
(6, 'Highway to Hell', 'https://covers.example.com/acdc_hth.jpg'),
(7, 'Exile on Main St.', 'https://covers.example.com/rs_exile.jpg'),
(8, 'Sticky Fingers', 'https://covers.example.com/rs_sticky.jpg'),
(9, 'The Dark Side of the Moon', 'https://covers.example.com/pf_dsotm.jpg'),
(10, 'The Wall', 'https://covers.example.com/pf_wall.jpg');

-- --------------------------------------------------------

--
-- Table structure for table `cache_korisnik_povijest_slusanja`
--

CREATE TABLE `cache_korisnik_povijest_slusanja` (
  `id` int(11) NOT NULL,
  `pjesma_id` int(11) NOT NULL,
  `broj_slusanja` int(11) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `cache_korisnik_povijest_slusanja`
--

INSERT INTO `cache_korisnik_povijest_slusanja` (`id`, `pjesma_id`, `broj_slusanja`) VALUES
(1, 3, 3),
(2, 7, 2),
(3, 10, 2),
(4, 25, 1),
(5, 24, 1),
(6, 12, 1),
(7, 15, 1),
(8, 14, 1),
(9, 8, 1),
(10, 9, 1),
(11, 5, 1),
(12, 21, 1),
(13, 22, 1),
(14, 23, 1),
(15, 19, 1),
(16, 20, 1),
(17, 11, 1);

-- --------------------------------------------------------

--
-- Table structure for table `cache_top_lista`
--

CREATE TABLE `cache_top_lista` (
  `id` int(11) NOT NULL,
  `pjesma_id` int(11) NOT NULL,
  `broj_slusanja_mj` int(11) NOT NULL,
  `broj_slusanja_tj` int(11) NOT NULL,
  `broj_slusanja_dn` int(11) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `cache_top_lista`
--

INSERT INTO `cache_top_lista` (`id`, `pjesma_id`, `broj_slusanja_mj`, `broj_slusanja_tj`, `broj_slusanja_dn`) VALUES
(1, 7, 71230, 25000, 71230),
(2, 10, 57890, 18900, 57890),
(3, 3, 51234, 16500, 51234),
(4, 24, 43210, 14200, 43210),
(5, 12, 46789, 15300, 46789),
(6, 25, 40123, 13100, 40123),
(7, 15, 35678, 11500, 35678),
(8, 21, 31234, 10200, 31234),
(9, 5, 29123, 9500, 29123),
(10, 19, 24567, 8000, 24567);

-- --------------------------------------------------------

--
-- Table structure for table `drzava`
--

CREATE TABLE `drzava` (
  `id` int(11) NOT NULL,
  `ime` varchar(70) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `drzava`
--

INSERT INTO `drzava` (`id`, `ime`) VALUES
(1, 'Hrvatska'),
(2, 'Ujedinjeno Kraljevstvo'),
(3, 'Australija'),
(4, 'Sjedinjene Američke Države'),
(5, 'Njemačka');

-- --------------------------------------------------------

--
-- Table structure for table `izvodac`
--

CREATE TABLE `izvodac` (
  `id` int(11) NOT NULL,
  `vlasnik_racun_id` int(11) NOT NULL,
  `ime` varchar(100) NOT NULL,
  `opis` text DEFAULT NULL,
  `drzava_id` int(11) DEFAULT NULL,
  `kontakt_email` varchar(100) NOT NULL,
  `datum_osnivanja` date DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `izvodac`
--

INSERT INTO `izvodac` (`id`, `vlasnik_racun_id`, `ime`, `opis`, `drzava_id`, `kontakt_email`, `datum_osnivanja`) VALUES
(1, 11, 'Led Zeppelin', 'Jedan od najutjecajnijih rock bendova svih vremena, osnovan 1968. u Londonu.', 2, 'contact@ledzeppelin.com', '1968-09-07'),
(2, 12, 'Queen', 'Legendarna britanska rock skupina poznata po spektakularnim nastupima.', 2, 'contact@queen.com', '1970-06-27'),
(3, 13, 'AC/DC', 'Australski hard rock bend koji je obilježio generacije glazbenika i fanova.', 3, 'contact@acdc.com', '1973-11-09'),
(4, 14, 'The Rolling Stones', 'Britanski rock bend aktivan od 1962., jedan od najprodavanijih izvođača u povijesti.', 2, 'contact@rollingstones.com', '1962-07-12'),
(5, 15, 'Pink Floyd', 'Pioniri progresivnog i psihodelični rocka, poznati po konceptualnim albumima.', 2, 'contact@pinkfloyd.com', '1965-01-01');

-- --------------------------------------------------------

--
-- Table structure for table `korisnik`
--

CREATE TABLE `korisnik` (
  `id` int(11) NOT NULL,
  `ime` varchar(30) NOT NULL,
  `prezime` varchar(50) DEFAULT NULL,
  `lozinka_hash_hex` char(64) NOT NULL,
  `email` varchar(70) NOT NULL,
  `pretplata_id` int(11) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `korisnik`
--

INSERT INTO `korisnik` (`id`, `ime`, `prezime`, `lozinka_hash_hex`, `email`, `pretplata_id`) VALUES
(1, 'Ivan', 'Horvat', '8d43d8eb44484414d61a18659b443fbfe52399510da4689d5352bd9631c6c51b', 'ivan.horvat@email.hr', 1),
(2, 'Luka', 'Kovačić', '8d43d8eb44484414d61a18659b443fbfe52399510da4689d5352bd9631c6c51b', 'luka.kovacic@email.hr', 2),
(3, 'Ana', 'Marić', '8d43d8eb44484414d61a18659b443fbfe52399510da4689d5352bd9631c6c51b', 'ana.maric@email.hr', 3),
(4, 'Petra', 'Novak', '8d43d8eb44484414d61a18659b443fbfe52399510da4689d5352bd9631c6c51b', 'petra.novak@email.hr', 4),
(5, 'Marko', 'Babić', '8d43d8eb44484414d61a18659b443fbfe52399510da4689d5352bd9631c6c51b', 'marko.babic@email.hr', NULL),
(6, 'Tomislav', 'Jurić', '8d43d8eb44484414d61a18659b443fbfe52399510da4689d5352bd9631c6c51b', 'tomislav.juric@email.hr', 5),
(7, 'Maja', 'Vuković', '8d43d8eb44484414d61a18659b443fbfe52399510da4689d5352bd9631c6c51b', 'maja.vukovic@email.hr', 6),
(8, 'Josip', 'Perić', '8d43d8eb44484414d61a18659b443fbfe52399510da4689d5352bd9631c6c51b', 'josip.peric@email.hr', 7),
(9, 'Ivana', 'Blažević', '8d43d8eb44484414d61a18659b443fbfe52399510da4689d5352bd9631c6c51b', 'ivana.blazevic@email.hr', NULL),
(10, 'Nikola', 'Šimić', '8d43d8eb44484414d61a18659b443fbfe52399510da4689d5352bd9631c6c51b', 'nikola.simic@email.hr', 8),
(11, 'Robert', 'Plant', '8d43d8eb44484414d61a18659b443fbfe52399510da4689d5352bd9631c6c51b', 'robert.plant@ledzeppelin.com', 2),
(12, 'Freddie', 'Mercury', '8d43d8eb44484414d61a18659b443fbfe52399510da4689d5352bd9631c6c51b', 'freddie.mercury@queen.com', 2),
(13, 'Brian', 'Johnson', '8d43d8eb44484414d61a18659b443fbfe52399510da4689d5352bd9631c6c51b', 'brian.johnson@acdc.com', 2),
(14, 'Mick', 'Jagger', '8d43d8eb44484414d61a18659b443fbfe52399510da4689d5352bd9631c6c51b', 'mick.jagger@rollingstones.com', 2),
(15, 'Roger', 'Waters', '8d43d8eb44484414d61a18659b443fbfe52399510da4689d5352bd9631c6c51b', 'roger.waters@pinkfloyd.com', 2);

-- --------------------------------------------------------

--
-- Table structure for table `pjesma`
--

CREATE TABLE `pjesma` (
  `id` int(11) NOT NULL,
  `naziv` varchar(100) NOT NULL,
  `broj_slusanja` bigint(20) NOT NULL,
  `album_id` int(11) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `pjesma`
--

INSERT INTO `pjesma` (`id`, `naziv`, `broj_slusanja`, `album_id`) VALUES
(1, 'Black Dog', 982450123, 1),
(2, 'Rock and Roll', 875321456, 1),
(3, 'Stairway to Heaven', 2145678901, 1),
(4, 'When the Levee Breaks', 654987321, 1),
(5, 'Kashmir', 1234567890, 2),
(6, 'Trampled Under Foot', 543210987, 2),
(7, 'Bohemian Rhapsody', 3012456789, 3),
(8, 'Love of My Life', 876543219, 3),
(9, 'You\'re My Best Friend', 765432198, 3),
(10, 'We Will Rock You', 2543219876, 4),
(11, 'We Are the Champions', 2234567891, 4),
(12, 'Back in Black', 1876543210, 5),
(13, 'Hells Bells', 1234098765, 5),
(14, 'You Shook Me All Night Long', 1543219876, 5),
(15, 'Highway to Hell', 1987654321, 6),
(16, 'Touch Too Much', 654321098, 6),
(17, 'Tumbling Dice', 876543201, 7),
(18, 'Happy', 543219876, 7),
(19, 'Brown Sugar', 987654321, 8),
(20, 'Wild Horses', 876543210, 8),
(21, 'Money', 1654321987, 9),
(22, 'Time', 1432198765, 9),
(23, 'The Great Gig in the Sky', 1098765432, 9),
(24, 'Another Brick in the Wall Pt. 2', 1876543219, 10),
(25, 'Comfortably Numb', 1765432198, 10),
(26, 'Hey You', 987654310, 10);

-- --------------------------------------------------------

--
-- Table structure for table `playlista`
--

CREATE TABLE `playlista` (
  `id` int(11) NOT NULL,
  `naziv` varchar(100) NOT NULL,
  `datum_stvaranja` date NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `playlista`
--

INSERT INTO `playlista` (`id`, `naziv`, `datum_stvaranja`) VALUES
(1, 'Klasični Rock Hitovi', '2024-01-10'),
(2, 'Večernji Opuštanje', '2024-02-14'),
(3, 'Hard Rock Naboj', '2024-03-05'),
(4, 'Floydova Atmosfera', '2023-11-20'),
(5, 'Ivanove Favorites', '2024-04-01'),
(6, 'Studentski Playlist', '2024-05-12');

-- --------------------------------------------------------

--
-- Table structure for table `pretplata`
--

CREATE TABLE `pretplata` (
  `id` int(11) NOT NULL,
  `vrsta_pretplate_id` int(11) NOT NULL,
  `zapoceta_datum` date NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `pretplata`
--

INSERT INTO `pretplata` (`id`, `vrsta_pretplate_id`, `zapoceta_datum`) VALUES
(1, 2, '2023-01-15'),
(2, 3, '2023-03-22'),
(3, 2, '2022-11-05'),
(4, 4, '2024-02-10'),
(5, 1, '2024-05-01'),
(6, 2, '2023-07-19'),
(7, 3, '2024-01-30'),
(8, 4, '2022-09-14');

-- --------------------------------------------------------

--
-- Table structure for table `pr_album_vlasnici`
--

CREATE TABLE `pr_album_vlasnici` (
  `id` int(11) NOT NULL,
  `album_id` int(11) NOT NULL,
  `izvodac_id` int(11) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `pr_album_vlasnici`
--

INSERT INTO `pr_album_vlasnici` (`id`, `album_id`, `izvodac_id`) VALUES
(1, 1, 1),
(2, 2, 1),
(3, 3, 2),
(4, 4, 2),
(5, 5, 3),
(6, 6, 3),
(7, 7, 4),
(8, 8, 4),
(9, 9, 5),
(10, 10, 5);

-- --------------------------------------------------------

--
-- Table structure for table `pr_pjesma_uloge`
--

CREATE TABLE `pr_pjesma_uloge` (
  `id` int(11) NOT NULL,
  `pjesma_id` int(11) NOT NULL,
  `uloga_id` int(11) NOT NULL,
  `izvodac_id` int(11) DEFAULT NULL,
  `fallback_izvodac_ime` varchar(50) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `pr_pjesma_uloge`
--

INSERT INTO `pr_pjesma_uloge` (`id`, `pjesma_id`, `uloga_id`, `izvodac_id`, `fallback_izvodac_ime`) VALUES
(1, 1, 1, 1, NULL),
(2, 1, 2, 1, NULL),
(3, 1, 4, 1, 'John Bonham'),
(4, 2, 1, 1, NULL),
(5, 2, 2, 1, 'Jimmy Page'),
(6, 3, 1, 1, NULL),
(7, 3, 2, 1, 'Jimmy Page'),
(8, 3, 3, 1, 'John Paul Jones'),
(9, 4, 4, 1, 'John Bonham'),
(10, 5, 1, 1, NULL),
(11, 5, 2, 1, 'Jimmy Page'),
(12, 6, 1, 1, NULL),
(13, 7, 1, 2, NULL),
(14, 7, 2, 2, 'Brian May'),
(15, 7, 5, 2, NULL),
(16, 8, 1, 2, NULL),
(17, 8, 5, 2, NULL),
(18, 9, 1, 2, NULL),
(19, 9, 3, 2, 'John Deacon'),
(20, 10, 4, 2, 'Roger Taylor'),
(21, 11, 1, 2, NULL),
(22, 11, 4, 2, 'Roger Taylor'),
(23, 12, 1, 3, NULL),
(24, 12, 2, 3, 'Angus Young'),
(25, 12, 4, 3, 'Phil Rudd'),
(26, 13, 1, 3, NULL),
(27, 13, 2, 3, 'Angus Young'),
(28, 14, 1, 3, NULL),
(29, 14, 2, 3, 'Angus Young'),
(30, 15, 1, 3, NULL),
(31, 15, 2, 3, 'Angus Young'),
(32, 16, 1, 3, NULL),
(33, 17, 1, 4, NULL),
(34, 17, 2, 4, 'Keith Richards'),
(35, 18, 1, 4, NULL),
(36, 19, 1, 4, NULL),
(37, 19, 2, 4, 'Keith Richards'),
(38, 20, 1, 4, NULL),
(39, 20, 5, 4, 'Ian Stewart'),
(40, 21, 3, 5, NULL),
(41, 21, 5, 5, 'Richard Wright'),
(42, 22, 1, 5, 'David Gilmour'),
(43, 22, 2, 5, 'David Gilmour'),
(44, 23, 1, 5, 'Clare Torry'),
(45, 23, 5, 5, 'Richard Wright'),
(46, 24, 1, 5, 'Roger Waters'),
(47, 24, 2, 5, 'David Gilmour'),
(48, 25, 1, 5, 'Roger Waters'),
(49, 25, 2, 5, 'David Gilmour'),
(50, 26, 3, 5, NULL);

-- --------------------------------------------------------

--
-- Table structure for table `pr_pjesma_zanr`
--

CREATE TABLE `pr_pjesma_zanr` (
  `id` int(11) NOT NULL,
  `pjesma_id` int(11) NOT NULL,
  `zanr_id` int(11) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `pr_pjesma_zanr`
--

INSERT INTO `pr_pjesma_zanr` (`id`, `pjesma_id`, `zanr_id`) VALUES
(1, 1, 1),
(2, 1, 4),
(3, 2, 1),
(4, 2, 4),
(5, 3, 1),
(6, 3, 2),
(7, 4, 1),
(8, 4, 2),
(9, 5, 1),
(10, 5, 2),
(11, 6, 1),
(12, 6, 4),
(13, 7, 1),
(14, 7, 2),
(15, 8, 1),
(16, 8, 2),
(17, 9, 1),
(18, 9, 2),
(19, 10, 1),
(20, 10, 2),
(21, 11, 1),
(22, 11, 2),
(23, 12, 1),
(24, 12, 4),
(25, 13, 1),
(26, 13, 4),
(27, 14, 1),
(28, 14, 4),
(29, 15, 1),
(30, 15, 4),
(31, 16, 1),
(32, 16, 4),
(33, 17, 1),
(34, 17, 2),
(35, 18, 1),
(36, 18, 2),
(37, 19, 1),
(38, 19, 2),
(39, 20, 1),
(40, 20, 2),
(41, 21, 1),
(42, 21, 3),
(43, 22, 1),
(44, 22, 3),
(45, 23, 1),
(46, 23, 3),
(47, 24, 1),
(48, 24, 3),
(49, 25, 1),
(50, 25, 3),
(51, 26, 1),
(52, 26, 3);

-- --------------------------------------------------------

--
-- Table structure for table `pr_playlista_vlasnici`
--

CREATE TABLE `pr_playlista_vlasnici` (
  `id` int(11) NOT NULL,
  `playlista_id` int(11) NOT NULL,
  `vlasnik_id` int(11) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `pr_playlista_vlasnici`
--

INSERT INTO `pr_playlista_vlasnici` (`id`, `playlista_id`, `vlasnik_id`) VALUES
(1, 1, 1),
(2, 2, 3),
(3, 3, 2),
(4, 4, 7),
(5, 5, 1),
(6, 6, 8),
(7, 1, 4),
(8, 3, 6);

-- --------------------------------------------------------

--
-- Table structure for table `pr_srodni_zanrovi`
--

CREATE TABLE `pr_srodni_zanrovi` (
  `id` int(11) NOT NULL,
  `zanr1_id` int(11) NOT NULL,
  `zanr2_id` int(11) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `pr_srodni_zanrovi`
--

INSERT INTO `pr_srodni_zanrovi` (`id`, `zanr1_id`, `zanr2_id`) VALUES
(1, 1, 2),
(2, 1, 4),
(3, 1, 5),
(4, 2, 3),
(5, 4, 5),
(6, 2, 4),
(7, 3, 5);

-- --------------------------------------------------------

--
-- Table structure for table `statistika`
--

CREATE TABLE `statistika` (
  `id` int(11) NOT NULL,
  `pjesma_id` int(11) NOT NULL,
  `datum` date NOT NULL,
  `broj_slusanja` int(11) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `statistika`
--

INSERT INTO `statistika` (`id`, `pjesma_id`, `datum`, `broj_slusanja`) VALUES
(1, 3, '2025-05-01', 45230),
(2, 3, '2025-05-02', 47891),
(3, 3, '2025-05-03', 51234),
(4, 7, '2025-05-01', 62345),
(5, 7, '2025-05-02', 65432),
(6, 7, '2025-05-03', 71230),
(7, 10, '2025-05-01', 55678),
(8, 10, '2025-05-02', 53210),
(9, 10, '2025-05-03', 57890),
(10, 12, '2025-05-01', 41234),
(11, 12, '2025-05-02', 43567),
(12, 12, '2025-05-03', 46789),
(13, 24, '2025-05-01', 38901),
(14, 24, '2025-05-02', 41234),
(15, 24, '2025-05-03', 43210),
(16, 25, '2025-05-01', 36789),
(17, 25, '2025-05-02', 38901),
(18, 25, '2025-05-03', 40123),
(19, 21, '2025-05-01', 29876),
(20, 21, '2025-05-02', 31234),
(21, 15, '2025-05-01', 33456),
(22, 15, '2025-05-02', 35678),
(23, 5, '2025-05-01', 27890),
(24, 5, '2025-05-02', 29123),
(25, 19, '2025-05-01', 22345),
(26, 19, '2025-05-02', 24567);

-- --------------------------------------------------------

--
-- Table structure for table `tmp_korisnik_povijest_slusanja`
--

CREATE TABLE `tmp_korisnik_povijest_slusanja` (
  `id` int(11) NOT NULL,
  `pjesma_id` int(11) NOT NULL,
  `korisnik_id` int(11) NOT NULL,
  `vrijeme_tstamp` timestamp NOT NULL DEFAULT current_timestamp() ON UPDATE current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `tmp_korisnik_povijest_slusanja`
--

INSERT INTO `tmp_korisnik_povijest_slusanja` (`id`, `pjesma_id`, `korisnik_id`, `vrijeme_tstamp`) VALUES
(1, 3, 1, '2025-05-14 08:23:11'),
(2, 7, 1, '2025-05-14 08:45:02'),
(3, 10, 1, '2025-05-14 09:10:33'),
(4, 25, 2, '2025-05-14 10:05:44'),
(5, 24, 2, '2025-05-14 10:28:19'),
(6, 12, 3, '2025-05-14 12:00:05'),
(7, 15, 3, '2025-05-14 12:22:31'),
(8, 14, 3, '2025-05-14 12:44:57'),
(9, 7, 4, '2025-05-14 14:30:12'),
(10, 8, 4, '2025-05-14 14:55:38'),
(11, 9, 4, '2025-05-14 15:20:44'),
(12, 3, 5, '2025-05-14 16:01:09'),
(13, 5, 5, '2025-05-14 16:26:55'),
(14, 21, 6, '2025-05-14 17:11:22'),
(15, 22, 6, '2025-05-14 17:36:48'),
(16, 23, 6, '2025-05-14 18:01:14'),
(17, 19, 7, '2025-05-14 19:45:30'),
(18, 20, 7, '2025-05-14 20:10:06'),
(19, 10, 8, '2025-05-14 21:00:00'),
(20, 11, 8, '2025-05-14 21:24:36');

-- --------------------------------------------------------

--
-- Table structure for table `uloga`
--

CREATE TABLE `uloga` (
  `id` int(11) NOT NULL,
  `naziv` varchar(30) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `uloga`
--

INSERT INTO `uloga` (`id`, `naziv`) VALUES
(1, 'Vokal'),
(2, 'Gitara'),
(3, 'Bas gitara'),
(4, 'Bubnjevi'),
(5, 'Klavijature'),
(6, 'Producent');

-- --------------------------------------------------------

--
-- Table structure for table `vrsta_pretplate`
--

CREATE TABLE `vrsta_pretplate` (
  `id` int(11) NOT NULL,
  `naziv` varchar(20) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `vrsta_pretplate`
--

INSERT INTO `vrsta_pretplate` (`id`, `naziv`) VALUES
(1, 'Free'),
(2, 'Premium'),
(3, 'Student'),
(4, 'Obitelj');

-- --------------------------------------------------------

--
-- Table structure for table `zanr`
--

CREATE TABLE `zanr` (
  `id` int(11) NOT NULL,
  `naziv` varchar(50) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `zanr`
--

INSERT INTO `zanr` (`id`, `naziv`) VALUES
(1, 'Rock'),
(2, 'Classic Rock'),
(3, 'Progressive Rock'),
(4, 'Hard Rock'),
(5, 'Ex-Yu Rock');

--
-- Indexes for dumped tables
--

--
-- Indexes for table `album`
--
ALTER TABLE `album`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `cache_korisnik_povijest_slusanja`
--
ALTER TABLE `cache_korisnik_povijest_slusanja`
  ADD PRIMARY KEY (`id`),
  ADD KEY `pjesma_id` (`pjesma_id`);

--
-- Indexes for table `cache_top_lista`
--
ALTER TABLE `cache_top_lista`
  ADD PRIMARY KEY (`id`),
  ADD KEY `pjesma_id` (`pjesma_id`);

--
-- Indexes for table `drzava`
--
ALTER TABLE `drzava`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `izvodac`
--
ALTER TABLE `izvodac`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `vlasnik_racun_id_2` (`vlasnik_racun_id`),
  ADD UNIQUE KEY `kontakt_email` (`kontakt_email`),
  ADD KEY `vlasnik_racun_id` (`vlasnik_racun_id`),
  ADD KEY `drzava_id` (`drzava_id`);

--
-- Indexes for table `korisnik`
--
ALTER TABLE `korisnik`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `email` (`email`),
  ADD KEY `pretplata_id` (`pretplata_id`);

--
-- Indexes for table `pjesma`
--
ALTER TABLE `pjesma`
  ADD PRIMARY KEY (`id`),
  ADD KEY `album_id` (`album_id`);

--
-- Indexes for table `playlista`
--
ALTER TABLE `playlista`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `pretplata`
--
ALTER TABLE `pretplata`
  ADD PRIMARY KEY (`id`),
  ADD KEY `vrsta_pretplate_id` (`vrsta_pretplate_id`);

--
-- Indexes for table `pr_album_vlasnici`
--
ALTER TABLE `pr_album_vlasnici`
  ADD PRIMARY KEY (`id`),
  ADD KEY `album_id` (`album_id`),
  ADD KEY `izvodac_id` (`izvodac_id`);

--
-- Indexes for table `pr_pjesma_uloge`
--
ALTER TABLE `pr_pjesma_uloge`
  ADD PRIMARY KEY (`id`),
  ADD KEY `pjesma_id` (`pjesma_id`),
  ADD KEY `uloga_id` (`uloga_id`),
  ADD KEY `izvodac_id` (`izvodac_id`);

--
-- Indexes for table `pr_pjesma_zanr`
--
ALTER TABLE `pr_pjesma_zanr`
  ADD PRIMARY KEY (`id`),
  ADD KEY `pjesma_id` (`pjesma_id`),
  ADD KEY `zanr_id` (`zanr_id`);

--
-- Indexes for table `pr_playlista_vlasnici`
--
ALTER TABLE `pr_playlista_vlasnici`
  ADD PRIMARY KEY (`id`),
  ADD KEY `playlista_id` (`playlista_id`),
  ADD KEY `vlasnik_id` (`vlasnik_id`);

--
-- Indexes for table `pr_srodni_zanrovi`
--
ALTER TABLE `pr_srodni_zanrovi`
  ADD PRIMARY KEY (`id`),
  ADD KEY `zanr1_id` (`zanr1_id`),
  ADD KEY `zanr2_id` (`zanr2_id`);

--
-- Indexes for table `statistika`
--
ALTER TABLE `statistika`
  ADD PRIMARY KEY (`id`),
  ADD KEY `pjesma_id` (`pjesma_id`);

--
-- Indexes for table `tmp_korisnik_povijest_slusanja`
--
ALTER TABLE `tmp_korisnik_povijest_slusanja`
  ADD PRIMARY KEY (`id`),
  ADD KEY `pjesma_id` (`pjesma_id`),
  ADD KEY `korisnik_id` (`korisnik_id`);

--
-- Indexes for table `uloga`
--
ALTER TABLE `uloga`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `vrsta_pretplate`
--
ALTER TABLE `vrsta_pretplate`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `zanr`
--
ALTER TABLE `zanr`
  ADD PRIMARY KEY (`id`) USING BTREE;

--
-- AUTO_INCREMENT for dumped tables
--

--
-- AUTO_INCREMENT for table `album`
--
ALTER TABLE `album`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=11;

--
-- AUTO_INCREMENT for table `cache_korisnik_povijest_slusanja`
--
ALTER TABLE `cache_korisnik_povijest_slusanja`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=18;

--
-- AUTO_INCREMENT for table `cache_top_lista`
--
ALTER TABLE `cache_top_lista`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=11;

--
-- AUTO_INCREMENT for table `drzava`
--
ALTER TABLE `drzava`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=6;

--
-- AUTO_INCREMENT for table `izvodac`
--
ALTER TABLE `izvodac`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=6;

--
-- AUTO_INCREMENT for table `korisnik`
--
ALTER TABLE `korisnik`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=16;

--
-- AUTO_INCREMENT for table `pjesma`
--
ALTER TABLE `pjesma`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=27;

--
-- AUTO_INCREMENT for table `playlista`
--
ALTER TABLE `playlista`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=7;

--
-- AUTO_INCREMENT for table `pretplata`
--
ALTER TABLE `pretplata`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=9;

--
-- AUTO_INCREMENT for table `pr_album_vlasnici`
--
ALTER TABLE `pr_album_vlasnici`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=11;

--
-- AUTO_INCREMENT for table `pr_pjesma_zanr`
--
ALTER TABLE `pr_pjesma_zanr`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=53;

--
-- AUTO_INCREMENT for table `pr_playlista_vlasnici`
--
ALTER TABLE `pr_playlista_vlasnici`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=9;

--
-- AUTO_INCREMENT for table `pr_srodni_zanrovi`
--
ALTER TABLE `pr_srodni_zanrovi`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=8;

--
-- AUTO_INCREMENT for table `statistika`
--
ALTER TABLE `statistika`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=27;

--
-- AUTO_INCREMENT for table `tmp_korisnik_povijest_slusanja`
--
ALTER TABLE `tmp_korisnik_povijest_slusanja`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=21;

--
-- AUTO_INCREMENT for table `uloga`
--
ALTER TABLE `uloga`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=7;

--
-- AUTO_INCREMENT for table `vrsta_pretplate`
--
ALTER TABLE `vrsta_pretplate`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=5;

--
-- AUTO_INCREMENT for table `zanr`
--
ALTER TABLE `zanr`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=6;

--
-- Constraints for dumped tables
--

--
-- Constraints for table `cache_korisnik_povijest_slusanja`
--
ALTER TABLE `cache_korisnik_povijest_slusanja`
  ADD CONSTRAINT `cache_korisnik_povijest_slusanja_ibfk_1` FOREIGN KEY (`pjesma_id`) REFERENCES `pjesma` (`id`) ON DELETE CASCADE;

--
-- Constraints for table `cache_top_lista`
--
ALTER TABLE `cache_top_lista`
  ADD CONSTRAINT `cache_top_lista_ibfk_1` FOREIGN KEY (`pjesma_id`) REFERENCES `pjesma` (`id`) ON DELETE CASCADE;

--
-- Constraints for table `izvodac`
--
ALTER TABLE `izvodac`
  ADD CONSTRAINT `izvodac_ibfk_1` FOREIGN KEY (`drzava_id`) REFERENCES `drzava` (`id`) ON DELETE SET NULL,
  ADD CONSTRAINT `izvodac_ibfk_2` FOREIGN KEY (`vlasnik_racun_id`) REFERENCES `korisnik` (`id`) ON DELETE CASCADE;

--
-- Constraints for table `korisnik`
--
ALTER TABLE `korisnik`
  ADD CONSTRAINT `korisnik_ibfk_1` FOREIGN KEY (`pretplata_id`) REFERENCES `pretplata` (`id`) ON DELETE CASCADE;

--
-- Constraints for table `pretplata`
--
ALTER TABLE `pretplata`
  ADD CONSTRAINT `pretplata_ibfk_1` FOREIGN KEY (`vrsta_pretplate_id`) REFERENCES `vrsta_pretplate` (`id`) ON DELETE CASCADE;

--
-- Constraints for table `pr_album_vlasnici`
--
ALTER TABLE `pr_album_vlasnici`
  ADD CONSTRAINT `pr_album_vlasnici_ibfk_1` FOREIGN KEY (`album_id`) REFERENCES `album` (`id`) ON DELETE CASCADE,
  ADD CONSTRAINT `pr_album_vlasnici_ibfk_2` FOREIGN KEY (`izvodac_id`) REFERENCES `izvodac` (`id`) ON DELETE CASCADE;

--
-- Constraints for table `pr_pjesma_uloge`
--
ALTER TABLE `pr_pjesma_uloge`
  ADD CONSTRAINT `pr_pjesma_uloge_ibfk_1` FOREIGN KEY (`uloga_id`) REFERENCES `uloga` (`id`) ON DELETE CASCADE,
  ADD CONSTRAINT `pr_pjesma_uloge_ibfk_2` FOREIGN KEY (`izvodac_id`) REFERENCES `izvodac` (`id`) ON DELETE CASCADE,
  ADD CONSTRAINT `pr_pjesma_uloge_ibfk_3` FOREIGN KEY (`pjesma_id`) REFERENCES `pjesma` (`id`) ON DELETE CASCADE;

--
-- Constraints for table `pr_pjesma_zanr`
--
ALTER TABLE `pr_pjesma_zanr`
  ADD CONSTRAINT `pr_pjesma_zanr_ibfk_1` FOREIGN KEY (`pjesma_id`) REFERENCES `pjesma` (`id`) ON DELETE CASCADE,
  ADD CONSTRAINT `pr_pjesma_zanr_ibfk_2` FOREIGN KEY (`zanr_id`) REFERENCES `zanr` (`id`) ON DELETE CASCADE;

--
-- Constraints for table `pr_playlista_vlasnici`
--
ALTER TABLE `pr_playlista_vlasnici`
  ADD CONSTRAINT `pr_playlista_vlasnici_ibfk_1` FOREIGN KEY (`playlista_id`) REFERENCES `playlista` (`id`) ON DELETE CASCADE,
  ADD CONSTRAINT `pr_playlista_vlasnici_ibfk_2` FOREIGN KEY (`vlasnik_id`) REFERENCES `korisnik` (`id`) ON DELETE CASCADE;

--
-- Constraints for table `pr_srodni_zanrovi`
--
ALTER TABLE `pr_srodni_zanrovi`
  ADD CONSTRAINT `pr_srodni_zanrovi_ibfk_1` FOREIGN KEY (`zanr1_id`) REFERENCES `zanr` (`id`) ON DELETE CASCADE,
  ADD CONSTRAINT `pr_srodni_zanrovi_ibfk_2` FOREIGN KEY (`zanr2_id`) REFERENCES `zanr` (`id`) ON DELETE CASCADE;

--
-- Constraints for table `statistika`
--
ALTER TABLE `statistika`
  ADD CONSTRAINT `statistika_ibfk_1` FOREIGN KEY (`pjesma_id`) REFERENCES `pjesma` (`id`) ON DELETE CASCADE;

--
-- Constraints for table `tmp_korisnik_povijest_slusanja`
--
ALTER TABLE `tmp_korisnik_povijest_slusanja`
  ADD CONSTRAINT `tmp_korisnik_povijest_slusanja_ibfk_1` FOREIGN KEY (`pjesma_id`) REFERENCES `pjesma` (`id`) ON DELETE CASCADE,
  ADD CONSTRAINT `tmp_korisnik_povijest_slusanja_ibfk_2` FOREIGN KEY (`korisnik_id`) REFERENCES `korisnik` (`id`) ON DELETE CASCADE;
COMMIT;

/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
