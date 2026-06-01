-- phpMyAdmin SQL Dump
-- version 5.2.1
-- https://www.phpmyadmin.net/
--
-- Host: 127.0.0.1
-- Generation Time: May 15, 2026 at 06:22 PM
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
-- Database: `petcare`
--

-- --------------------------------------------------------

--
-- Table structure for table `cijepljenje`
--

CREATE TABLE `cijepljenje` (
  `cijepljenje_ID` INT AUTO_INCREMENT PRIMARY KEY,
  `ID_ljubimac` INT NOT NULL,
  `ID_veterinar` INT NOT NULL,
  `naziv_cjepiva` VARCHAR(150) NOT NULL,
  `datum_cijepljenja` DATE NOT NULL,
  `datum_sljedeceg` DATE DEFAULT NULL,
  `interval_ponavljanja` enum('godisnje','svake_3_godine','jednokratno','ostalo') NOT NULL,
  `cijena` DECIMAL(8,2) NOT NULL,
  FOREIGN KEY ('ID_ljubimac') REFERENCES 'ljubimac' ('ljubimac_ID') ON DELETE CASCADE ON UPDATE CASCADE,
  FOREIGN KEY ('ID_veterinar') REFERENCES 'veterinar' ('veterinar_ID') ON UPDATE CASCADE
) ;

--
-- Dumping data for table `cijepljenje`
--

INSERT INTO `cijepljenje` (`cijepljenje_ID`, `ID_ljubimac`, `ID_veterinar`, `naziv_cjepiva`, `datum_cijepljenja`, `datum_sljedeceg`, `interval_ponavljanja`, `cijena`) VALUES
(1, 1, 5, 'DHPPiL (Combo)', '2024-01-15', '2025-01-15', 'godisnje', 35.00),
(2, 1, 5, 'Rabies', '2022-03-20', '2025-03-20', 'svake_3_godine', 40.00),
(3, 2, 5, 'FVRCP', '2024-04-10', '2025-04-10', 'godisnje', 35.00),
(4, 3, 5, 'DHPPiL (Combo)', '2025-01-15', '2026-01-15', 'godisnje', 35.00),
(5, 3, 5, 'Leishmania', '2024-06-01', '2025-06-01', 'godisnje', 55.00),
(6, 4, 5, 'Polyomavirus', '2024-09-20', '2025-09-20', 'godisnje', 45.00),
(7, 5, 5, 'Rabies', '2024-03-15', '2027-03-15', 'svake_3_godine', 40.00),
(8, 6, 5, 'DHPPiL (Combo)', '2024-07-10', '2025-07-10', 'godisnje', 35.00),
(9, 7, 5, 'DHPPiL (Combo)', '2025-01-15', '2026-01-15', 'godisnje', 35.00),
(10, 8, 1, 'FVRCP', '2024-08-30', '2025-08-30', 'godisnje', 35.00),
(11, 8, 1, 'FeLV', '2024-08-30', '2025-08-30', 'godisnje', 45.00),
(12, 9, 5, 'FVRCP', '2024-11-01', '2025-11-01', 'godisnje', 35.00),
(13, 10, 5, 'Rabies', '2024-12-10', '2027-12-10', 'svake_3_godine', 40.00),
(14, 11, 5, 'DHPPiL (Combo)', '2024-05-25', '2025-05-25', 'godisnje', 35.00),
(15, 13, 4, 'DHPPiL (Combo)', '2024-10-14', '2025-10-14', 'godisnje', 35.00),
(16, 13, 4, 'Rabies', '2023-10-14', '2026-10-14', 'svake_3_godine', 40.00),
(17, 16, 1, 'DHPPiL (Combo)', '2024-04-01', '2025-04-01', 'godisnje', 35.00),
(18, 17, 5, 'Rabies', '2025-04-05', '2028-04-05', 'svake_3_godine', 40.00);

-- --------------------------------------------------------

--
-- Table structure for table `ljubimac`
--

CREATE TABLE `ljubimac` (
  `ljubimac_ID` INT AUTO_INCREMENT NOT NULL,
  `ID_vlasnik` INT NOT NULL,
  `ime` VARCHAR(50) NOT NULL,
  `vrsta` VARCHAR(50) NOT NULL,
  `pasmina` VARCHAR(100) DEFAULT NULL,
  `datum_rodenja` DATE DEFAULT NULL,
  `spol` CHAR(1) DEFAULT NULL,
  `tezina` DECIMAL(5,2) DEFAULT NULL,
  `napomena` TEXT DEFAULT NULL,
  FOREIGN KEY (`ID_vlasnik`) REFERENCES `vlasnik` (`vlasnik_ID`) ON DELETE CASCADE ON UPDATE CASCADE
) ;

--
-- Dumping data for table `ljubimac`
--

INSERT INTO `ljubimac` (`ljubimac_ID`, `ID_vlasnik`, `ime`, `vrsta`, `pasmina`, `datum_rodenja`, `spol`, `tezina`, `napomena`) VALUES
(1, 1, 'Maks', 'pas', 'Zlatni retriver', '2020-03-15', 'M', 32.50, 'Alergičan na piletinu'),
(2, 1, 'Luna', 'mačka', 'Perzijska', '2021-06-20', 'F', 4.20, NULL),
(3, 2, 'Rex', 'pas', 'Njemacki ovcar', '2019-11-10', 'M', 38.00, 'Redovita antihelmintska terapija'),
(4, 2, 'Titi', 'ptica', 'Nimfa', '2022-01-05', 'F', 0.10, 'Ne voli glasne zvukove'),
(5, 3, 'Mimi', 'zec', 'Belgijski div', '2021-09-12', 'F', 6.80, NULL),
(6, 3, 'Bruno', 'pas', 'Bokser', '2020-07-18', 'M', 29.50, 'Kronični problemi s kozom'),
(7, 4, 'Bubi', 'pas', 'Labrador', '2022-04-22', 'M', 27.30, NULL),
(8, 4, 'Gigi', 'mačka', 'Ragdoll', '2021-08-30', 'F', 5.60, 'Sterilizirana'),
(9, 5, 'Kitty', 'mačka', 'Siamese', '2020-12-01', 'F', 3.90, NULL),
(10, 5, 'Cara', 'zec', 'Holandski patuljasti', '2023-02-14', 'F', 1.50, NULL),
(11, 6, 'Roki', 'pas', 'Dalmatinac', '2019-05-25', 'M', 24.70, 'Operiran 2022.'),
(12, 6, 'Lola', 'mačka', 'Britanska kratkodlaka', '2021-03-08', 'F', 4.80, NULL),
(13, 7, 'Princ', 'pas', 'Husky', '2020-10-14', 'M', 26.40, 'Redovite kontrole očiju'),
(14, 7, 'Medo', 'mačka', 'Maine Coon', '2022-07-07', 'M', 7.20, NULL),
(15, 8, 'Peppa', 'zamorčić', 'Američki', '2023-01-20', 'F', 0.85, NULL),
(16, 8, 'Zucko', 'pas', 'Mješanac', '2018-06-15', 'M', 18.00, 'Stariji pas, redovite kontrole srca'),
(17, 9, 'Zara', 'pas', 'Pudl', '2022-09-01', 'F', 7.50, NULL),
(18, 9, 'Sena', 'mačka', 'Europska kratkodlaka', '2021-11-11', 'F', 4.10, NULL),
(19, 10, 'Nemo', 'riba', 'Zlatna ribica', '2023-05-10', 'M', 0.05, NULL),
(20, 10, 'Rio', 'ptica', 'Ara papagaj', '2021-04-03', 'M', 0.95, 'Socijaliziran');

-- --------------------------------------------------------

--
-- Table structure for table `pregled`
--

CREATE TABLE `pregled` (
  `pregled_ID` INT AUTO_INCREMENT PRIMARY KEY,
  `ID_ljubimac` INT NOT NULL,
  `ID_veterinar` INT NOT NULL,
  `datum_pregleda` DATE NOT NULL,
  `dijagnoza` TEXT NOT NULL,
  `opis_tretmana` TEXT DEFAULT NULL,
  `cijena` DECIMAL(8,2) NOT NULL,
  `napomena` TEXT DEFAULT NULL,
  FOREIGN KEY (`ID_ljubimac`) REFERENCES `ljubimac` (`ljubimac_ID`) ON DELETE CASCADE ON UPDATE CASCADE,
  FOREIGN KEY (`ID_veterinar`) REFERENCES `veterinar` (`veterinar_ID`) ON UPDATE CASCADE
) ;

--
-- Dumping data for table `pregled`
--

INSERT INTO `pregled` (`pregled_ID`, `ID_ljubimac`, `ID_veterinar`, `datum_pregleda`, `dijagnoza`, `opis_tretmana`, `cijena`, `napomena`) VALUES
(1, 1, 1, '2025-01-10', 'Zdravo stanje', 'Standardni fizikalni pregled, sve u redu', 60.00, NULL),
(2, 2, 3, '2025-01-12', 'Seboroični dermatitis', 'Antimikotički šamponi i lokalna terapija', 80.00, 'Kontrola za 3 tjedna'),
(3, 3, 5, '2025-01-15', 'Zdravo stanje', 'Redovni pregled, cijepljenje obavljeno', 50.00, NULL),
(4, 4, 5, '2025-01-20', 'Blaga respiratorna infekcija', 'Propisani antibiotici, preporučen odmor', 70.00, 'Kontrola za tjedan dana'),
(5, 5, 5, '2025-02-01', 'Prekomjerna težina', 'Promijenjena dijeta, preporučena redovita kretnja', 55.00, 'Sljedeća kontrola za 30 dana'),
(6, 6, 3, '2025-02-05', 'Alergijski dermatitis', 'Kortikosteroidi i antihistaminici', 95.00, 'Kronično stanje'),
(7, 7, 2, '2025-02-10', 'Ruptura prednjeg križnog ligamenta', 'Kirurška rekonstrukcija ligamenta', 850.00, 'Mirovanje 6 tjedana'),
(8, 8, 1, '2025-02-14', 'Zdravo stanje', 'Redovni pregled, sterilizacija verificirana', 45.00, NULL),
(9, 9, 5, '2025-02-18', 'Gingivitis', 'Dentalno ciscenje, propisana pasta za zube', 75.00, 'Ponavljanje za 6 mj.'),
(10, 10, 5, '2025-02-25', 'Zdravo stanje', 'Redovni pregled, razvoj uredan', 50.00, NULL),
(11, 11, 4, '2025-03-01', 'Katarakta – rani stadij', 'Propisane kapi za oci, kontrola za 2 mj.', 120.00, 'Moguca operacija u buducnosti'),
(12, 12, 3, '2025-03-05', 'Seboreja', 'Medicinski samponi, masna terapija', 70.00, NULL),
(13, 13, 4, '2025-03-10', 'Zdravo stanje', 'Pregled ociju uredan', 90.00, NULL),
(14, 16, 1, '2025-03-15', 'Srcana aritmija – blaga', 'EKG, propisani kardioloski lijekovi', 200.00, 'Redovite kontrole svakih 3 mj.'),
(15, 14, 1, '2025-03-20', 'Otitis externa', 'Propisane usne kapi i antibiotici', 65.00, 'Kontrola za 10 dana'),
(16, 17, 5, '2025-04-05', 'Zdravo stanje', 'Redovni pregled, cijepljenje obavljeno', 50.00, NULL),
(17, 1, 5, '2025-04-10', 'Alergija na hranu', 'Eliminacijska dijeta, antihistaminici', 75.00, 'Pracenje reakcija'),
(18, 3, 2, '2024-10-15', 'Kila', 'Kirurska korekcija kile', 450.00, 'Uspjesno operirano'),
(19, 6, 3, '2024-11-20', 'Egzem', 'Lokalna kortikosteroidna terapija', 85.00, NULL),
(20, 13, 1, '2024-12-05', 'Konjunktivitis', 'Kapi za oci, antibiotska terapija', 60.00, NULL);

-- --------------------------------------------------------

--
-- Table structure for table `proizvod`
--

CREATE TABLE `proizvod` (
  `proizvod_ID` INT AUTO_INCREMENT NOT NULL,
  `naziv` VARCHAR(150) NOT NULL,
  `kategorija` VARCHAR(100) NOT NULL,
  `cijena` DECIMAL(8,2) NOT NULL,
  `kolicina_zaliha` INT(11) NOT NULL DEFAULT 0,
  `jedinica_mjere` VARCHAR(20) NOT NULL DEFAULT 'kom',
  `opis` TEXT DEFAULT NULL
) ;

--
-- Dumping data for table `proizvod`
--

INSERT INTO `proizvod` (`proizvod_ID`, `naziv`, `kategorija`, `cijena`, `kolicina_zaliha`, `jedinica_mjere`, `opis`) VALUES
(1, 'Royal Canin Adult Medium 15kg', 'Hrana za pse', 85.00, 20, 'kom', 'Kompletna hrana za odrasle pse srednje velicine'),
(2, 'Purina Pro Plan Sterilised 10kg', 'Hrana za macke', 72.00, 15, 'kom', 'Hrana za sterilizirane macke'),
(3, 'Frontline Combo spot-on pas L', 'Antiparazitici', 18.50, 50, 'kom', 'Zastita od buha i krpelja, psi 20-40kg'),
(4, 'Advantage Multi macka', 'Antiparazitici', 15.00, 40, 'kom', 'Zastita od buha i unutarnjih parazita za macke'),
(5, 'Adaptil ovratnik za pse', 'Pribor', 22.00, 10, 'kom', 'Feromoni za smirenje uznemirenih pasa'),
(6, 'Feliway plug-in difuzor', 'Pribor', 28.00, 8, 'kom', 'Feromoni za smirenje macaka'),
(7, 'Petosan medicinski ovratnik M', 'Pribor', 12.00, 25, 'kom', 'Medicinski ovratnik za oporavak nakon zahvata'),
(8, 'Virbac CET Enzymatic pasta 70g', 'Dentalna njega', 8.50, 30, 'kom', 'Pasta za zube za pse i macke, okus piletine'),
(9, 'Clorexyderm Oto usne kapi 100ml', 'Njega usiju', 9.00, 20, 'kom', 'Ciscenje i njega usnih kanala'),
(10, 'Hills Prescription Diet z/d 3.5kg', 'Vet. dijeta', 55.00, 12, 'kom', 'Dijeta za pse s alergijama na hranu'),
(11, 'Zolcal-D kalcij i vitamin D3 200ml', 'Suplementi', 7.50, 35, 'kom', 'Dodatak prehrani – kalcij i vitamin D3'),
(12, 'Wustholz Sensitive mokra hrana 85g', 'Hrana za macke', 1.80, 120, 'kom', 'Mokra hrana bez zitarica za osjetljive macke'),
(13, 'Kong Classic L', 'Igracke', 15.00, 18, 'kom', 'Interaktivna igracka za pse, punjenje poslasticama'),
(14, 'Trixie kavez za zeceve 120x60cm', 'Kavezi', 75.00, 5, 'kom', 'Prostrani kavez za zeceve i zamorcice'),
(15, 'Beaphar Multi-vitaminol ptice 50ml', 'Suplementi', 6.50, 22, 'kom', 'Multivitaminski preparat za ptice');

-- --------------------------------------------------------

--
-- Table structure for table `racun`
--

CREATE TABLE `racun` (
  `racun_ID` INT AUTO_INCREMENT NOT NULL,
  `ID_vlasnik` INT NOT NULL,
  `datum_izdavanja` DATE NOT NULL DEFAULT curdate(),
  `ukupni_iznos` DECIMAL(10,2) NOT NULL,
  `nacin_placanja` enum('gotovina','kartica','transakcija') NOT NULL,
  `status` enum('placen','neplacen','storniran') NOT NULL DEFAULT 'neplacen',
  FOREIGN KEY (`ID_vlasnik`) REFERENCES `vlasnik` (`vlasnik_ID`) ON UPDATE CASCADE
) ;

--
-- Dumping data for table `racun`
--

INSERT INTO `racun` (`racun_ID`, `ID_vlasnik`, `datum_izdavanja`, `ukupni_iznos`, `nacin_placanja`, `status`) VALUES
(1, 1, '2025-01-10', 86.50, 'kartica', 'placen'),
(2, 1, '2025-01-12', 80.00, 'gotovina', 'placen'),
(3, 2, '2025-01-15', 85.50, 'kartica', 'placen'),
(4, 2, '2025-01-20', 70.00, 'gotovina', 'placen'),
(5, 3, '2025-02-01', 55.00, 'kartica', 'placen'),
(6, 3, '2025-02-05', 150.00, 'kartica', 'placen'),
(7, 4, '2025-02-10', 862.00, 'transakcija', 'placen'),
(8, 4, '2025-02-14', 45.00, 'gotovina', 'placen'),
(9, 5, '2025-02-18', 83.50, 'kartica', 'placen'),
(10, 5, '2025-02-25', 90.00, 'gotovina', 'placen'),
(11, 6, '2025-03-01', 120.00, 'kartica', 'neplacen'),
(12, 7, '2025-03-05', 107.00, 'gotovina', 'placen'),
(13, 8, '2025-03-15', 265.00, 'transakcija', 'placen'),
(14, 9, '2025-04-01', 200.00, 'kartica', 'neplacen'),
(15, 10, '2025-04-10', 96.50, 'gotovina', 'neplacen');

-- --------------------------------------------------------

--
-- Table structure for table `recept`
--

CREATE TABLE `recept` (
  `recept_ID` INT AUTO_INCREMENT NOT NULL,
  `ID_pregled` INT NOT NULL,
  `naziv_lijeka` VARCHAR(150) NOT NULL,
  `doza` VARCHAR(150) NOT NULL,
  `trajanje_terapije` INT(11) NOT NULL,
  `napomena` TEXT DEFAULT NULL,
  FOREIGN KEY (`ID_pregled`) REFERENCES `pregled` (`pregled_ID`) ON DELETE CASCADE ON UPDATE CASCADE
) ;

--
-- Dumping data for table `recept`
--

INSERT INTO `recept` (`recept_ID`, `ID_pregled`, `naziv_lijeka`, `doza`, `trajanje_terapije`, `napomena`) VALUES
(1, 2, 'Ketoconazole sampon', 'Sampiranje 2x tjedno', 21, 'Cuvati na suhom'),
(2, 4, 'Amoxicillin 250mg', '1 tableta 2x dnevno', 7, 'Dati s hranom'),
(3, 6, 'Prednisolon 5mg', '1 tableta ujutro', 14, 'Postupno smanjiti dozu'),
(4, 6, 'Loratadin 10mg', '1/2 tablete dnevno', 30, NULL),
(5, 9, 'Virbac Enzymatic pasta', 'Jednom dnevno na cetku', 30, 'Koristiti svakodnevno'),
(6, 11, 'Cosopt kapi za oci', '1 kap u svako oko 2x dnevno', 60, 'Cuvati u hladnjaku'),
(7, 12, 'Douxo S3 SEB sampon', 'Sampiranje 1x tjedno', 30, NULL),
(8, 14, 'Surolan kapi za usi', '5 kapi u uho 1x dnevno', 10, 'Lagano masirati'),
(9, 14, 'Enrofloksacin 50mg', '1 tableta dnevno', 7, 'Dati s hranom'),
(10, 15, 'Vetmedin 1.25mg', '1 tableta 2x dnevno', 365, 'Dozivotna terapija'),
(11, 15, 'Furosemid 20mg', '1/2 tablete ujutro', 90, 'Kontrola elektrolita'),
(12, 17, 'Apoquel 16mg', '1 tab 2x dnevno 2 tj, zatim 1x dnevno', 30, NULL),
(13, 18, 'Amoxicillin 500mg', '1 tableta 2x dnevno', 7, 'Dati s hranom'),
(14, 19, 'Prednisolon 5mg', '1 tableta dnevno', 14, 'Smanjiti dozu postupno'),
(15, 20, 'Azitromicin suspenzija 50ml', '0.5ml dnevno', 5, 'Dobro protresti'),
(16, 1, 'Frontline Combo pipeta', 'Jedna pipeta na kozu', 30, 'Antiparazitska zastita');

-- --------------------------------------------------------

--
-- Table structure for table `stavkaracuna`
--

CREATE TABLE `stavkaracuna` (
  `stavka_ID` INT AUTO_INCREMENT NOT NULL,
  `ID_racun` INT NOT NULL,
  `ID_proizvod` INT DEFAULT NULL,
  `opis_stavke` VARCHAR(200) NOT NULL,
  `vrsta_stavke` enum('usluga','proizvod') NOT NULL,
  `kolicina` INT(11) NOT NULL DEFAULT 1,
  `cijena_po_jedinici` DECIMAL(8,2) NOT NULL,
  `ukupno_stavka` DECIMAL(10,2) GENERATED ALWAYS AS (`kolicina` * `cijena_po_jedinici`) STORED,
  FOREIGN KEY (`ID_proizvod`) REFERENCES `proizvod` (`proizvod_ID`) ON UPDATE CASCADE,
  FOREIGN KEY (`ID_racun`) REFERENCES `racun` (`racun_ID`) ON DELETE CASCADE ON UPDATE CASCADE
) ;

--
-- Dumping data for table `stavkaracuna`
--

INSERT INTO `stavkaracuna` (`stavka_ID`, `ID_racun`, `ID_proizvod`, `opis_stavke`, `vrsta_stavke`, `kolicina`, `cijena_po_jedinici`) VALUES
(1, 1, NULL, 'Redovni pregled', 'usluga', 1, 60.00),
(2, 1, 3, 'Frontline Combo spot-on pas L', 'proizvod', 1, 18.50),
(3, 1, 8, 'Virbac CET Enzymatic pasta 70g', 'proizvod', 1, 8.50),
(4, 2, NULL, 'Dermatoloski pregled i terapija', 'usluga', 1, 80.00),
(5, 3, NULL, 'Redovni pregled i cijepljenje', 'usluga', 1, 50.00),
(6, 3, 3, 'Frontline Combo spot-on pas L', 'proizvod', 1, 18.50),
(7, 3, 11, 'Zolcal-D kalcij i vitamin D3 200ml', 'proizvod', 1, 7.50),
(8, 4, NULL, 'Pregled – respiratorna infekcija', 'usluga', 1, 70.00),
(9, 5, NULL, 'Savjetovanje o dijeti i pregled', 'usluga', 1, 55.00),
(10, 6, NULL, 'Dermatoloski pregled i terapija', 'usluga', 1, 95.00),
(11, 6, 10, 'Hills Prescription Diet z/d 3.5kg', 'proizvod', 1, 55.00),
(12, 7, NULL, 'Kirurska rekonstrukcija ligamenta', 'usluga', 1, 850.00),
(13, 7, 7, 'Petosan medicinski ovratnik M', 'proizvod', 1, 12.00),
(14, 8, NULL, 'Redovni pregled', 'usluga', 1, 45.00),
(15, 9, NULL, 'Dentalni pregled i ciscenje', 'usluga', 1, 75.00),
(16, 9, 8, 'Virbac CET Enzymatic pasta 70g', 'proizvod', 1, 8.50),
(17, 10, NULL, 'Redovni pregled', 'usluga', 1, 50.00),
(18, 10, NULL, 'Cijepljenje Rabies', 'usluga', 1, 40.00),
(19, 11, NULL, 'Oftalmoloski pregled', 'usluga', 1, 120.00),
(20, 12, NULL, 'Dermatoloski pregled', 'usluga', 1, 70.00),
(21, 12, 9, 'Clorexyderm Oto usne kapi 100ml', 'proizvod', 1, 9.00),
(22, 12, 6, 'Feliway plug-in difuzor', 'proizvod', 1, 28.00),
(23, 13, NULL, 'Oftalmoloski pregled – Princ', 'usluga', 1, 90.00),
(24, 13, NULL, 'Kardioloski pregled – Zucko (EKG)', 'usluga', 1, 200.00),
(25, 14, NULL, 'Kardioloski pregled s EKG-om', 'usluga', 1, 200.00),
(26, 15, NULL, 'Pregled i savjetovanje', 'usluga', 1, 75.00),
(27, 15, 13, 'Kong Classic L', 'proizvod', 1, 15.00),
(28, 15, 15, 'Beaphar Multi-vitaminol ptice 50ml', 'proizvod', 1, 6.50);

-- --------------------------------------------------------

--
-- Table structure for table `termin`
--

CREATE TABLE `termin` (
  `termin_ID` INT AUTO_INCREMENT NOT NULL,
  `ID_ljubimac` INT NOT NULL,
  `ID_veterinar` INT NOT NULL,
  `datum_termina` DATETIME NOT NULL,
  `razlog` VARCHAR(200) NOT NULL,
  `status` enum('zakazan','obavljen','otkazan') NOT NULL DEFAULT 'zakazan',
  FOREIGN KEY (`ID_ljubimac`) REFERENCES `ljubimac` (`ljubimac_ID`) ON DELETE CASCADE ON UPDATE CASCADE,
  FOREIGN KEY (`ID_veterinar`) REFERENCES `veterinar` (`veterinar_ID`) ON UPDATE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_croatian_ci;

--
-- Dumping data for table `termin`
--

INSERT INTO `termin` (`termin_ID`, `ID_ljubimac`, `ID_veterinar`, `datum_termina`, `razlog`, `status`) VALUES
(1, 1, 1, '2025-01-10 09:00:00', 'Redovni pregled', 'obavljen'),
(2, 2, 3, '2025-01-12 10:30:00', 'Problemi s kozom', 'obavljen'),
(3, 3, 5, '2025-01-15 08:00:00', 'Cijepljenje i pregled', 'obavljen'),
(4, 4, 5, '2025-01-20 11:00:00', 'Respiratorna infekcija', 'obavljen'),
(5, 5, 5, '2025-02-01 09:30:00', 'Kontrola težine', 'obavljen'),
(6, 6, 3, '2025-02-05 14:00:00', 'Kožne alergije', 'obavljen'),
(7, 7, 2, '2025-02-10 10:00:00', 'Kirurski zahvat', 'obavljen'),
(8, 8, 1, '2025-02-14 11:30:00', 'Vakcinacija', 'obavljen'),
(9, 9, 5, '2025-02-18 09:00:00', 'Dentalni pregled', 'obavljen'),
(10, 10, 5, '2025-02-25 10:00:00', 'Cijepljenje', 'obavljen'),
(11, 11, 4, '2025-03-01 08:30:00', 'Pregled očiju', 'obavljen'),
(12, 12, 3, '2025-03-05 13:00:00', 'Dermatološki pregled', 'obavljen'),
(13, 13, 4, '2025-03-10 09:00:00', 'Kontrola očiju', 'obavljen'),
(14, 16, 1, '2025-03-15 10:30:00', 'Kardiološki pregled', 'obavljen'),
(15, 14, 1, '2025-03-20 11:00:00', 'Otitis externa', 'obavljen'),
(16, 17, 5, '2025-04-05 10:00:00', 'Cijepljenje', 'obavljen'),
(17, 1, 5, '2025-04-10 09:00:00', 'Kontrola alergije', 'obavljen'),
(18, 18, 5, '2025-05-20 11:30:00', 'Redovni pregled', 'zakazan'),
(19, 19, 2, '2025-05-22 08:00:00', 'Kastracija', 'zakazan'),
(20, 20, 5, '2025-05-25 09:30:00', 'Redovni pregled', 'zakazan');

-- --------------------------------------------------------

--
-- Table structure for table `veterinar`
--

CREATE TABLE `veterinar` (
  `veterinar_ID` INT AUTO_INCREMENT NOT NULL,
  `ime` VARCHAR(50) NOT NULL,
  `prezime` VARCHAR(50) NOT NULL,
  `specijalizacija` VARCHAR(100) NOT NULL,
  `telefon` VARCHAR(20) NOT NULL,
  `email` VARCHAR(100) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_croatian_ci;

--
-- Dumping data for table `veterinar`
--

INSERT INTO `veterinar` (`veterinar_ID`, `ime`, `prezime`, `specijalizacija`, `telefon`, `email`) VALUES
(1, 'Ana', 'Kovač', 'Interna medicina', '0912345601', 'ana.kovac@petcare.hr'),
(2, 'Marko', 'Babić', 'Kirurgija', '0912345602', 'marko.babic@petcare.hr'),
(3, 'Ivana', 'Perić', 'Dermatologija', '0912345603', 'ivana.peric@petcare.hr'),
(4, 'Tomislav', 'Jurić', 'Oftalmologija', '0912345604', 'tomislav.juric@petcare.hr'),
(5, 'Sara', 'Blazević', 'Opća praksa', '0912345605', 'sara.blazevic@petcare.hr');

-- --------------------------------------------------------

--
-- Table structure for table `vlasnik`
--

CREATE TABLE `vlasnik` (
  `vlasnik_ID` INT AUTO_INCREMENT NOT NULL,
  `ime` VARCHAR(50) NOT NULL,
  `prezime` VARCHAR(50) NOT NULL,
  `adresa` VARCHAR(150) DEFAULT NULL,
  `telefon` VARCHAR(20) NOT NULL,
  `email` VARCHAR(100) DEFAULT NULL,
  `datum_registracije` DATE NOT NULL DEFAULT curdate()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_croatian_ci;

--
-- Dumping data for table `vlasnik`
--

INSERT INTO `vlasnik` (`vlasnik_ID`, `ime`, `prezime`, `adresa`, `telefon`, `email`, `datum_registracije`) VALUES
(1, 'Petar', 'Horvat', 'Ilica 25, Zagreb', '0911111111', 'petar.horvat@gmail.com', '2023-01-15'),
(2, 'Maja', 'Novak', 'Vukovarska 10, Split', '0922222222', 'maja.novak@gmail.com', '2023-02-20'),
(3, 'Ivan', 'Marić', 'Kralja Zvonimira 5, Rijeka', '0933333333', 'ivan.maric@gmail.com', '2023-03-10'),
(4, 'Lucija', 'Tomić', 'Strossmayerova 8, Osijek', '0944444444', 'lucija.tomic@gmail.com', '2023-04-05'),
(5, 'Ante', 'Jurković', 'Domovinskog rata 15, Split', '0955555555', 'ante.jurkovic@gmail.com', '2023-05-22'),
(6, 'Ana', 'Petrović', 'Trg bana Jelačića 3, Zagreb', '0966666666', 'ana.petrovic@gmail.com', '2023-06-14'),
(7, 'Nikola', 'Bošnjak', 'Maksimirska 42, Zagreb', '0977777777', 'nikola.bosnjak@gmail.com', '2023-07-30'),
(8, 'Martina', 'Simić', 'Capraska 6, Zadar', '0988888888', 'martina.simic@gmail.com', '2023-08-11'),
(9, 'Darko', 'Pavić', 'Ul. grada Vukovara 20, Zagreb', '0999999999', 'darko.pavic@gmail.com', '2023-09-25'),
(10, 'Vesna', 'Kolar', 'Kumičićeva 4, Karlovac', '0900000000', 'vesna.kolar@gmail.com', '2023-10-18');


/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
