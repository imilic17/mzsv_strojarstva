-- phpMyAdmin SQL Dump
-- version 5.2.1
-- https://www.phpmyadmin.net/
--
-- Host: 127.0.0.1
-- Generation Time: May 15, 2026 at 06:54 PM
-- Server version: 10.4.32-MariaDB
-- PHP Version: 8.2.12

SET SQL_MODE = "NO_AUTO_VALUE_ON_ZERO";
START TRANSACTION;
SET time_zone = "+00:00";


/*!40101 SET @OLD_CHARACTER_SET_CLIENT=@@CHARACTER_SET_CLIENT */;
/*!40101 SET @OLD_CHARACTER_SET_RESULTS=@@CHARACTER_SET_RESULTS */;
/*!40101 SET @OLD_COLLATION_CONNECTION=@@COLLATION_CONNECTION */;
/*!40101 SET NAMES utf8mb4 */;

--
-- Database: `dbp_z`
--

-- --------------------------------------------------------

--
-- Table structure for table `Vjezba`
--

CREATE TABLE `vjezba` (
  `ID_vjezba` int(11) NOT NULL,
  `Naziv` varchar(150) NOT NULL,
  `MisicnaGrupa` varchar(100) DEFAULT NULL,
  `Oprema` varchar(100) DEFAULT NULL,
  `Tezina` varchar(50) DEFAULT NULL,
  `Opis` text DEFAULT NULL,
  `Video_URL` varchar(500) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `Vjezba`
--

INSERT INTO `Vjezba` (`ID_vjezba`, `Naziv`, `MisicnaGrupa`, `Oprema`, `Tezina`, `Opis`, `Video_URL`) VALUES
(1, 'Bench Press', 'Prsa', 'Šipka', 'Srednje', 'Osnovna vježba za prsa.', 'url/bench'),
(2, 'Čučanj', 'Noge', 'Šipka', 'Teško', 'Osnovna vježba za noge i core.', 'url/cucanj'),
(3, 'Mrtvo dizanje', 'Leđa', 'Šipka', 'Teško', 'Kompleksna vježba za cijeli stražnji lanac.', 'url/deadlift'),
(4, 'Zgibovi', 'Leđa', 'Vlastita težina', 'Srednje', 'Povlačenje tijela do šipke.', 'url/zgibovi'),
(5, 'Sklekovi', 'Prsa', 'Vlastita težina', 'Početno', 'Osnovna bodyweight vježba.', 'url/sklekovi'),
(6, 'Iskorak', 'Noge', 'Bučice', 'Srednje', 'Jednonožna vježba za kvadriceps.', 'url/iskorak'),
(7, 'Biceps pregib', 'Ruke', 'Bučice', 'Početno', 'Izolacijska vježba za biceps.', 'url/biceps'),
(8, 'Triceps ekstenzija', 'Ruke', 'Sajla', 'Početno', 'Izolacija tricepsa na sajli.', 'url/triceps'),
(9, 'Plank', 'Core', 'Vlastita težina', 'Početno', 'Izdržaj na podlakticama.', 'url/plank'),
(10, 'Vojnički potisak', 'Ramena', 'Šipka', 'Srednje', 'Potisak šipke iznad glave.', 'url/military'),
(11, 'Letenje bučicama', 'Ramena', 'Bučice', 'Srednje', 'Podizanje bučica u stranu.', 'url/letenje'),
(12, 'Leg press', 'Noge', 'Sprava', 'Početno', 'Potisak nogama na spravi.', 'url/legpress'),
(13, 'Lat mašina', 'Leđa', 'Sprava', 'Početno', 'Povlačenje na lat mašini.', 'url/lat'),
(14, 'Trbušnjaci', 'Core', 'Vlastita težina', 'Početno', 'Klasični trbušnjaci.', 'url/trbusnjaci'),
(15, 'Burpee', 'Kardio', 'Vlastita težina', 'Teško', 'Kombinacija skleka i skoka.', 'url/burpee');

--
-- Indexes for dumped tables
--

--
-- Indexes for table `Vjezba`
--
ALTER TABLE `Vjezba`
  ADD PRIMARY KEY (`ID_vjezba`);

--
-- AUTO_INCREMENT for dumped tables
--

--
-- AUTO_INCREMENT for table `Vjezba`
--
ALTER TABLE `Vjezba`
  MODIFY `ID_vjezba` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=16;
COMMIT;

/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
