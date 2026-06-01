-- phpMyAdmin SQL Dump
-- version 5.2.1
-- https://www.phpmyadmin.net/
--
-- Host: 127.0.0.1
-- Generation Time: May 28, 2026 at 12:51 PM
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
-- Database: `cryptotrack_projekt`
--

-- --------------------------------------------------------

--
-- Table structure for table `fiat_valuta`
--

CREATE TABLE `fiat_valuta` (
  `id_fiat` bigint(20) UNSIGNED NOT NULL,
  `kod_valute` varchar(3) NOT NULL,
  `naziv` varchar(50) NOT NULL,
  `tecaj_prema_usd` decimal(12,6) NOT NULL CHECK (`tecaj_prema_usd` > 0)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `fiat_valuta`
--

INSERT INTO `fiat_valuta` (`id_fiat`, `kod_valute`, `naziv`, `tecaj_prema_usd`) VALUES
(1, 'USD', 'Američki dolar', 1.000000),
(2, 'EUR', 'Euro', 1.085000),
(3, 'GBP', 'Britanska funta', 1.265000),
(4, 'CHF', 'Švicarski franak', 1.115000);

-- --------------------------------------------------------

--
-- Table structure for table `korisnik`
--

CREATE TABLE `korisnik` (
  `id_korisnik` bigint(20) UNSIGNED NOT NULL,
  `korisnicko_ime` varchar(50) NOT NULL,
  `email` varchar(100) NOT NULL,
  `lozinka_hash` varchar(255) NOT NULL,
  `datum_registracije` timestamp NOT NULL DEFAULT current_timestamp(),
  `aktivan` tinyint(1) DEFAULT 1
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `korisnik`
--

INSERT INTO `korisnik` (`id_korisnik`, `korisnicko_ime`, `email`, `lozinka_hash`, `datum_registracije`, `aktivan`) VALUES
(1, 'ivan_horvat', 'ivan.horvat@email.hr', '$2b$12$abc...hash1', '2024-01-15 09:30:00', 1),
(2, 'maja_kovac', 'maja.kovac@email.hr', '$2b$12$abc...hash2', '2024-02-20 13:15:00', 1),
(3, 'pero_perić', 'pero.peric@email.hr', '$2b$12$abc...hash3', '2024-03-10 08:00:00', 1),
(4, 'ana_novak', 'ana.novak@email.hr', '$2b$12$abc...hash4', '2024-04-05 14:45:00', 1),
(5, 'tomislav_kos', 'tomislav.kos@email.hr', '$2b$12$abc...hash5', '2024-05-01 09:20:00', 1);

-- --------------------------------------------------------

--
-- Table structure for table `kriptovaluta`
--

CREATE TABLE `kriptovaluta` (
  `id_kripto` bigint(20) UNSIGNED NOT NULL,
  `simbol` varchar(10) NOT NULL,
  `naziv` varchar(100) NOT NULL,
  `trenutna_cijena_usd` decimal(20,8) NOT NULL CHECK (`trenutna_cijena_usd` >= 0),
  `trenutna_cijena_eur` decimal(20,8) NOT NULL CHECK (`trenutna_cijena_eur` >= 0),
  `trzisna_kapitalizacija` decimal(25,2) DEFAULT NULL,
  `datum_azuriranja` timestamp NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `kriptovaluta`
--

INSERT INTO `kriptovaluta` (`id_kripto`, `simbol`, `naziv`, `trenutna_cijena_usd`, `trenutna_cijena_eur`, `trzisna_kapitalizacija`, `datum_azuriranja`) VALUES
(1, 'BTC', 'Bitcoin', 67500.00000000, 62211.50000000, 1328500000000.00, '2026-05-28 10:44:58'),
(2, 'ETH', 'Ethereum', 3580.00000000, 3299.30000000, 429800000000.00, '2026-05-28 10:44:58'),
(3, 'BNB', 'BNB', 580.00000000, 534.70000000, 84300000000.00, '2026-05-28 10:44:58'),
(4, 'SOL', 'Solana', 185.00000000, 170.50000000, 82100000000.00, '2026-05-28 10:44:58'),
(5, 'ADA', 'Cardano', 0.45000000, 0.41490000, 15900000000.00, '2026-05-28 10:44:58'),
(6, 'DOT', 'Polkadot', 8.20000000, 7.55540000, 10600000000.00, '2026-05-28 10:44:58'),
(7, 'MATIC', 'Polygon', 0.92000000, 0.84780000, 8700000000.00, '2026-05-28 10:44:58'),
(8, 'AVAX', 'Avalanche', 38.50000000, 35.48250000, 15700000000.00, '2026-05-28 10:44:58'),
(9, 'LINK', 'Chainlink', 18.30000000, 16.86450000, 10700000000.00, '2026-05-28 10:44:58'),
(10, 'XRP', 'Ripple', 0.62000000, 0.57140000, 33900000000.00, '2026-05-28 10:44:58');

-- --------------------------------------------------------

--
-- Table structure for table `omiljena_valuta`
--

CREATE TABLE `omiljena_valuta` (
  `id_omiljena` bigint(20) UNSIGNED NOT NULL,
  `id_korisnik` int(11) NOT NULL,
  `id_kripto` int(11) NOT NULL,
  `datum_dodavanja` timestamp NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `omiljena_valuta`
--

INSERT INTO `omiljena_valuta` (`id_omiljena`, `id_korisnik`, `id_kripto`, `datum_dodavanja`) VALUES
(1, 1, 1, '2024-01-15 23:00:00'),
(2, 1, 2, '2024-01-15 23:00:00'),
(3, 1, 4, '2024-03-01 23:00:00'),
(4, 2, 1, '2024-02-20 23:00:00'),
(5, 2, 2, '2024-02-20 23:00:00'),
(6, 2, 9, '2024-06-01 22:00:00'),
(7, 3, 2, '2024-03-10 23:00:00'),
(8, 3, 3, '2024-04-25 22:00:00'),
(9, 4, 1, '2024-01-05 23:00:00'),
(10, 5, 4, '2024-08-01 22:00:00'),
(11, 5, 2, '2024-09-10 22:00:00'),
(12, 5, 6, '2024-09-01 22:00:00');

-- --------------------------------------------------------

--
-- Table structure for table `portfelj`
--

CREATE TABLE `portfelj` (
  `id_portfelj` bigint(20) UNSIGNED NOT NULL,
  `id_korisnik` int(11) NOT NULL,
  `naziv` varchar(100) NOT NULL,
  `datum_kreiranja` timestamp NOT NULL DEFAULT current_timestamp(),
  `opis` varchar(500) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `portfelj`
--

INSERT INTO `portfelj` (`id_portfelj`, `id_korisnik`, `naziv`, `datum_kreiranja`, `opis`) VALUES
(1, 1, 'Glavni portfelj', '2026-05-28 10:45:21', 'Dugorocna ulaganja BTC i ETH'),
(2, 1, 'Altcoin spekulacije', '2026-05-28 10:45:21', 'Riskantnije manje kriptovalute'),
(3, 2, 'Portfelj Maje', '2026-05-28 10:45:21', 'Passivna strategija'),
(4, 3, 'DeFi portfelj', '2026-05-28 10:45:21', 'Decentralizirane financije'),
(5, 4, 'Ana HODLer', '2026-05-28 10:45:21', 'Nikada ne prodajem'),
(6, 5, 'Tomo Trading', '2026-05-28 10:45:21', 'Aktivno tradanje');

-- --------------------------------------------------------

--
-- Table structure for table `portfelj_stanje`
--

CREATE TABLE `portfelj_stanje` (
  `id_stanje` bigint(20) UNSIGNED NOT NULL,
  `id_portfelj` int(11) NOT NULL,
  `id_kripto` int(11) NOT NULL,
  `kolicina` decimal(24,8) NOT NULL CHECK (`kolicina` >= 0),
  `prosjecna_nabavna_cijena_usd` decimal(20,8) DEFAULT NULL CHECK (`prosjecna_nabavna_cijena_usd` >= 0)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `portfelj_stanje`
--

INSERT INTO `portfelj_stanje` (`id_stanje`, `id_portfelj`, `id_kripto`, `kolicina`, `prosjecna_nabavna_cijena_usd`) VALUES
(1, 1, 1, 0.79900000, 47500.00000000),
(2, 1, 2, 1.49900000, 2800.00000000),
(3, 2, 4, 50.00000000, 120.00000000),
(4, 2, 5, 2000.00000000, 0.35000000),
(5, 2, 7, 500.00000000, 0.75000000),
(6, 3, 1, 0.09900000, 60000.00000000),
(7, 3, 2, 1.49900000, 3400.00000000),
(8, 3, 9, 100.00000000, 15.20000000),
(9, 4, 2, 0.29900000, 3100.00000000),
(10, 4, 3, 5.00000000, 450.00000000),
(11, 4, 8, 20.00000000, 32.00000000),
(12, 5, 1, 0.34900000, 31000.00000000),
(13, 6, 6, 200.00000000, 7.50000000),
(14, 6, 2, 1.00000000, 3300.00000000),
(15, 6, 5, 0.00000000, 0.45000000);

-- --------------------------------------------------------

--
-- Table structure for table `povijest_cijena`
--

CREATE TABLE `povijest_cijena` (
  `id_povijest` bigint(20) UNSIGNED NOT NULL,
  `id_kripto` int(11) NOT NULL,
  `cijena_usd` decimal(20,8) NOT NULL CHECK (`cijena_usd` >= 0),
  `cijena_eur` decimal(20,8) NOT NULL CHECK (`cijena_eur` >= 0),
  `datum_cijene` date NOT NULL,
  `volumen_24h` decimal(25,2) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `povijest_cijena`
--

INSERT INTO `povijest_cijena` (`id_povijest`, `id_kripto`, `cijena_usd`, `cijena_eur`, `datum_cijene`, `volumen_24h`) VALUES
(1, 1, 42000.00000000, 38690.00000000, '2024-01-01', 28500000000.00),
(2, 1, 48500.00000000, 44700.00000000, '2024-02-01', 31200000000.00),
(3, 1, 62000.00000000, 57130.00000000, '2024-03-01', 45800000000.00),
(4, 1, 70000.00000000, 64526.00000000, '2024-04-01', 52100000000.00),
(5, 1, 60000.00000000, 55302.00000000, '2024-05-01', 38900000000.00),
(6, 1, 67500.00000000, 62211.50000000, '2024-06-01', 41200000000.00),
(7, 2, 2200.00000000, 2027.40000000, '2024-01-01', 9800000000.00),
(8, 2, 2800.00000000, 2580.00000000, '2024-02-01', 12300000000.00),
(9, 2, 3500.00000000, 3225.50000000, '2024-03-01', 18700000000.00),
(10, 2, 3200.00000000, 2950.40000000, '2024-04-01', 15200000000.00),
(11, 2, 3100.00000000, 2857.20000000, '2024-05-01', 14100000000.00),
(12, 2, 3580.00000000, 3299.30000000, '2024-06-01', 16800000000.00),
(13, 4, 95.00000000, 87.58000000, '2024-01-01', 2100000000.00),
(14, 4, 120.00000000, 110.60000000, '2024-02-01', 2800000000.00),
(15, 4, 160.00000000, 147.52000000, '2024-03-01', 3500000000.00),
(16, 4, 185.00000000, 170.50000000, '2024-06-01', 4200000000.00);

-- --------------------------------------------------------

--
-- Table structure for table `transakcija`
--

CREATE TABLE `transakcija` (
  `id_transakcija` bigint(20) UNSIGNED NOT NULL,
  `id_portfelj` int(11) NOT NULL,
  `id_kripto` int(11) NOT NULL,
  `id_fiat` int(11) DEFAULT NULL,
  `vrsta` varchar(10) NOT NULL CHECK (`vrsta` in ('KUPOVINA','PRODAJA','PRIMANJE','SLANJE')),
  `kolicina` decimal(24,8) NOT NULL CHECK (`kolicina` > 0),
  `cijena_usd` decimal(20,8) NOT NULL CHECK (`cijena_usd` >= 0),
  `fiat_iznos` decimal(20,2) DEFAULT NULL CHECK (`fiat_iznos` >= 0),
  `datum_transakcije` timestamp NOT NULL DEFAULT current_timestamp(),
  `napomena` varchar(500) DEFAULT NULL,
  `naknada` decimal(20,8) DEFAULT 0.00000000
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `transakcija`
--

INSERT INTO `transakcija` (`id_transakcija`, `id_portfelj`, `id_kripto`, `id_fiat`, `vrsta`, `kolicina`, `cijena_usd`, `fiat_iznos`, `datum_transakcije`, `napomena`, `naknada`) VALUES
(1, 1, 1, 2, 'KUPOVINA', 0.50000000, 42000.00000000, 19305.00, '2024-01-19 23:00:00', 'Prva kupovina BTC', 0.00100000),
(2, 1, 1, 2, 'KUPOVINA', 0.30000000, 55000.00000000, 17903.50, '2024-06-14 22:00:00', 'DCA kupovina', 0.00100000),
(3, 1, 2, 2, 'KUPOVINA', 2.00000000, 2800.00000000, 6090.56, '2024-02-09 23:00:00', 'ETH kupovina', 0.00200000),
(4, 1, 2, 1, 'PRODAJA', 0.50000000, 3200.00000000, 1600.00, '2024-09-04 22:00:00', 'Djelomicna prodaja', 0.00100000),
(5, 2, 4, 1, 'KUPOVINA', 50.00000000, 120.00000000, 6000.00, '2024-02-29 23:00:00', 'SOL ulaz', 0.50000000),
(6, 2, 5, 2, 'KUPOVINA', 2000.00000000, 0.35000000, 641.50, '2024-03-14 23:00:00', 'ADA akumulacija', 1.00000000),
(7, 2, 7, 1, 'KUPOVINA', 500.00000000, 0.75000000, 375.00, '2024-03-31 22:00:00', 'MATIC pozicija', 0.50000000),
(8, 3, 1, 2, 'KUPOVINA', 0.10000000, 60000.00000000, 6510.00, '2024-05-09 22:00:00', 'BTC ulaz', 0.00100000),
(9, 3, 2, 2, 'KUPOVINA', 1.50000000, 3400.00000000, 5547.69, '2024-05-14 22:00:00', 'ETH ulaz', 0.00100000),
(10, 3, 9, 1, 'KUPOVINA', 100.00000000, 15.20000000, 1520.00, '2024-05-31 22:00:00', 'LINK kupovina', 0.10000000),
(11, 4, 2, 2, 'PRIMANJE', 0.30000000, 3100.00000000, 0.00, '2024-04-19 22:00:00', 'Staking nagrada', 0.00000000),
(12, 4, 3, 2, 'KUPOVINA', 5.00000000, 450.00000000, 2441.25, '2024-04-24 22:00:00', 'BNB za gas', 0.00200000),
(13, 4, 8, 1, 'KUPOVINA', 20.00000000, 32.00000000, 640.00, '2024-07-09 22:00:00', 'AVAX kupovina', 0.02000000),
(14, 5, 1, 2, 'KUPOVINA', 0.20000000, 28000.00000000, 6089.60, '2024-01-04 23:00:00', 'BTC HODL', 0.00100000),
(15, 5, 1, 2, 'KUPOVINA', 0.15000000, 35000.00000000, 5726.25, '2024-07-19 22:00:00', 'DCA metoda', 0.00100000),
(16, 6, 4, 1, 'KUPOVINA', 30.00000000, 140.00000000, 4200.00, '2024-07-31 22:00:00', 'SOL swing trade', 0.03000000),
(17, 6, 4, 1, 'PRODAJA', 30.00000000, 175.00000000, 5250.00, '2024-08-19 22:00:00', 'SOL profit', 0.03000000),
(18, 6, 6, 1, 'KUPOVINA', 200.00000000, 7.50000000, 1500.00, '2024-08-31 22:00:00', 'DOT kupovina', 0.20000000),
(19, 6, 2, 1, 'KUPOVINA', 1.00000000, 3300.00000000, 3300.00, '2024-09-09 22:00:00', 'ETH pozicija', 0.00100000),
(20, 6, 5, 1, 'SLANJE', 500.00000000, 0.45000000, 225.00, '2024-09-30 22:00:00', 'Slanje ADA', 1.00000000);

--
-- Indexes for dumped tables
--

--
-- Indexes for table `fiat_valuta`
--
ALTER TABLE `fiat_valuta`
  ADD PRIMARY KEY (`id_fiat`),
  ADD UNIQUE KEY `kod_valute` (`kod_valute`);

--
-- Indexes for table `korisnik`
--
ALTER TABLE `korisnik`
  ADD PRIMARY KEY (`id_korisnik`),
  ADD UNIQUE KEY `korisnicko_ime` (`korisnicko_ime`),
  ADD UNIQUE KEY `email` (`email`);

--
-- Indexes for table `kriptovaluta`
--
ALTER TABLE `kriptovaluta`
  ADD PRIMARY KEY (`id_kripto`),
  ADD UNIQUE KEY `simbol` (`simbol`);

--
-- Indexes for table `omiljena_valuta`
--
ALTER TABLE `omiljena_valuta`
  ADD PRIMARY KEY (`id_omiljena`),
  ADD UNIQUE KEY `id_korisnik` (`id_korisnik`,`id_kripto`);

--
-- Indexes for table `portfelj`
--
ALTER TABLE `portfelj`
  ADD PRIMARY KEY (`id_portfelj`);

--
-- Indexes for table `portfelj_stanje`
--
ALTER TABLE `portfelj_stanje`
  ADD PRIMARY KEY (`id_stanje`),
  ADD UNIQUE KEY `id_portfelj` (`id_portfelj`,`id_kripto`);

--
-- Indexes for table `povijest_cijena`
--
ALTER TABLE `povijest_cijena`
  ADD PRIMARY KEY (`id_povijest`),
  ADD UNIQUE KEY `id_kripto` (`id_kripto`,`datum_cijene`);

--
-- Indexes for table `transakcija`
--
ALTER TABLE `transakcija`
  ADD PRIMARY KEY (`id_transakcija`);

--
-- AUTO_INCREMENT for dumped tables
--

--
-- AUTO_INCREMENT for table `fiat_valuta`
--
ALTER TABLE `fiat_valuta`
  MODIFY `id_fiat` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=5;

--
-- AUTO_INCREMENT for table `korisnik`
--
ALTER TABLE `korisnik`
  MODIFY `id_korisnik` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=6;

--
-- AUTO_INCREMENT for table `kriptovaluta`
--
ALTER TABLE `kriptovaluta`
  MODIFY `id_kripto` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=11;

--
-- AUTO_INCREMENT for table `omiljena_valuta`
--
ALTER TABLE `omiljena_valuta`
  MODIFY `id_omiljena` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=13;

--
-- AUTO_INCREMENT for table `portfelj`
--
ALTER TABLE `portfelj`
  MODIFY `id_portfelj` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=7;

--
-- AUTO_INCREMENT for table `portfelj_stanje`
--
ALTER TABLE `portfelj_stanje`
  MODIFY `id_stanje` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=16;

--
-- AUTO_INCREMENT for table `povijest_cijena`
--
ALTER TABLE `povijest_cijena`
  MODIFY `id_povijest` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=17;

--
-- AUTO_INCREMENT for table `transakcija`
--
ALTER TABLE `transakcija`
  MODIFY `id_transakcija` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=21;
COMMIT;

/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
